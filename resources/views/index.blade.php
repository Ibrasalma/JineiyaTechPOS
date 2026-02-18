@extends('layouts.template')
@section('content')
<div class="content">
    <h3>Global Data</h3>
    <div class="row">
        <div class="col-lg-3 col-sm-6 col-12">
            <div class="dash-widget">
                <div class="dash-widgetimg">
                    <span><img src="{{ asset('assets/img/icons/dash2.svg') }}" alt="img"></span>
                </div>
                <div class="dash-widgetcontent">
                    <h5><span class="counters" data-count="{{ $total_purchases }}">{{ numberDelimiter($total_purchases) }}</span> FG</h5>
                    <h6>Total Achat</h6>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12">
            <div class="dash-widget dash1">
                <div class="dash-widgetimg">
                    <span><img src="{{ asset('assets/img/icons/dash2.svg') }}" alt="img"></span>
                </div>
                <div class="dash-widgetcontent">
                    <h5><span class="counters" data-count="{{ $total_sales }}">{{ numberDelimiter($total_sales) }}</span> FG</h5>
                    <h6>Total Ventes</h6>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12">
            <div class="dash-widget dash3">
                <div class="dash-widgetimg">
                    <span><img src="{{ asset('assets/img/icons/dash2.svg') }}" alt="img"></span>
                </div>
                <div class="dash-widgetcontent">
                    <h5><span class="counters" data-count="{{ $total_expenses }}">{{ numberDelimiter($total_expenses) }}</span> FG</h5>
                    <h6>Total dépenses</h6>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12 d-flex">
            <div class="dash-count das3">
                <div class="dash-counts">
                    <h4>{{ $gains }} FG</h4>
                    <h5>Gains</h5>
                </div>
                <div class="dash-imgs">
                    <i data-feather="credit-card"></i>
                </div>
            </div>
        </div>
    </div>
    @if(auth()->user()->role_id !== 3)
    @foreach (App\Models\Store::all() as $item)
    <h3>{{ $item->store_name }}</h3>
    @php
    $total_purchases = App\Models\Achat::where('store_id', $item->id)->selectRaw('SUM(grand_total) as total')->value('total');
    $total_sales = App\Models\Facture::where('store_id', $item->id)->sum('montant_total');
    $total_expenses = App\Models\Expense::where('user_id', App\Models\Store::find($item->id)->user_id)->sum('amount');
    $gains = App\Models\Sale::where('store_id', $item->id)->sum('interet');
    @endphp
    <div class="row">
        <div class="col-lg-3 col-sm-6 col-12">
            <div class="dash-widget">
                <div class="dash-widgetimg">
                    <span><img src="{{ asset('assets/img/icons/dash2.svg') }}" alt="img"></span>
                </div>
                <div class="dash-widgetcontent">
                    <h5><span class="counters" data-count="{{ $total_purchases }}">{{ numberDelimiter($total_purchases) }}</span> FG</h5>
                    <h6>Total Achat</h6>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12">
            <div class="dash-widget dash1">
                <div class="dash-widgetimg">
                    <span><img src="{{ asset('assets/img/icons/dash2.svg') }}" alt="img"></span>
                </div>
                <div class="dash-widgetcontent">
                    <h5><span class="counters" data-count="{{ $total_sales }}">{{ numberDelimiter($total_sales) }}</span> FG</h5>
                    <h6>Total Ventes</h6>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12">
            <div class="dash-widget dash3">
                <div class="dash-widgetimg">
                    <span><img src="{{ asset('assets/img/icons/dash2.svg') }}" alt="img"></span>
                </div>
                <div class="dash-widgetcontent">
                    <h5><span class="counters" data-count="{{ $total_expenses }}">{{ numberDelimiter($total_expenses) }}</span> FG</h5>
                    <h6>Total dépenses</h6>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12 d-flex">
            <div class="dash-count das3">
                <div class="dash-counts">
                    <h4>{{ $gains }} FG</h4>
                    <h5>Gains</h5>
                </div>
                <div class="dash-imgs">
                    <i data-feather="credit-card"></i>
                </div>
            </div>
        </div>
    </div>
    @endforeach
    @endif
    <div class="row">
        <div class="col-lg-3 col-sm-6 col-12 d-flex">
            <div class="dash-count">
                <div class="dash-counts">
                    <h4>{{ $total_customers }}</h4>
                    <h5>Clients</h5>
                </div>
                <div class="dash-imgs">
                    <i data-feather="user"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12 d-flex">
            <div class="dash-count das1">
                <div class="dash-counts">
                    <h4>{{ $total_quantities }}</h4>
                    <h5>Quantité en Stock</h5>
                </div>
                <div class="dash-imgs">
                    <i data-feather="database"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12 d-flex">
            <div class="dash-count das2">
                <div class="dash-counts">
                    <h4>{{ $total_purchase_invoices }}</h4>
                    <h5>Factures d'achat</h5>
                </div>
                <div class="dash-imgs">
                    <i data-feather="file-text"></i>
                </div>
            </div>
        </div>
        <div class="col-lg-3 col-sm-6 col-12 d-flex">
            <div class="dash-count das3">
                <div class="dash-counts">
                    <h4>{{ $total_sales_invoices }}</h4>
                    <h5>Factures de vente</h5>
                </div>
                <div class="dash-imgs">
                    <i data-feather="file"></i>
                </div>
            </div>
        </div>
    </div>
    <div class="row">
        <div class="col-lg-12 col-sm-12 col-12 d-flex">
            <div class="card flex-fill">
                <div class="card-header pb-0 d-flex justify-content-between align-items-center">
                    <h5 class="card-title mb-0">Ventes & Achats</h5>
                    <div class="graph-sets">
                        <ul>
                            <li>
                                <span>Ventes</span>
                            </li>
                            <li>
                                <span>Achats</span>
                            </li>
                        </ul>
                    </div>
                </div>
                <div class="card-body">
                    <div id="sales_charts"></div>
                </div>
            </div>
        </div>
        <div class="col-lg-12 col-sm-12 col-12 d-flex">
            <div class="card flex-fill">
                <div class="card-header pb-0 d-flex justify-content-between align-items-center">
                    <h5 class="card-title mb-0">Rapport Journalier</h5>
                </div>
                <div class="card-body">
                    <div class="table-top">
                        <div class="search-set">
                            <div class="search-path">
                                <a class="btn btn-filter" id="filter_search">
                                    <img src="{{ asset('assets/img/icons/filter.svg') }}" alt="img">
                                    <span><img src="{{ asset('assets/img/icons/closes.svg') }}" alt="img"></span>
                                </a>
                            </div>
                            <div class="search-input">
                                <a class="btn btn-searchset"><img src="{{ asset('assets/img/icons/search-white.svg') }}" alt="img"></a>
                            </div>
                        </div>
                    </div>
                    <div class="card" id="filter_inputs">
                        <div class="card-body pb-0">
                            <form action="{{ route('home') }}" method="GET"> <!-- Update to GET method -->
                                @csrf
                                <div class="row">
                                   
                                    <div class="col-lg-3 col-sm-6 col-12">
                                        <div class="form-group">
                                            <select name="customer_id" id="customer_id" class="form-control">
                                                <option value="">Selectionner Client</option>
                                                @foreach ($customers as $item)
                                                <option value="{{ $item->id }}" {{ request('customer_id') == $item->id ? 'selected' : '' }}>{{ $item->customerName }}</option>
                                                @endforeach
                                            </select>
                                        </div>
                                    </div>
                                    <div class="col-lg-3 col-sm-6 col-12">
                                        <div class="form-group">
                                            <input type="date" name="created_at" value="{{ request('created_at') }}" placeholder="date creation" class="form-control">
                                        </div>
                                    </div>
                                    <div class="col-lg-3 col-sm-6 col-12 d-flex align-items-center">
                                        <div class="form-group d-flex">
                                            <button type="submit" class="btn btn-filters me-2"><img src="assets/img/icons/search-whites.svg" alt="img"></button>
                                            <a href="{{ route('home') }}" class="btn btn-secondary">Annuler</a>
                                        </div>
                                    </div>
                                </div>
                            </form>
                        </div>
                    </div>
                    <div class="table-responsive">
                        <table class="table  datanew">
                            <thead>
                                <tr>
                                    <th>Date Commande</th>
                                    <th>Information Client</th>
                                    <th>Quantité</th>
                                    <th>Montant Total</th>
                                    <th>Montant Paid</th>
                                    <th>Reste à payer</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($grouped as $key => $factures)
                                    @php
                                        [$customerId, $date] = explode('|', $key);
                                        $customer = \App\Models\Customer::find($customerId);

                                        $totalQuantity = $factures->sum('quantity');
                                        $totalMontant = $factures->sum('montant_total');
                                        $totalReste = $factures->sum('reste');

                                        // Sum latest paiement of each facture
                                        $totalPaye = $factures->sum(function ($facture) {
                                            return optional($facture->paiements()->latest()->first())->total_paye ?? 0;
                                        });
                                    @endphp
                                <tr>
                                    <td>{{ $date }}</td>
                                    <td>{{ $customer->customerName ?? 'N/A' }}</td>
                                    <td>{{ $totalQuantity }}</td>
                                    <td>{{ number_format($totalMontant, 2) }}</td>
                                    <td>{{ number_format($totalPaye, 2) }}</td>
                                    <td>{{ number_format($totalReste, 2) }}</td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>
        {{--<div class="col-lg-4 col-sm-12 col-12 d-flex">
            <div class="card flex-fill">
                <div class="card-header pb-0 d-flex justify-content-between align-items-center">
                    <h4 class="card-title mb-0">Produits Recemment Ajoutés</h4>
                    <div class="dropdown">
                        <a href="javascript:void(0);" data-bs-toggle="dropdown" aria-expanded="false" class="dropset">
                            <i class="fa fa-ellipsis-v"></i>
                        </a>
                        <ul class="dropdown-menu" aria-labelledby="dropdownMenuButton">
                            <li>
                                <a href="{{ route('produits.index') }}" class="dropdown-item">Liste des Produits</a>
                            </li>
                            <li>
                                <a href="{{ route('boutiques.create') }}" class="dropdown-item">Ajouter Produit</a>
                            </li>
                        </ul>
                    </div>
                </div>
                <div class="card-body">
                    <div class="table-responsive dataview">
                        <table class="table datatable ">
                            <thead>
                                <tr>
                                    <th>No</th>
                                    <th>Produit</th>
                                    <th>Prix</th>
                                </tr>
                            </thead>
                            <tbody>
                                @foreach ($latestPurchases as $item)
                                <tr>
                                    <td>{{ $item->achat->identifier }}</td>
                                    <td class="productimgname">
                                        <a href="#" class="product-img">
                                            <img src="{{ asset('products/' . $item->productImage) }}" alt="product">
                                        </a>
                                        <a href="#">{{ $item->product->libelle }}</a>
                                    </td>
                                    <td>{{ numberDelimiter($item->price) }} FG</td>
                                </tr>
                                @endforeach
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>
        </div>--}}
    </div>
    <div class="card mb-0">
        <div class="card-body">
            <h4 class="card-title">Ventes Récentes</h4>
            <div class="table-responsive dataview">
                <table class="table datatable ">
                    <thead>
                        <tr>
                            <th>Numero Facture</th>
                            <th>Info Produit</th>
                            <th>Quantité</th>
                            <th>Prix</th>
                            <th>Soustotal</th>
                            <th>Date</th>
                        </tr>
                    </thead>
                    <tbody>
                        @foreach ($latestSales as $item)
                        <tr>
                            <td>{{ $item->numeroFacture }}</td>
                            <td class="productimgname">
                                <a href="" class="product-img">
                                    <img src="{{ asset('products/' . $item->produitImage) }}" alt="product">
                                </a>
                                <a href="">{{ $item->produit }}</a>
                            </td>
                            <td>{{ $item->quantity }}</td>
                            <td>{{ numberDelimiter($item->price) }} FG</td>
                            <td>{{ numberDelimiter($item->prixTotal) }} FG</td>
                            <td>{{ $item->updated_at }} FG</td>
                        </tr>
                        @endforeach
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</div>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        if ($('#sales_charts').length > 0) {
            var options = {
                series: [
                    {
                        name: 'Ventes',
                        data: @json($sales),  // Pass sales data from the controller
                    },
                    {
                        name: 'Achats',
                        data: @json($purchases),  // Pass purchases data from the controller
                    }
                ],
                colors: ['#28C76F', '#EA5455'],
                chart: {
                    type: 'bar',
                    height: 300,
                    stacked: true,
                    zoom: {
                        enabled: true
                    }
                },
                responsive: [
                    {
                        breakpoint: 280,
                        options: {
                            legend: {
                                position: 'bottom',
                                offsetY: 0
                            }
                        }
                    }
                ],
                plotOptions: {
                    bar: {
                        horizontal: false,
                        columnWidth: '20%',
                        endingShape: 'rounded'
                    }
                },
                xaxis: {
                    categories: @json($months),  // Pass month names from the controller
                },
                legend: {
                    position: 'right',
                    offsetY: 40
                },
                fill: {
                    opacity: 1
                }
            };

            var chart = new ApexCharts(document.querySelector("#sales_charts"), options);
            chart.render();
        }
    });
</script>
@endsection
