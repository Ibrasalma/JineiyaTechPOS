<!DOCTYPE html>
<html lang="en">
@include('layouts.head')
<body>
    <div id="global-loader">
        <div class="whirly-loader"> </div>
    </div>

    <div class="main-wrapper">
        @include('layouts.header')
        @include('layouts.sidebar')

        <div class="page-wrapper">
            <div class="content">
                <div class="page-header">
                    <div class="page-title">
                        <h4>Modifier Vente</h4>
                    </div>
                    <div class="page-btn">
                        <a href="{{ url()->previous() }}" class="btn btn-added">
                            <img src="{{ asset('assets/img/icons/return1.svg') }}" alt="img" class="me-2">
                        </a>
                    </div>
                </div>
                @include('layouts.flash')
                <div class="card">
                    <div class="card-body">
                        <form action="{{ route('sales.updateFacture', $proforma->id) }}" id="commandForm" method="POST" enctype="multipart/form-data">
                            @csrf
                            <div class="row">
                                <input type="hidden" id="proformaId" name="id" value="{{ $proforma->id }}">
                                <div class="col-lg-3 col-sm-3 col-6">
                                    <div class="form-group">
                                        <label for="numero_facture">Identifier</label>
                                        <input type="text" name="numero_facture" id="numero_facture" class="form-control" value="{{ $proforma->numero_facture }}" readonly>
                                    </div>
                                </div>
                                <div class="col-lg-3 col-sm-3 col-6">
                                    <div class="form-group">
                                        <label for="updated_at">Date Proforma</label>
                                        <input type="date" class="form-control" id="updated_at" name="updated_at" placeholder="Date Proforma" value="{{ $proforma->updated_at->format('Y-m-d') }}" readonly>
                                    </div>
                                </div>
                                <div class="col-lg-3 col-sm-3 col-6">
                                    <div class="form-group">
                                        <label for="avance">Avance</label>
                                        <input type="text" class="form-control" id="avance" name="avance" placeholder="Frais Divers" value="{{ old('avance', $proforma->avance) }}">
                                        @error('avance')
                                        <span class="text-danger">{{ $message }}</span>
                                        @enderror
                                    </div>
                                </div>
                                <div class="col-lg-3 col-sm-3 col-6">
                                    <div class="form-group">
                                        <label for="paid_by">Method Payement</label>
                                        <select name="paid_by" id="paid_by" class="form-control">
                                            <option value="cash">Cash</option>
                                            <option value="check">Card</option>
                                            <option value="orange money">OM</option>
                                        </select>
                                        @error('paid_by')
                                        <span class="text-danger">{{ $message }}</span>
                                        @enderror
                                    </div>
                                </div>
                            </div>

                            <!-- Table for adding products dynamically -->
                            <div class="row">
                                <div class="table-responsive mb-3">
                                    <table class="table" id="orderTable">
                                        <thead>
                                            <tr>
                                                <th>#</th>
                                                <th>Image</th>
                                                <th>Product Name</th>
                                                <th>Quantity</th>
                                                <th>Prix V Unit</th>
                                                <th>Subtotal</th>
                                                <th>Actions</th>
                                            </tr>
                                        </thead>
                                        <tbody>
                                            <!-- Dynamic Rows Will Be Added Here -->
                                            @foreach ($ligneCommandes as $index => $ligne)
                                            <tr>
                                                <td>{{ $index + 1 }}</td>
                                                <td>
                                                    @if ($ligne->product->image)
                                                        <img src="{{ asset('products/' . $ligne->product->image) }}" alt="Image" width="50">
                                                    @endif
                                                </td>
                                                <td><input type="text" name="products[{{ $index }}][productName]" class="form-control item_no" value="{{ $ligne->product->libelle }}" readonly></td>
                                                <td><input type="text" name="products[{{ $index }}][quantity]" class="form-control quantity" value="{{ $ligne->quantity }}"></td>
                                                <td><input type="text" name="products[{{ $index }}][prix]" class="form-control prix" value="{{ $ligne->prix }}"></td>
                                                <td><input type="text" name="products[{{ $index }}][prixTotal]" class="form-control prixTotal" value="{{ $ligne->prixTotal }}" readonly></td>
                                                <td><a href="javascript:void(0);" class="btn btn-danger removeRowButton"><i class="fas fa-trash-alt"></i></a></td>
                                            </tr>
                                            @endforeach
                                        </tbody>
                                        <tfoot>
                                            <tr>
                                                <th colspan="3" class="text-right"><strong>Totaux</strong></th>
                                                <th id="totalPcs" class="text-right" style="font-weight:bold;">0</th>
                                                <th></th>
                                                <th id="totalSubtotal" class="text-right" style="font-weight:bold;">0.00</th>
                                                <input type="hidden" name="total_subtotal" id="total_subtotal" />
                                            </tr>
                                        </tfoot>
                                    </table>
                                </div>
                            </div>

                            <!-- Submit / Cancel -->
                            <div class="col-lg-12 mt-3">
                                <button type="submit" id="submitFormbutton" class="btn btn-submit me-2">Soumettre</button>
                            </div>
                        </form>
                    </div>
                </div>
            </div>
        </div>
    </div>
    <!-- Confirmation Modal -->
    <div class="modal fade" id="confirmationModal" tabindex="-1" aria-labelledby="confirmationModalLabel" aria-hidden="true">
      <div class="modal-dialog">
        <div class="modal-content">
          <div class="modal-header">
            <h5 class="modal-title" id="confirmationModalLabel">Confirm Action</h5>
            <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
          </div>
          <div class="modal-body">
            Voulez-vous vraiment annuler?
          </div>
          <div class="modal-footer">
            <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">No</button>
            <button type="button" class="btn btn-danger" id="confirmCancel">Oui, Annuler</button>
          </div>
        </div>
      </div>
    </div>
    <!-- Alert Modal -->
    <div class="modal fade" id="alertModal" tabindex="-1" aria-labelledby="alertModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="alertModalLabel">Avertissement</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body">
                    Veuillez entrer la date, ou avance ou moyen paiement avant de soumettre.
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Fermer</button>
                </div>
            </div>
        </div>
    </div>

    <div class="modal fade" id="alertModalImage" tabindex="-1" aria-labelledby="alertModalLabel" aria-hidden="true">
        <div class="modal-dialog">
            <div class="modal-content">
                <div class="modal-header">
                    <h5 class="modal-title" id="alertModalLabel">INFORMATION</h5>
                    <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">X</button>
                </div>
                <div class="modal-body">
                    <p id="modalMessage"></p>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Fermer</button>
                </div>
            </div>
        </div>
    </div>

    @include('layouts.scripts')
    <!-- JavaScript for Modal and Table Management -->
    <script>
        document.addEventListener('DOMContentLoaded', function () {
               // Validation function for numeric fields
               function validateNumericInput(input) {
                const value = parseFloat(input.value);
                if (isNaN(value) || value <= 0) {
                    input.classList.add('is-invalid');
                    input.classList.remove('is-valid');
                    return false;
                } else {
                    input.classList.add('is-valid');
                    input.classList.remove('is-invalid');
                    return true;
                }
            }

            // Function to check if required fields are filled
            function validateRequiredField(input) {
                if (input.value.trim() === '') {
                    input.classList.add('is-invalid');
                    input.classList.remove('is-valid');
                    return false;
                } else {
                    input.classList.add('is-valid');
                    input.classList.remove('is-invalid');
                    return true;
                }
            }

            function showModal(message) {
                document.getElementById('modalMessage').textContent = message;
                const alertModal = new bootstrap.Modal(document.getElementById('alertModalImage'));
                alertModal.show();
            }

            // Optional: Preview image before submission (display thumbnail)
            document.querySelector('#orderTable tbody').addEventListener('change', function (event) {
                if (event.target.type === 'file') {
                    const fileInput = event.target;
                    const file = fileInput.files[0];
                    const previewElement = fileInput.closest('tr').querySelector('.image-preview'); // Assuming you want a preview

                    if (file && previewElement) {
                        const reader = new FileReader();
                        reader.onload = function (e) {
                            previewElement.src = e.target.result;
                        };
                        reader.readAsDataURL(file);
                    }
                }
            });

            // Event listener for real-time validation of table fields
            document.querySelector('#orderTable tbody').addEventListener('input', function (event) {
                const input = event.target;

                // Validate product name (text field)
                if (input.name.includes('[productName]')) {
                    validateRequiredField(input);
                }

                // Validate numeric fields (cartons, qty_per_ctn, price, etc.)
                if (input.classList.contains('quantity') || input.classList.contains('prix')) {
                    validateNumericInput(input);
                    updateSubtotal(input.closest('tr'));  // Recalculate subtotal after input validation
                }

                // Trigger update of totals
                updateTotal();
            });
        
            updateTotal();
            let rowIndex = document.querySelectorAll('#orderTable tbody tr').length;

            document.querySelector('#orderTable tbody').addEventListener('change', function (event) {
                if (event.target.type === 'file') {
                    const fileInput = event.target;
                    const file = fileInput.files[0];

                    if (file) {
                        let previewElement = fileInput.closest('tr').querySelector('.image-preview');
                        if (!previewElement) {
                            previewElement = document.createElement('img');
                            previewElement.classList.add('image-preview');
                            previewElement.style.maxWidth = '80px';
                            previewElement.style.maxHeight = '80px';
                            previewElement.style.display = 'block';
                            previewElement.style.marginTop = '5px';

                            fileInput.parentNode.appendChild(previewElement);
                        }

                        const reader = new FileReader();
                        reader.onload = function (e) {
                            previewElement.src = e.target.result;
                            previewElement.style.display = 'block'; // Make sure it appears
                        };
                        reader.readAsDataURL(file);
                    }
                }
            });

            // Remove row
            document.querySelector('#orderTable tbody').addEventListener('click', function (event) {
                if (event.target.closest('.removeRowButton')) {
                    event.target.closest('tr').remove();
                    updateTotal();
                }
            });

            // Calculate subtotal
            document.querySelector('#orderTable tbody').addEventListener('input', function (event) {
                if (
                   input.classList.contains('quantity') || input.classList.contains('prix')
                ) {
                    updateSubtotal(event.target.closest('tr'));
                }
            });
            // Function to calculate subtotal for a row
            function updateSubtotal(row) {
                const quantity = parseFloat(row.querySelector('.quantity').value) || 0;
                const price = parseFloat(row.querySelector('.prix').value) || 0;

                const subtotal = quantity * price;
                row.querySelector('.prixTotal').value = subtotal.toFixed(2);

                updateTotal();
            }

            // Function to update total values in the footer
            function updateTotal() {
                let totalPcs = 0;
                let totalSubtotal = 0;

                document.querySelectorAll('#orderTable tbody tr').forEach(row => {
                    const quantity = parseFloat(row.querySelector('.quantity').value) || 0;
                    const subtotal = parseFloat(row.querySelector('.prixTotal').value) || 0;

                    totalPcs += quantity;
                    totalSubtotal += subtotal;
                });

                document.getElementById('totalPcs').textContent = totalPcs;
                document.getElementById('totalSubtotal').textContent = totalSubtotal.toFixed(2);
                document.getElementById('total_subtotal').value = totalSubtotal.toFixed(2);
            }

            // Form submission
            const proformaId = document.getElementById('proformaId').value;
            $(document).ready(function () {
                $('#commandForm').on('submit', function (e) {
                    e.preventDefault(); // Prevent page reload

                    let formData = new FormData(this);
                    if (!proformaId) {
                        $('#modalMessage').html("ID de la proforma manquant.");
                        $('#alertModalImage').modal('show');
                        return;
                    }
                    $.ajax({
                        url: `/sales/modifier/${proformaId}`,
                        method: "POST",
                        data: formData,
                        processData: false,
                        contentType: false,
                        beforeSend: function () {
                            // Optional: show a loader or disable the button
                        },
                        success: function (response) {
                            // Show success message in a Bootstrap modal
                            $('#modalMessage').html('Facture modified avec succès.');
                            $('#alertModalImage').modal('show');
                        },
                        error: function (xhr) {
                            let message = 'Une erreur est survenue.';

                            if (xhr.status === 422) {
                                // Validation errors
                                let errors = xhr.responseJSON.errors;
                                message = '';
                                $.each(errors, function (key, value) {
                                    message += value + '<br>';
                                });
                            } else if (xhr.responseJSON && xhr.responseJSON.error) {
                                message = xhr.responseJSON.error;
                            } else {
                                message = xhr.statusText || message;
                            }

                            // Set message and show modal
                            $('#modalMessage').html(message);
                            $('#alertModalImage').modal('show');
                        }
                    });
                });
            });
        });
    </script>
</body>
</html>
