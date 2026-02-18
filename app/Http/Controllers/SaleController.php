<?php

namespace App\Http\Controllers;

use App\Models\Customer;
use App\Models\Facture;
use App\Models\Category;
use App\Models\Payment;
use App\Models\Product;
use App\Models\StoreProduct;
use App\Models\Sale;
use App\Models\Store;
use App\Models\Purchase;
use App\Models\Achat;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Validator;
use Illuminate\Support\Facades\DB;
use Illuminate\Support\Facades\Auth;

class SaleController extends Controller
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
        $produits = Product::all();
        if (auth()->user()->role_id == 3) {
            $boutiques = Store::where('user_id', auth()->user()->id)->get();
        } else {
            $boutiques = Store::all();
        }

        $query = Sale::query();

        if ($request->filled('numeroFacture')) {
            $query->where('numeroFacture', 'like', '%' . $request->input('numeroFacture') . '%');
        }

        if ($request->filled('product_id')) {
            $query->where('product_id', 'like', '%' . $request->input('product_id') . '%');
        }

        if ($request->filled('created_at')) {
            $query->where('created_at', $request->input('created_at'));
        }

        $dataTable = $query->get();

        // Pass the necessary data to the view, including options for filters
        $customers = Customer::all();
        return view('sales.index', compact('dataTable', 'produits','customers','boutiques'));
    }

    public function storeCustomer(Request $request)
    {
        $request->validate([
            'customerName' => 'required|string|max:255',
        ]);

        try {
            $customer = Customer::create([
                'customerName' => $request->customerName,
                'mark' => $request->mark ?? 'AMD',
                'tel' => $request->tel ?? '17288399',
                'address' => $request->address ?? 'kobaya',
                'fidelite' => 1
            ]);

            return response()->json([
                'success' => true,
                'customer' => $customer
            ]);
        } catch (\Exception $e) {
            return response()->json([
                'success' => false,
                'message' => $e->getMessage()
            ], 500);
        }
    }
    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        return view('sales.create');
    }

    public function ajout($numero_facture, $avance, $store_id)
    {
        $produits = Product::all();
        //dd($numero_facture);
        return view('sales.create', compact('numero_facture', 'produits', 'avance', 'store_id'));
    }

    public function voirSales($numero_facture){
        //dd('Here i am');
        $ligneVentes = Sale::where('numeroFacture', $numero_facture)->get();
        return view('sales.voirSales', compact('ligneVentes', 'numero_facture'));
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */

    public function store(Request $request)
    {
        $salesData = $request->input('sales');

        // Basic validation omitted for brevity...
        $rules = [
            //'sales.*.numeroFacture' => 'required|string',
            'sales.*.product_id' => 'required|exists:products,id',
            'sales.*.prix' => 'required|numeric|min:0',
            'sales.*.quantity' => 'required|integer|min:1',
        ];
        
        $request->validate([
            'final_total' => 'required|numeric',
            'customer_id' => 'required','final_total' => 'required|numeric',
            //'numeroFacture' => 'required|string',
            'store_id' => 'required',
            'avance' => 'required|numeric',
            'paid_by' => 'required|string'
        ]);
        
        $validator = Validator::make($salesData, $rules);
        if ($validator->fails()) {
            // Handle validation failure
            return redirect()->back()->withErrors($validator)->withInput();
        }

        DB::beginTransaction();
        try {
            // STEP 1: Generate numero_facture safely (via Facture model)
            $facture = new Facture([
                'store_id' => $request->store_id,
                'customer_id' => $request->customer_id,
                'montant_total' => 0,
                'quantity' => 0,
                'avance' => $request->avance,
                'notes' => $request->notes,
                'reste' => 0,
                'statut' => 'pending',
                'livraison' => 'non livré',
            ]);
            $facture->save(); // numero_facture auto-generated here

            $numero = $facture->numero_facture;
            $total_quantity = 0;
            $total_price = 0;

            // STEP 2: Loop sales and create them with the same numero_facture
            foreach ($salesData as $data) {
                $prixTotal = $data['prix'] * $data['quantity'];

                // Update store stock
                DB::table('store_products')
                    ->where('store_id', $request->store_id)
                    ->where('product_id', $data['product_id'])
                    ->decrement('quantity', $data['quantity']);

                // Compute interet (profit)
                $product = Product::find($data['product_id']);
                $prix_achat = $product->price;
                $interet = ($data['prix'] - $prix_achat) * $data['quantity'];

                // Create Sale record
                Sale::create([
                    'numeroFacture' => $numero,
                    'product_id' => $data['product_id'],
                    'prix' => $data['prix'],
                    'quantity' => $data['quantity'],
                    'prixTotal' => $prixTotal,
                    'interet' => $interet,
                    'store_id' => $request->store_id,
                ]);

                $total_quantity += $data['quantity'];
                $total_price += $prixTotal;
            }

            // STEP 3: Update facture totals
            $reste = $total_price - $request->avance;
            $facture->update([
                'montant_total' => $total_price,
                'quantity' => $total_quantity,
                'reste' => $reste,
                'statut' => $reste == 0 ? 'payé' : ($request->avance > 0 ? 'partial' : 'pending'),
                'livraison' => $reste == 0 ? 'livré' : 'non livré',
            ]);

            // STEP 4: Record initial payment
            Payment::create([
                'facture_id' => $facture->id,
                'versement' => $facture->avance,
                'total_paye' => $facture->avance,
                'paid_by' => $request->paid_by,
                'reste' => $reste,
                'note' => "un premier versement de {$facture->avance} effectué lors de l'émission de la facture comme avance."
            ]);

            DB::commit();
            return redirect()->route('factures.index')->with('success', "Vente créée avec succès (Facture N° {$numero})");
        } catch (\Exception $e) {
            DB::rollBack();
            return redirect()->back()->with('error', "Erreur: " . $e->getMessage());
        }
    }

    public function updateFacture(Request $request, $id)
    {
        $proforma = Facture::findOrFail($id);

        $request->validate([
            'avance' => 'required|numeric|min:0',
            'paid_by' => 'required|string',
            'products.*.productName' => 'required|string',
            'products.*.quantity' => 'required|integer|min:1',
            'products.*.prix' => 'required|numeric|min:0',
        ]);

        $salesData = $request->input('products', []);

        DB::beginTransaction();
        try {
            $total_quantity = 0;
            $total_price = 0;

            // Update existing sales or create new ones
            foreach ($salesData as $index => $data) {
                $quantity = $data['quantity'];
                $prix = $data['prix'];
                $prixTotal = $quantity * $prix;
                $product = Product::where('libelle', $data['productName'])->first();

                $sale = Sale::where('numeroFacture', $proforma->numero_facture)
                            ->where('product_id', $product->id ?? null)
                            ->first();

                if ($sale) {
                    // Update existing sale
                    $sale->update([
                        'quantity' => $quantity,
                        'prix' => $prix,
                        'prixTotal' => $prixTotal,
                        'interet' => ($prix - $sale->product->price) * $quantity,
                    ]);
                } else {
                    // Create new sale if product not previously added
                    Sale::create([
                        'numeroFacture' => $proforma->numero_facture,
                        'product_id' => $product->id,
                        'prix' => $prix,
                        'quantity' => $quantity,
                        'prixTotal' => $prixTotal,
                        'interet' => ($prix - $product->price) * $quantity,
                        'store_id' => $proforma->store_id,
                    ]);
                }

                $total_quantity += $quantity;
                $total_price += $prixTotal;
            }

            // Update proforma totals
            $reste = $total_price - $request->avance;
            $proforma->update([
                'montant_total' => $total_price,
                'quantity' => $total_quantity,
                'avance' => $request->avance,
                'reste' => $reste,
                'statut' => $reste == 0 ? 'payé' : ($request->avance > 0 ? 'partial' : 'pending'),
                'livraison' => $reste == 0 ? 'livré' : 'non livré',
            ]);

            // Optional: record a new payment if avance changed
            Payment::create([
                'facture_id' => $proforma->id,
                'versement' => $request->avance,
                'total_paye' => $request->avance,
                'paid_by' => $request->paid_by,
                'reste' => $reste,
                'note' => "Mise à jour de l'avance pour la facture N° {$proforma->numero_facture}",
            ]);

            DB::commit();

            return response()->json([
                'success' => true,
                'message' => "Proforma mise à jour avec succès (Facture N° {$proforma->numero_facture})"
            ]);
        } catch (\Exception $e) {
            DB::rollBack();
            return response()->json([
                'success' => false,
                'error' => "Erreur lors de la mise à jour: " . $e->getMessage()
            ], 500);
        }
    }

    /* public function store(Request $request)
    {
        $salesData = $request->input('sales');
        $rules = [
            //'sales.*.numeroFacture' => 'required|string',
            'sales.*.product_id' => 'required|exists:products,id',
            'sales.*.prix' => 'required|numeric|min:0',
            'sales.*.quantity' => 'required|integer|min:1',
        ];
        
        $request->validate([
            'final_total' => 'required|numeric',
            'customer_id' => 'required','final_total' => 'required|numeric',
            //'numeroFacture' => 'required|string',
            'store_id' => 'required',
            'avance' => 'required|numeric',
            'paid_by' => 'required|string'
        ]);
        
        $validator = Validator::make($salesData, $rules);
        if ($validator->fails()) {
            // Handle validation failure
            return redirect()->back()->withErrors($validator)->withInput();
        }
        // Prepare the data for insertion
        $total_quantity = 0;
        $total_price = 0;
        $i = 0;
        //dd($salesData);
        if(($request->final_total - $request->avance) < 0) {
            return redirect()->back()->with('error', 'Le montant de la commande est supérieur à la somme des avances, impossible donc de valider cette vente')->withInput();
        }
        // Insert multiple rows
        foreach ($salesData as $data) {
            //dd($request->store_id);
            $data["prixTotal"]=$data['prix']*$data['quantity'];
            DB::table('store_products')
                ->where('store_id', $request->store_id)
                ->where('product_id', $data['product_id'])
                ->decrement('quantity', $data['quantity']);

            //$prix_achat = Purchase::where('product_id', $data['product_id'])->first()->price;
            //$dataItem->latestLigneCommande?->unit_price_sale
            $product = Product::find($data['product_id']);
            $latest_price = $product->price;
            $prix_achat = $latest_price / $product->qtityCtn;
            //dd($prix_achat);
            $data["interet"] = ($data['prix'] - $prix_achat) * $data['quantity'];
            $total_quantity += $data['quantity'];
            $total_price += $data['prixTotal'];
            Sale::create(
                [
                    'numeroFacture' => $request->numeroFacture,
                    'product_id' => $data['product_id'],
                    'prix' => $data['prix'],
                    'quantity' => $data['quantity'],
                    'prixTotal' => $data['prixTotal'],
                    'interet' => $data['interet'],
                    'store_id' => $request->store_id
                ]
            );
            $i++;
        }

        $reste= $total_price - $request->avance;
        if ($reste == 0) {
            $facture = Facture::create([
                'numero_facture' => $request->numeroFacture,
                'store_id' => $request->store_id,
                'customer_id' => $request->customer_id,
                'montant_total' => $total_price,
                'quantity' => $total_quantity,
                'avance' => $request->avance,
                'notes' => $request->notes,
                'reste' => $reste,
                'statut' => 'payé',
                'livraison' => 'livré',
            ]);
        }elseif($reste > 0){
            //dd($salesData);
            $facture = Facture::create([
                'numero_facture' => $request->numeroFacture,
                'store_id' => $request->store_id,
                'customer_id' => $request->customer_id,
                'montant_total' => $total_price,
                'quantity' => $total_quantity,
                'avance' => $request->avance,
                'notes' => $request->notes,
                'reste' => $reste,
                'statut' => $request->avance > 0 ? 'partial' : 'pending',
                'livraison' => 'non livré',
            ]);
        }

        Payment::create([
            'facture_id' => $facture->id,
            'versement' => $facture->avance,
            'total_paye' => $facture->avance,
            'paid_by' => $request->paid_by,
            'reste' => $reste,
            'note' => "un premier versement de ".$facture->avance." effectué lors de l'emission de la facture comme avance."
        ]);

        // Redirect back with a success message
        return redirect()->route('factures.index')->with('success', 'Vente créee, et stock mis à jour avec succès');
    } */

    public function editFacture($id){
        try {
            //dd($id);
            $proforma = Facture::find($id);
            $ligneCommandes = Sale::where('numeroFacture', $proforma->numero_facture)->get();
            return view('factures.modifier', compact('proforma', 'ligneCommandes'))->with('success', 'Modifier/Supprimer les produits');
        } catch (\Throwable $th) {
            return back()->with('fall', 'Impossible de trouver cette facture.', $th->getMessage());
        }
    }
    /**
     * Display the specified resource.
     *
     * @param  \App\Models\Sale  $sale
     * @return \Illuminate\Http\Response
     */
    public function show(Sale $sale)
    {

    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\Sale  $sale
     * @return \Illuminate\Http\Response
     */
    public function edit(Sale $sale)
    {
        return view('sales.edit', compact('sale'));
    }

 public function pos()
{
    $categories = Category::all();

    // Eager-load to avoid N+1; include stores for pivot quantity
    $produits = Product::with(['categories', 'latestLigneCommande', 'stores'])->get();

    $user = Auth::user();
    $userStoreId = ($user && $user->role_id == 3)
        ? Store::where('user_id', $user->id)->value('id')
        : null;

    // Compute a current_quantity attribute per product (store-scoped if applicable)
    $produits->each(function ($p) use ($userStoreId) {

        if ($userStoreId) {
            // Vérifie que la relation pivot existe bien
            $store = $p->stores->firstWhere('id', $userStoreId);
            $qty = $store && $store->pivot
                ? (int) $store->pivot->quantity
                : 0;
        } else {
            // fallback: somme de tous les pivots
            $qty = (int) $p->stores->sum(fn($s) => $s->pivot->quantity ?? 0);
        }

        $p->current_quantity = $qty;
    });

    // Only stocked products for the "All" tab
    $stockedProducts = $produits->filter(fn ($p) => $p->current_quantity > 0)->values();

    // (Optional but nicer) keep only categories that have at least one stocked product
    $categories = $categories->filter(function ($cat) use ($produits) {
        return $produits->contains(function ($p) use ($cat) {
            return $p->current_quantity > 0 && $p->categories->contains('slug', $cat->slug);
        });
    })->values();

    $boutiques = Store::all();
    $customers = Customer::all();

    return view('sales.pos', compact(
        'produits',
        'stockedProducts',
        'boutiques',
        'customers',
        'categories',
        'userStoreId'
    ));
}



    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\Sale  $sale
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $sale)
    {
        $sale = Sale::find($sale); // Use a meaningful variable name like $saleId instead of $sale
        if (!$sale) {
            return redirect()->route('sales.index')->with('error', 'Vente non trouvée.');
        }

        try {
            // Fetch the invoice associated with the sale
            $invoice = Facture::where('numero_facture', $sale->numeroFacture)->first();
            if (!$invoice) {
                return redirect()->route('sales.index')->with('error', 'Facture non trouvée.');
            }

            // Fetch payments associated with the invoice
            $paiements = Payment::where('facture_id', $invoice->id)->get();

            // Calculate the remaining quantity and amount after the update
            $resteQuantity = $sale->quantity - $request->quantity;
            $resteMontant = ($sale->quantity * $sale->prix) - ($request->quantity * $request->prix);

            // Update the invoice
            $invoice->quantity -= $resteQuantity;
            $invoice->montant_total -= $resteMontant;
            $invoice->reste -= $resteMontant;
            $invoice->save();

            // Update payments
            foreach ($paiements as $pay) {
                $pay->reste -= $resteMontant;
                $pay->save();
            }

            // Update or create the store product stock
            StoreProduct::updateOrCreate(
                [
                    'store_id' => $sale->store_id,
                    'product_id' => $sale->product_id,
                ],
                [
                    'quantity' => \DB::raw("quantity + {$resteQuantity}"), // Add back the remaining quantity
                ]
            );

            // Update the sale record
            $sale->prix = $request->prix;
            $sale->quantity = $request->quantity;
            $sale->prixTotal = $request->quantity * $request->prix;

            // Fetch the purchase price for the product
            /* $purchase = Purchase::where('product_id', $sale->product_id)->first();
            if (!$purchase) {
                return redirect()->route('sales.index')->with('error', 'Achat non trouvé pour le produit.');
            } */

            $prixAchat = Product::find($sale->product_id)->price;
            $sale->interet = ($request->prix - $prixAchat) * $request->quantity;
            $sale->save();

            return redirect()->route('sales.index')->with('success', 'Vente modifiée avec succès.');
        } catch (\Throwable $th) {
            return redirect()->route('sales.index')->with('error', 'La vente n\'a pas été modifiée. Raison : ' . $th->getMessage());
        }
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\Sale  $sale
     * @return \Illuminate\Http\Response
     */
    public function destroy($id)
    {
        try {
            $sale = Sale::findOrFail($id);
            $sale->delete();

            return redirect()->back()->with('success', 'Sale deleted successfully.');
        } catch (\Illuminate\Database\Eloquent\ModelNotFoundException $e) {
            return redirect()->back()->with('error', 'Sale not found.');
        } catch (\Exception $e) {
            Log::error('Error deleting sale: '.$e->getMessage());
            return redirect()->back()->with('error', 'An error occurred while deleting the sale.');
        }
    }

    public function exitSale($numero_facture)
    {
        try {
            // Delete the Purchase and Logistic record
            Facture::where('numero_facture', $numero_facture)->delete();

            return redirect()->route('sales.index')->with('success', "Vous êtes parti sans valider, la vente a été annulé.");
        } catch (\Throwable $th) {
            // Log the error and return with an error message
            return redirect()->back()->with('error', 'Impossible de quitter cette page, une erreur est survenue: ' . $th->getMessage());
        }
    }
}
