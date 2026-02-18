<?php

namespace App\Http\Controllers;

use App\Models\StoreProduct;
use App\Models\StockTransfer;
use App\Models\Store;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class StoreProductController extends Controller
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
        $boutiques = Store::all();
        $query = StockTransfer::query();

        if ($request->filled('from_store_id')) {
            $query->where('from_store_id', 'like', '%' . $request->input('from_store_id') . '%');
        }

        if ($request->filled('to_store_id')) {
            $query->where('to_store_id', 'like', '%' . $request->input('to_store_id') . '%');
        }

        if ($request->filled('product_id')) {
            $query->where('product_id', 'like', '%' . $request->input('product_id') . '%');
        }

        if ($request->filled('created_at')) {
            $query->where('created_at', $request->input('created_at'));
        }

        $dataTable = $query->get();

        // Pass the necessary data to the view, including options for filters
        return view('transfers.index', compact('dataTable', 'produits', 'boutiques'));
    }

    /**
     * Show the form for creating a new resource.
     *
     * @return \Illuminate\Http\Response
     */
    public function create()
    {
        //
    }

    /**
     * Store a newly created resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @return \Illuminate\Http\Response
     */
    public function store(Request $request)
    {
        $request->validate([
            'product_id' => 'required|exists:products,id',
            'from_store_id' => 'required|exists:stores,id',
            'to_store_id' => 'required|exists:stores,id|different:from_store_id',
            'quantity' => 'required|integer|min:1',
        ]);

        try {
            $productId = $request->product_id;
            $fromStoreId = $request->from_store_id;
            $toStoreId = $request->to_store_id;
            $quantity = $request->quantity;

            // Fetch the pivot data for the 'from' store
            $fromStoreProduct = DB::table('store_products')
                ->where('store_id', $fromStoreId)
                ->where('product_id', $productId)
                ->first();

            if (!$fromStoreProduct || $fromStoreProduct->quantity < $quantity) {
                return response()->json(['error' => 'Insufficient stock in the source store.'], 400);
            }

            // Deduct stock from the source store
            DB::table('store_products')
                ->where('store_id', $fromStoreId)
                ->where('product_id', $productId)
                ->decrement('quantity', $quantity);

            // Add stock to the destination store
            $storeProduct = StoreProduct::firstOrNew([
                'store_id' => $toStoreId,
                'product_id' => $productId,
            ]);

            $storeProduct->quantity = ($storeProduct->quantity ?? 0) + $quantity;
            $storeProduct->save();

            // Record the stock transfer
            StockTransfer::create([
                'product_id' => $productId,
                'from_store_id' => $fromStoreId,
                'to_store_id' => $toStoreId,
                'quantity' => $quantity,
            ]);

            return redirect()->route('transfers.index')->with('success', 'Le transfert a été effectué avec succès.');
        } catch (\Throwable $th) {
            return redirect()->route('transfers.index')->with('error', $th->getMessage());
        }
    }

    /**
     * Display the specified resource.
     *
     * @param  \App\Models\StoreProduct  $storeProduct
     * @return \Illuminate\Http\Response
     */
    public function show(StoreProduct $storeProduct)
    {
        //
    }

    /**
     * Show the form for editing the specified resource.
     *
     * @param  \App\Models\StoreProduct  $storeProduct
     * @return \Illuminate\Http\Response
     */
    public function edit($id)
    {
        $storeProduct = StockTransfer::find($id);
        $produits = Product::all();
        $boutiques = Store::all();
        return view('transfers.edit', compact('storeProduct', 'produits', 'boutiques'));
    }

    /**
     * Update the specified resource in storage.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \App\Models\StoreProduct  $storeProduct
     * @return \Illuminate\Http\Response
     */
    public function update(Request $request, $id)
    {
        $request->validate([
            'product_id' => 'required|exists:products,id',
            'from_store_id' => 'required|exists:stores,id',
            'to_store_id' => 'required|exists:stores,id|different:from_store_id',
            'quantity' => 'required|integer|min:1',
        ]);
        try {
        // Fetch the existing transfer record
            $transfer = StockTransfer::findOrFail($id);

            $productId = $request->product_id;
            $fromStoreId = $request->from_store_id;
            $toStoreId = $request->to_store_id;
            $newQuantity = $request->quantity;

            // Fetch the pivot data for the 'from' and 'to' stores
            $fromStoreProduct = DB::table('store_products')
                ->where('store_id', $fromStoreId)
                ->where('product_id', $productId)
                ->first();

            $toStoreProduct = DB::table('store_products')
                ->where('store_id', $toStoreId)
                ->where('product_id', $productId)
                ->first();

            // Check if the source store has enough stock for the new quantity
            if (!$fromStoreProduct || $fromStoreProduct->quantity < $newQuantity) {
                return response()->json(['error' => 'Insufficient stock in the source store.'], 400);
            }

            // Reverse the original transfer: Add back the old quantity to the source store
            DB::table('store_products')
                ->where('store_id', $fromStoreId)
                ->where('product_id', $productId)
                ->increment('quantity', $transfer->quantity);

            // Reverse the original transfer: Deduct the old quantity from the destination store
            DB::table('store_products')
                ->where('store_id', $toStoreId)
                ->where('product_id', $productId)
                ->decrement('quantity', $transfer->quantity);

            // Apply the updated transfer: Deduct the new quantity from the source store
            DB::table('store_products')
                ->where('store_id', $fromStoreId)
                ->where('product_id', $productId)
                ->decrement('quantity', $newQuantity);

            // Apply the updated transfer: Add the new quantity to the destination store
            DB::table('store_products')
                ->updateOrInsert(
                    ['store_id' => $toStoreId, 'product_id' => $productId],
                    ['quantity' => DB::raw('quantity + ' . $newQuantity)]
                );

            // Update the stock transfer record
            $transfer->update([
                'product_id' => $productId,
                'from_store_id' => $fromStoreId,
                'to_store_id' => $toStoreId,
                'quantity' => $newQuantity,
            ]);

            return redirect()->route('transfers.index')->with('success', 'Le transfert a été mis à jour avec succès.');
        } catch (\Throwable $th) {
            return redirect()->route('transfers.index')->with('error', $th->getMessage());
        }
    }

    /**
     * Remove the specified resource from storage.
     *
     * @param  \App\Models\StoreProduct  $storeProduct
     * @return \Illuminate\Http\Response
     */
    public function destroy(StoreProduct $storeProduct)
    {
        //
    }
}
