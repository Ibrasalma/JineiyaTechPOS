<?php

namespace App\Http\Controllers;

use App\Models\Category;
use App\Models\Product;
use App\Models\Store;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;

class ProductController extends Controller
{
    public function __construct()
    {
        $this->middleware('auth.check');
    }
    /**
     * Display a listing of the resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function index(Request $request)
    {
        $categories = Category::all();

        $query = Product::query();

        if ($request->filled('libelle')) {
            $query->where('libelle', 'like', '%' . $request->input('libelle') . '%');
        }

        if ($request->filled('category_id')) {
            $query->whereHas('categories', function ($q) use ($request) {
                $q->where('categories.id', $request->input('category_id'));
            });
        }

        $allProducts = $query->with(['categories', 'stores'])->get();

        $userStoreId = Auth::user()->role_id == 3
            ? Store::where('user_id', Auth::user()->id)->value('id')
            : null;

        return view('products.index', compact('allProducts', 'categories', 'userStoreId'))
            ->with('libelle', $request->input('libelle'))
            ->with('category_id', $request->input('category_id'));
    }


    public function fetchProductDetails(Request $request)
    {
        $productName = $request->query('productName');
        $product = Product::with('category')->where('libelle', 'like', '%' . $productName . '%')->first();

        if ($product) {
            return response()->json([
                'success' => true,
                'product' => [
                    'id' => $product->id,
                    'libelle' => $product->libelle,
                    'qtityCtn' => $product->qtityCtn,
                    'image' => $product->image,
                    'category' => [
                        'id' => $product->category?->id,
                        'name' => $product->category?->slug
                    ]
                ]
            ]);
        }

        return response()->json([
            'success' => false,
            'message' => 'Product not found'
        ]);
    }
        
    public function fetchProductDetailsSuggestion(Request $request)
    {
        $productName = $request->query('productName');

        // If suggestions requested
        if ($request->boolean('suggestions')) {
            $suggestions = Product::where('libelle', 'like', '%' . $productName . '%')
                ->limit(10)
                ->get(['id', 'libelle']);

            return response()->json([
                'success' => true,
                'suggestions' => $suggestions
            ]);
        }

        // Full product details for exact match
        $product = Product::where('libelle', $productName)->first();

        if ($product) {
            return response()->json([
                'success' => true,
                'product' => $product
            ]);
        }

        return response()->json([
            'success' => false,
            'message' => 'Product not found'
        ]);
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        $categories = Category::where('tenant_id', Auth::user()->tenant_id)->get();
        return view('products.create', compact('categories'));
    }

    public function validation(Request $request)
    {
        return $request->validate([
            'categories' => 'required|array',
            'categories.*' => 'exists:categories,id', // Ensure each category exists
            'libelle' => 'required|string|max:225',
            'sku' => 'required|string|max:225',
            'description' => 'required|string',
            'qtityCtn' => 'required|numeric',
            'price' => 'required|numeric',
            'price_sale' => 'nullable|numeric',
            'image' => 'image'
        ], [
            'categories.required' => 'veuillez selectionner la categorie',
            'categories.array' => 'Selectionner plusieurs categories',
            'libelle.required' => 'champ libelle doit être rempli',
            'libelle.string' => 'champ libelle prend au maximum 225 caractères',
            'sku.required' => 'champ sku doit être rempli',
            'sku.string' => 'champ sku prend au maximum 225 caractères',
            'description.required' => 'champ description doit être rempli avec une chaine de caractere',
            'qtityCtn.required' => 'champ Quantity par carton doit être rempli avec une valeure numérique',
            'price.required' => 'champ Prix doit être rempli avec une valeure numérique',
            'price_sale.numeric' => 'champ Prix Vente doit être rempli avec une valeure numérique',
            'image.image' => 'champ image ne prend que des images',
        ]);
    }
    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        $this->validation($request);
        if (request()->hasfile('image')) {
            $productName = time() . '.' . request()->image->getClientOriginalExtension();
            request()->image->move(public_path('products'), $productName);
        }
        try {
            // Create the product

            $product = Product::create([
                'libelle' => $request->libelle,
                'sku' => $request->sku,
                'description' => $request->description,
                'qtityCtn' => $request->qtityCtn,
                'price' => $request->price,
                'price_sale' => $request->price_sale ?? NULL,
                'image' => $productName ?? NULL,
            ]);

            // Attach the selected categories
            $tenantId = auth()->user()->tenant_id;

            $product->categories()->attach(
                collect($request->categories)->mapWithKeys(function ($categoryId) use ($tenantId) {
                    return [$categoryId => ['tenant_id' => $tenantId]];
                })->toArray()
            );
            return redirect()->route('produits.index')->with('success', 'Produit crée avec succès.');
        } catch (\Exception $e) {
            return back()->with('fall', 'une erreur lors de lajout, voici le message : ' . $e->getMessage());
        }
    }

    /**
     * Display the specified resource.
     *
     * @param  \App\Models\Product  $product
     * @return \Illuminate\Http\Response
     */
    public function show(Product $product)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\Product  $product
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $product = Product::with(['categories', 'stores'])->findOrFail($id);
        $categories = Category::where('tenant_id', Auth::user()->tenant_id)->get();
        $stores = Store::select('id', 'store_name')->get();

        $user = Auth::user();
        $userStoreId = ($user && $user->role_id == 3)
            ? Store::where('user_id', $user->id)->value('id')
            : null;

        // Per-store quantities map + totals
        $perStoreQuantities = $product->stores
            ->mapWithKeys(fn ($s) => [$s->id => (int) ($s->pivot->quantity ?? 0)])
            ->toArray();

        $totalQty = array_sum($perStoreQuantities);

        // Default shown qty: user’s store if locked, else 0 until a store is chosen
        $quantityForUser = $userStoreId
            ? (int) ($perStoreQuantities[$userStoreId] ?? 0)
            : 0;

        return view('products.edit', compact(
            'product',
            'categories',
            'stores',
            'userStoreId',
            'perStoreQuantities',
            'totalQty',
            'quantityForUser'
        ));
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\Product  $product
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        $request->validate([
            'libelle'      => 'required|string|max:255',
            'sku'          => 'required|string|max:255|unique:products,sku,' . $id,
            'categories'   => 'required|array',
            'categories.*' => 'exists:categories,id',
            'description'  => 'required|string',
            'qtityCtn'     => 'required|numeric',
            'price'        => 'required|numeric',
            'price_sale'   => 'nullable|numeric',
            'image'        => 'nullable|image|mimes:jpeg,png,jpg|max:2048',
        ]);

        try {
            // Disable tenant scope so the correct product is found
            $product = Product::withoutGlobalScope('tenant')->findOrFail($id);

            // Update all except categories + image
            $product->fill($request->except('categories', 'image'));

            /**
             * Key Part:
             * If user did NOT manually fill price_sale, compute it
             */
            if (empty($request->price_sale)) {
                $product->price_sale = $product->price * 1.30;
            }

            $product->save();

            // Handle image upload
            if ($request->hasFile('image')) {
                $productName = time() . '.' . $request->image->getClientOriginalExtension();
                $request->image->move(public_path('products'), $productName);
                $product->update(['image' => $productName]);
            }

            // Sync categories
            $product->categories()->sync($request->categories);

            return redirect()
                ->route('produits.index')
                ->with('success', 'Produit mis à jour avec succès!');

        } catch (\Exception $e) {
            return back()->with('fall', 'Erreur: ' . $e->getMessage());
        }
    }


    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\Product  $product
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        //dd($id);
        try {
            Product::find($id)->delete();
            return redirect()->back()->with('success', 'Produit supprimé avec succès.');
        } catch (\Illuminate\Database\QueryException $th) {
            if ($th->getCode() == "23000") {
                return back()->with(
                    'error',
                    "Impossible de supprimer ce produit : il est déjà utilisé dans d'autres enregistrements."
                );
            }
            return redirect()->back()->with('error', 'Produit pas supprimé. Voici l\'erreur' . $th->getMessage());
        }
    }
}
