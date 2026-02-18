<?php

namespace App\Http\Controllers;

use App\Models\CategoryProduct;
use App\Models\Facture;
use App\Models\Logistic;
use App\Models\LigneCommande;
use App\Models\Payment;
use App\Models\Expense;
use App\Models\Purchase;
use App\Models\Sale;
use App\Models\StockTransfer;
use App\Models\StoreProduct;
use App\Models\Customer;
use App\Models\Product;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\DB;

class BaseDonneeController extends Controller
{
    public function __construct()
    {
        $this->middleware('auth.check');
    }
    public function index(){
        $category_products = CategoryProduct::count();
        $customers = Customer::count();
        $expenses = Expense::count();
        $factures = Facture::count();
        $ligne_commandes = LigneCommande::count();
        $logistics = Logistic::count();
        $payments = Payment::count();
        $products = Product::count();
        $purchases = Purchase::count();
        $sales = Sale::count();
        $stock_transfers = StockTransfer::count();
        $stores = Store::count();
        $store_products = StoreProduct::count();
        $listTables = [
            [$category_products, 'category_products'],
            [$customers, 'customers'],
            [$expenses, 'expenses'],
            [$factures, 'factures'],
            [$ligne_commandes, 'ligne_commandes'],
            [$logistics, 'logistics'],
            [$payments, 'payments'],
            [$products, 'products'],
            [$purchases, 'purchases'],
            [$sales, 'sales'],
            [$stock_transfers, 'stock_transfers'],
            [$stores, 'stores'],
            [$store_products, 'store_products']
        ];

        return view('baseDonne.index', compact('listTables'));
    }
    public function delete($id){
        //dd($id);
        try {
            DB::statement('SET FOREIGN_KEY_CHECKS=0;'); // Disable foreign key constraints
            DB::table($id)->truncate();
            DB::statement('SET FOREIGN_KEY_CHECKS=1;');
            return redirect()->back()->with('success','Table '.$id.' a été vidée avec succès');
        } catch (\Throwable $th) {
            return redirect()->back()->with('error', 'Erreur lors de la suppression des données : '.$th->getMessage());
        }
    }
}
