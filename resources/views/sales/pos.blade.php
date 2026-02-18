<!DOCTYPE html>
<html lang="en">
@include('layouts.head')
<body>
<style>
    .total { font-size: 18px; font-weight: bold; margin-top: 20px; }
    .product-row { display:flex; justify-content:space-between; align-items:center; margin:10px 0; padding:10px; border:1px solid #ccc; }
    .product-row .quantity-set,.product-row .price,.product-row .row-total { margin-right:10px; }
    .delete-btn { background-color:red; color:#fff; padding:5px 10px; border:none; cursor:pointer; }
    .delete-btn:hover { background-color:darkred; }

    .check-product {
        display:none; position:absolute; top:10px; right:10px; background:#007bff; color:#fff;
        width:20px; height:20px; border-radius:50%; display:flex; align-items:center; justify-content:center;
        font-size:14px; font-weight:bold;
    }
    .product-item.selected .check-product { display:flex; }

    .qty-price-group { display:flex; flex-direction:row; gap:16px; flex-wrap:wrap; }
    .qty-price-group .form-group { flex:1; min-width:120px; }
    @media (max-width: 768px) { .qty-price-group { flex-direction:column; } }
</style>

<div id="global-loader"><div class="whirly-loader"></div></div>

<div class="main-wrapper">
    @include('layouts.header')

    <div class="page-wrapper ms-0">
        <div class="content">
            <div class="row">
                <div class="col-lg-7 col-md-12 col-sm-12 tabs_wrapper">
                    <div class="page-header">
                        <div class="page-title">
                            <h4>POS</h4>
                            <h6>Manage your sales</h6>
                        </div>
                    </div>

                    {{-- <div class="form-group position-relative mb-3" style="max-width: 400px;">
                        <input type="text" class="form-control" id="posSearchInput" placeholder="Rechercher produit ou catégorie...">
                        <span id="clearSearchBtn" style="position:absolute; right:10px; top:50%; transform:translateY(-50%); cursor:pointer; display:none;">
                            <i class="fa fa-times-circle text-muted"></i>
                        </span>
                    </div> --}}

                    @include('layouts.flash')

                    {{-- Tabs header (Owl) --}}
                    <ul class="tabs owl-carousel owl-theme owl-product border-0" id="productTabs">
                        <li class="tab-item active" data-tab="all">
                            <div class="product-details"><h6>All</h6></div>
                        </li>
                        @foreach ($categories as $item)
                            <li class="tab-item" data-tab="{{ $item->slug }}">
                                <div class="product-details"><h6>{{ $item->slug }}</h6></div>
                            </li>
                        @endforeach
                    </ul>

                    <div class="tabs_container">
                        {{-- ALL tab (active at load) --}}
                        <div class="tab_content active" data-tab="all">
                            <div class="row">
                                @forelse ($stockedProducts as $dataItem)
                                    <div class="col-lg-4 col-sm-4 col-6 d-flex product-item"
                                         {{-- data-numeroFacture="{{ $numeroFacture }}" --}}
                                         data-sku="{{ $dataItem->sku }}"
                                         data-id="{{ $dataItem->id }}"
                                         data-price="{{ $dataItem->price_sale ?? 0 }}">
                                        <div class="productset flex-fill">
                                            <div class="productsetimg" style="position:relative;">
                                                <img src="{{ asset('products/' . $dataItem->image) }}" alt="img" style="height:170px">
                                                <h6>Qtity: {{ $dataItem->current_quantity }}</h6>
                                                <div class="check-product"><i class="fa fa-check"></i></div>
                                            </div>
                                            <div class="productsetcontent">
                                                <h4>{{ $dataItem->libelle }}</h4>
                                                <h6>
                                                    @foreach ($dataItem->categories as $cat)
                                                        {{ $cat->slug }}@if(!$loop->last), @endif
                                                    @endforeach
                                                </h6>
                                                <h4>Qtity/Ctn: {{ $dataItem->qtityCtn }}</h4>
                                                @php $l = $dataItem->latestLigneCommande; @endphp
                                                <h4>PR Unit: {{ $l && $l->unit_price_sale !== null ? ($l->unit_price_sale.' FG') : 'N/A' }}</h4>
                                                <h4>PR Ctn: {{ $l && $l->ctn_price_sale !== null ? ($l->ctn_price_sale.' FG') : 'N/A' }}</h4>
                                                <h4>PV Unit: {{ $dataItem->price_sale !== null ? ($dataItem->price_sale.' FG') : 'N/A' }}</h4>
                                            </div>
                                        </div>
                                    </div>
                                @empty
                                    <p class="text-muted">Aucun produit en stock.</p>
                                @endforelse
                            </div>
                        </div>

                        {{-- Category tabs --}}
                        @foreach ($categories as $category)
                            <div class="tab_content" data-tab="{{ $category->slug }}">
                                <div class="row">
                                    @foreach ($produits
                                                ->filter(fn($p) => $p->current_quantity > 0)
                                                ->filter(fn($p) => $p->categories->contains('slug', $category->slug)) as $dataItem)
                                        <div class="col-lg-4 col-sm-4 col-6 d-flex product-item"
                                             {{-- data-numeroFacture="{{ $numeroFacture }}" --}}
                                             data-sku="{{ $dataItem->sku }}"
                                             data-id="{{ $dataItem->id }}"
                                             data-price="{{ $dataItem->price_sale ?? 0 }}">
                                            <div class="productset flex-fill">
                                                <div class="productsetimg" style="position:relative;">
                                                    <img src="{{ asset('products/' . $dataItem->image) }}" alt="img" style="height:170px">
                                                    <h6>Qtity: {{ $dataItem->current_quantity }}</h6>
                                                    <div class="check-product"><i class="fa fa-check"></i></div>
                                                </div>
                                                <div class="productsetcontent">
                                                    <h4>{{ $dataItem->libelle }}</h4>
                                                    <h6>
                                                        @foreach ($dataItem->categories as $cat)
                                                            {{ $cat->slug }}@if(!$loop->last), @endif
                                                        @endforeach
                                                    </h6>
                                                    <h4>{{ $dataItem->sku }}</h4>
                                                    <h4>Qtity/Ctn: {{ $dataItem->qtityCtn }}</h4>
                                                    @php $l = $dataItem->latestLigneCommande; @endphp
                                                    <h4>PR Unit: {{ $l && $l->unit_price_sale !== null ? ($l->unit_price_sale.' FG') : 'N/A' }}</h4>
                                                    <h4>PR Ctn: {{ $l && $l->ctn_price_sale !== null ? ($l->ctn_price_sale.' FG') : 'N/A' }}</h4>
                                                    <h4>PV Unit: {{ $dataItem->price_sale !== null ? ($dataItem->price_sale.' FG') : 'N/A' }}</h4>
                                                </div>
                                            </div>
                                        </div>
                                    @endforeach
                                </div>
                            </div>
                        @endforeach
                    </div>
                </div>

                {{-- Right column: order --}}
                <div class="col-lg-5 col-md-5 col-sm-12">
                    <div class="order-list">
                        <div class="orderid">
                            <h4>Order List</h4>
                            {{-- <h5>Invoice id : #{{ $numeroFacture }}</h5> --}}
                        </div>
                        <div class="actionproducts">
                            <ul>
                                <li><a href="javascript:void(0);"><img src="{{ asset('assets/img/icons/return1.svg') }}" alt="img"></a></li>
                            </ul>
                        </div>
                    </div>

                    <div class="card card-order">
                        <form action="{{ route('sales.store') }}" method="POST" enctype="multipart/form-data">
                            @csrf
                            <div class="card-body pt-0">
                                <div class="product-table" id="product-list">
                                    <h5>Products List</h5>
                                </div>
                            </div>

                            <div class="split-card"></div>

                            <div class="card-body pt-0 pb-2">
                                <div class="setvalue">
                                    <ul>
                                        <li>
                                            <h5>Subtotal</h5>
                                            <h4 id="subtotal">0.00</h4>
                                        </li>
                                        <li>
                                            <h5>Autres Frais</h5>
                                            <input type="text" id="tax" style="width: 60px" class="form-control" value="0">
                                        </li>
                                        <li>
                                            <h5>Total</h5>
                                            <h4 id="finalTotal">0.00</h4>
                                            <input type="hidden" id="final_total" name="final_total">
                                        </li>
                                    </ul>
                                </div>

                                <h5>Information Customer</h5>
                                <div class="card-body">
                                    <div class="row">
                                        <div class="col-lg-12">
                                            <div class="select-split form-group">
                                                <div class="select-group w-100">
                                                    <select name="customer_id" id="customer_id" class="form-control">
                                                        <option value="">Sélectionner Client</option>
                                                        @foreach ($customers as $item)
                                                            <option value="{{ $item->id }}" {{ old('customer_id') == $item->id ? 'selected' : '' }}>
                                                                {{ $item->customerName.' '.$item->mark }}
                                                            </option>
                                                        @endforeach
                                                    </select>
                                                </div>
                                            </div>
                                        </div>

                                        <div class="col-12" id="addCustomerButton">
                                            <a href="javascript:void(0);" class="btn btn-adds" data-bs-toggle="modal" data-bs-target="#create">
                                                <i class="fa fa-plus me-2"></i>Add Customer
                                            </a>
                                        </div>

                                        <div class="col-lg-12">
                                            {{-- <input type="hidden" name="numeroFacture" value="{{ $numeroFacture }}"> --}}
                                            <div class="select-split form-group">
                                                <div class="select-group w-100">
                                                    <select name="store_id" id="store_id" class="form-control" {{ $userStoreId ? 'disabled' : '' }}>
                                                        <option value="">Sélectionner Magasin</option>
                                                        @if ($userStoreId)
                                                            <option value="{{ $userStoreId }}" selected>{{ App\Models\Store::find($userStoreId)->store_name }}</option>
                                                        @else
                                                            @foreach ($boutiques as $item)
                                                                <option value="{{ $item->id }}">{{ $item->store_name }}</option>
                                                            @endforeach
                                                        @endif
                                                    </select>
                                                    @if ($userStoreId)
                                                        <input type="hidden" name="store_id" value="{{ $userStoreId }}">
                                                    @endif
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>

                                <div class="split-card"></div>

                                <div class="row">
                                    <div class="col-sm-6 col-lg-6 col-12">
                                        <div class="form-group">
                                            <label for="avance">Avance Paid</label>
                                            <input type="text" id="avance" name="avance" value="0" class="form-control">
                                        </div>
                                    </div>
                                    <div class="col-sm-6 col-lg-6 col-12">
                                        <div class="form-group">
                                            <label for="paid_by">Method Payement</label>
                                            <select name="paid_by" id="paid_by" class="form-control">
                                                <option value="cash">Cash</option>
                                                <option value="check">Card</option>
                                                <option value="orange money">OM</option>
                                            </select>
                                        </div>
                                    </div>
                                    <div class="form-group">
                                        <label for="notes">Notes</label>
                                        <textarea name="notes" id="notes" class="form-control">Paiement Initial</textarea>
                                    </div>
                                    <div class="form-group">
                                        <button type="submit" class="btn btn-primary form-control">Confirm Command</button>
                                    </div>
                                </div>
                            </div>
                        </form>
                    </div>
                </div> {{-- /right column --}}
            </div>
        </div>
    </div>
</div>

{{-- Create Customer Modal --}}
<div class="modal fade" id="create" tabindex="-1" aria-labelledby="create" aria-hidden="true">
    <div class="modal-dialog modal-lg modal-dialog-centered" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Creer Client</h5>
                <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close"><span aria-hidden="true">×</span></button>
            </div>
            <div class="modal-body">
                <form id="addCustomerForm">
                    <meta name="csrf-token" content="{{ csrf_token() }}">
                    <div class="row">
                        <div class="col-lg-4 col-sm-12 col-12">
                            <div class="form-group">
                                <label for="customerName">Customer Name</label>
                                <input type="text" name="customerName" id="customerName" required>
                            </div>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12">
                            <div class="form-group">
                                <label for="mark">Customer Mark</label>
                                <input type="text" name="mark" id="mark" required>
                            </div>
                        </div>
                        <div class="col-lg-4 col-sm-12 col-12">
                            <div class="form-group">
                                <label for="tel">Phone</label>
                                <input type="text" name="tel" id="tel">
                            </div>
                        </div>
                        <div class="col-lg-12 col-sm-12 col-12">
                            <div class="form-group">
                                <label for="address">Address</label>
                                <textarea name="address" id="address" cols="30" rows="10"></textarea>
                            </div>
                        </div>
                    </div>
                    <div class="col-lg-12">
                        <button type="submit" class="btn btn-submit me-2">Submit</button>
                        <a class="btn btn-cancel" data-bs-dismiss="modal">Cancel</a>
                    </div>
                </form>
            </div>
        </div>
    </div>
</div>

{{-- Delete Order (UI only; no action bound) --}}
<div class="modal fade" id="delete" tabindex="-1" aria-hidden="true">
    <div class="modal-dialog modal-dialog-centered" role="document">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title">Order Deletion</h5>
                <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close"><span aria-hidden="true">×</span></button>
            </div>
            <div class="modal-body">
                <div class="delete-order"><img src="{{ asset('assets/img/icons/close-circle1.svg') }}" alt="img"></div>
                <div class="para-set text-center">
                    <p>The current order will be deleted as no payment has been <br> made so far.</p>
                </div>
                <div class="col-lg-12 text-center">
                    <a class="btn btn-danger me-2">Yes</a>
                    <a class="btn btn-cancel" data-bs-dismiss="modal">No</a>
                </div>
            </div>
        </div>
    </div>
</div>

{{-- JS assets --}}
<script src="{{ asset('assets/js/jquery-3.6.0.min.js') }}"></script>
<script src="{{ asset('assets/js/feather.min.js') }}"></script>
<script src="{{ asset('assets/js/jquery.slimscroll.min.js') }}"></script>
<script src="{{ asset('assets/js/jquery.dataTables.min.js') }}"></script>
<script src="{{ asset('assets/js/dataTables.bootstrap4.min.js') }}"></script>
<script src="{{ asset('assets/js/bootstrap.bundle.min.js') }}"></script>
<script src="{{ asset('assets/plugins/select2/js/select2.min.js') }}"></script>
<script src="{{ asset('assets/plugins/sweetalert/sweetalert2.all.min.js') }}"></script>
<script src="{{ asset('assets/plugins/sweetalert/sweetalerts.min.js') }}"></script>
<script src="{{ asset('assets/plugins/apexchart/apexcharts.min.js') }}"></script>
<script src="{{ asset('assets/plugins/apexchart/chart-data.js') }}"></script>
<script src="{{ asset('assets/js/script.js') }}"></script>

{{-- jQuery & Owl Carousel --}}
<script src="https://cdnjs.cloudflare.com/ajax/libs/jquery/3.6.0/jquery.min.js"></script>
<script src="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/owl.carousel.min.js"></script>
<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/OwlCarousel2/2.3.4/assets/owl.carousel.min.css">

<script>
$(document).ready(function () {
    // Owl carousel for tabs
    $(".owl-carousel").owlCarousel({
        items: 5,
        loop: false,
        margin: 10,
        nav: true
    });

    const tabItems = document.querySelectorAll('.tab-item');
    const tabContents = document.querySelectorAll('.tab_content');
    /* const searchInput = document.getElementById('posSearchInput');
    const clearSearchBtn = document.getElementById('clearSearchBtn'); */

    function activateTab(tabKey) {
        // header
        tabItems.forEach(t => t.classList.toggle('active', t.getAttribute('data-tab') === tabKey));
        // content
        tabContents.forEach(c => c.classList.toggle('active', c.getAttribute('data-tab') === tabKey));
        localStorage.setItem('activeTab', tabKey);
    }

    // initial: saved or 'all'
    const saved = localStorage.getItem('activeTab') || 'all';
    activateTab(saved);

    // header clicks
    document.querySelectorAll('.tab-item').forEach(item => {
        item.addEventListener('click', () => activateTab(item.getAttribute('data-tab')));
    });

    // SIMPLE SEARCH FUNCTIONALITY
    /* searchInput.addEventListener('input', function () {
        const term = this.value.trim().toLowerCase();
        clearSearchBtn.style.display = term ? 'inline' : 'none';

        if (!term) {
            // Reset: show all products in all tabs
            document.querySelectorAll('.product-item').forEach(product => {
                product.style.display = 'flex';
            });
            return;
        }

        // Search through ALL products
        document.querySelectorAll('.product-item').forEach(product => {
            const libelle = product.querySelector('.productsetcontent h5')?.textContent.toLowerCase() || '';
            const sku = product.getAttribute('data-sku')?.toLowerCase() || '';
            const cats = product.querySelector('.productsetcontent h6')?.textContent.toLowerCase() || '';
            
            const match = libelle.includes(term) || sku.includes(term) || cats.includes(term);
            
            // Show/hide individual products
            product.style.display = match ? 'flex' : 'none';
        });
    });

    clearSearchBtn.addEventListener('click', function () {
        searchInput.value = '';
        clearSearchBtn.style.display = 'none';
        // Reset all products to visible
        document.querySelectorAll('.product-item').forEach(product => {
            product.style.display = 'flex';
        });
        searchInput.focus();
    }); */

    // Add-to-cart via event delegation
    const productList = document.getElementById('product-list');
    let lineIndex = 0;

    document.querySelector('.tabs_container').addEventListener('click', function (e) {
        const item = e.target.closest('.product-item');
        if (!item) return;

        const sku = item.getAttribute('data-sku');
        const product_id = item.getAttribute('data-id');
        const basePrice = parseFloat(item.getAttribute('data-price')) || 0;
        const libelle = item.querySelector('.productsetcontent h5')?.textContent || '';
        const imageUrl = item.querySelector('.productsetimg img')?.src || '';

        // toggle selection class for all items with same product id (across tabs)
        document.querySelectorAll(`.product-item[data-id="${product_id}"]`).forEach(el => el.classList.toggle('selected'));

        // add/remove from order list by SKU
        const existingRow = productList.querySelector(`li.product-row[data-sku="${sku}"]`);
        if (existingRow) {
            existingRow.remove();
            updateTotals();
            return;
        }

        lineIndex++;
        const li = document.createElement('li');
        li.className = 'product-row';
        li.setAttribute('data-sku', sku);
        li.innerHTML = `
            <ul class="product-lists">
                <li>
                    <div class="productimg">
                        <div class="productimgs"><img src="${imageUrl}" alt="img"></div>
                        <div class="productcontet">
                            <h4>${libelle}</h4>
                            <div class="productlinkset"><h5>${sku}</h5></div>
                        </div>
                    </div>
                </li>

                <input type="hidden" name="sales[${lineIndex}][product_id]" value="${product_id}">

                <li class="qty-price-group">
                    <div class="quantity-set form-group">
                        <h6>Qty</h6>
                        <input type="number" style="width:150px" name="sales[${lineIndex}][quantity]"  class="quantity-field form-control" >
                    </div>

                    <div class="price form-group">
                        <h6>Prix</h6>
                        <input type="text" style="width:150px" name="sales[${lineIndex}][prix]" value="${basePrice}" class="price-field form-control">
                        <div class="text-danger price-error mt-1" style="font-size:0.9rem; display:none;"></div>
                    </div>                </li>

                <li>
                    <div class="row-total form-group">
                        <h6>Total</h6>
                        <input type="text" name="sales[${lineIndex}][total_price]" class="form-control row-total-price" readonly>
                    </div>
                </li>
            </ul>
        `;
        productList.appendChild(li);

        const qtyField = li.querySelector('.quantity-field');
        const priceField = li.querySelector('.price-field');
        const priceError = li.querySelector('.price-error');

        function updateRow() {
            const q = qtyField.value === '' ? '' : Math.max(1, parseFloat(qtyField.value));

            qtyField.value = q;
            const p = parseFloat(priceField.value) || 0;
            const rowTotal = q * p;
            li.querySelector('.row-total-price').value = rowTotal.toFixed(2);
            updateTotals();
        }

        priceField.addEventListener('input', function () {
            const entered = parseFloat(priceField.value) || 0;
            if (entered < basePrice) {
                priceError.textContent = `Le prix ne peut pas être inférieur à ${basePrice.toFixed(2)} GNF`;
                priceError.style.display = 'block';
                priceField.classList.add('is-invalid');
            } else {
                priceError.textContent = '';
                priceError.style.display = 'none';
                priceField.classList.remove('is-invalid');
            }
            updateRow();
        });

        qtyField.addEventListener('input', updateRow);

        // init
        updateRow();
    });

    function updateTotals() {
        let subtotal = 0;
        document.querySelectorAll('#product-list .product-row').forEach(row => {
            subtotal += parseFloat(row.querySelector('.row-total-price').value) || 0;
        });

        const taxAmount = parseFloat(document.getElementById('tax').value || '0');
        const finalTotal = subtotal + taxAmount;

        document.getElementById('subtotal').textContent = subtotal.toFixed(2);
        document.getElementById('finalTotal').textContent = finalTotal.toFixed(2);
        document.getElementById('final_total').value = finalTotal.toFixed(2);
    }
    document.getElementById('tax').addEventListener('input', updateTotals);

    // Show/Hide "Add Customer" button based on selection
    const addCustomerButton = document.getElementById('addCustomerButton');
    const selectCustomer = document.getElementById('customer_id');

    function showHideCustomerButton() {
        if (!selectCustomer.value) addCustomerButton.style.display = 'block';
        else addCustomerButton.style.display = 'none';
    }
    showHideCustomerButton();
    selectCustomer.addEventListener('change', showHideCustomerButton);

    // Add customer (AJAX)
    const addCustomerModal = new bootstrap.Modal(document.getElementById('create'));
    document.getElementById('addCustomerForm').addEventListener('submit', function (e) {
        e.preventDefault();
        const formData = new FormData(this);
        fetch('{{ route("pos.storeCustomer") }}', {
            method: 'POST',
            body: formData,
            headers: {
                'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content'),
                'Accept': 'application/json'
            }
        }).then(r => r.json())
          .then(data => {
            if (data.success) {
                const customerSelect = document.getElementById('customer_id');
                const opt = document.createElement('option');
                opt.value = data.customer.id;
                opt.textContent = `${data.customer.customerName} ${data.customer.mark}`;
                customerSelect.appendChild(opt);
                customerSelect.value = data.customer.id;
                showHideCustomerButton();
                addCustomerModal.hide();
                document.getElementById('addCustomerForm').reset();
            } else {
                console.log('Erreur lors de l\'ajout du client.');
            }
          }).catch(err => console.error(err));
    });
});
</script>
</script>
</body>
</html>
