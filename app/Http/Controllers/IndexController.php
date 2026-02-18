<?php

namespace App\Http\Controllers;

use Illuminate\Http\Request;
use App\Models\Customer;
use App\Models\Expense;
use App\Models\Facture;
use App\Models\Logistic;
use App\Models\Payment;
use App\Models\Product;
use App\Models\StoreProduct;
use App\Models\Achat;
use App\Models\LigneCommande;
use App\Models\Store;
use App\Models\Sale;
use App\Models\Category;
use Illuminate\Support\Facades\DB;

class IndexController extends Controller
{
    public function __construct()
    {
        $this->middleware('auth.check');
    }
    public function index(Request $request)
    {
        if (auth()->user()->role_id == 3) {
            $userStoreId = auth()->user()->id;
            try {
                $store_id = Store::where('user_id', $userStoreId)->first()->id;
            } catch (\Throwable $th) {
                return redirect('login')->with('error', 'Dites au manager de vous attribuer à une boutique afin de pouvoir continuer');
            }
            $total_purchases = Achat::where('store_id', $store_id)
                ->selectRaw('SUM(grand_total) as total')
                ->value('total');
            $total_sales = Facture::where('store_id', $store_id)->sum('montant_total');
            $total_sales_paid = Facture::where('store_id', $store_id)
                ->withSum('paiements as total_versement', 'versement')
                ->get()
                ->sum('total_versement');
            $total_expenses = Expense::all()->sum('amount');
            $total_customers = Customer::all()->count();
            $total_quantities = StoreProduct::where('store_id', $store_id)->sum('quantity');
            $total_purchase_invoices = Achat::where('store_id', $store_id)->count();
            $total_sales_invoices = Facture::where('store_id', $store_id)->count();
            $latestPurchases = Achat::where('store_id', $store_id)->select('achats.*')
                ->join(DB::raw('(SELECT MAX(id) as id FROM achats) as latest_purchases'), 'achats.id', '=', 'latest_purchases.id')
                ->orderBy('achats.created_at', 'desc')
                ->take(5)
                ->get();

            $latestSales = Sale::where('store_id', $store_id)->with('product')
                ->orderBy('created_at', 'desc')
                ->take(5)
                ->get();

            $salesData = DB::table('sales')
                ->where('tenant_id', '=', auth()->user()->tenant_id)
                ->where('store_id', $store_id)
                ->select(DB::raw('SUM(quantity) as total'), DB::raw('MONTH(created_at) as month'))
                ->groupBy('month')
                ->pluck('total', 'month')
                ->toArray();

            $purchasesData = DB::table('achats')
                ->where('tenant_id', '=', auth()->user()->tenant_id)
                ->where('store_id', $store_id)
                ->select(DB::raw('SUM(total_pcs) as total'), DB::raw('MONTH(created_at) as month'))
                ->groupBy('month')
                ->pluck('total', 'month')
                ->toArray();

            $gains = Sale::where('store_id', $store_id)->sum('interet');
            // Get data for each month
            $months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
            $sales = [];
            $purchases = [];

            foreach (range(1, 12) as $month) {
                $sales[] = $salesData[$month] ?? 0;
                $purchases[] = - ($purchasesData[$month] ?? 0); // Negate purchase values for the chart
            }
        } else {
            $total_purchases = Achat::selectRaw('SUM(grand_total) as total')
                ->value('total');
            $total_sales = Facture::all()->sum('montant_total');
            $total_sales_paid = Payment::all()->sum('versement');
            $total_expenses = Expense::all()->sum('amount');
            $total_customers = Customer::all()->count();
            $total_quantities = StoreProduct::all()->sum('quantity');
            $total_purchase_invoices = Achat::all()->count();
            $total_sales_invoices = Facture::all()->count();
            $latestPurchases = Achat::select('achats.*')
                ->join(DB::raw('(SELECT MAX(id) as id FROM achats) as latest_purchases'), 'achats.id', '=', 'latest_purchases.id')
                ->orderBy('achats.created_at', 'desc')
                ->take(5)
                ->get();
            $latestSales = Sale::with('product')
                ->orderBy('created_at', 'desc')
                ->take(5)
                ->get();
            $salesData = DB::table('sales')
                ->where('tenant_id', '=', auth()->user()->tenant_id)
                ->select(DB::raw('SUM(quantity) as total'), DB::raw('MONTH(created_at) as month'))
                ->groupBy('month')
                ->pluck('total', 'month')
                ->toArray();

            $purchasesData = DB::table('achats')
                ->where('tenant_id', '=', auth()->user()->tenant_id)
                ->select(DB::raw('SUM(total_pcs) as total'), DB::raw('MONTH(created_at) as month'))
                ->groupBy('month')
                ->pluck('total', 'month')
                ->toArray();
            $gains = Sale::all()->sum('interet');
            // Get data for each month
            $months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
            $sales = [];
            $purchases = [];

            foreach (range(1, 12) as $month) {
                $sales[] = $salesData[$month] ?? 0;
                $purchases[] = - ($purchasesData[$month] ?? 0); // Negate purchase values for the chart
            }
        }
        $customers = Customer::all();
        $query = Facture::query();

        if ($request->filled('customer_id')) {
            $query->where('customer_id', 'like', '%' . $request->customer_id . '%');
        }
        if ($request->filled('created_at')) {
            $query->whereDate('created_at', $request->created_at);
        }

        if (auth()->user()->role_id == 3) {
            $store = Store::where('user_id', auth()->id())->first();
            $query->where('store_id', $store->id);
        }

        $factures = $query->with('paiements')->get();

        // Group by customer + date (as Y-m-d)
        $grouped = $factures->groupBy(function ($facture) {
            return $facture->customer_id . '|' . $facture->created_at->format('Y-m-d');
        });

        return view('index', compact('latestPurchases', 'latestSales', 'total_purchases', 'total_sales', 'total_sales_paid', 'total_expenses', 'total_customers', 'total_quantities', 'total_purchase_invoices', 'total_sales_invoices', 'gains', 'sales', 'purchases', 'months', 'grouped', 'customers'));
    }
}
