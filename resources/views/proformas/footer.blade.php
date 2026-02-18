<div class="modal fade" id="alertModalImage" tabindex="-1" aria-labelledby="alertModalLabel" aria-hidden="true">
    <div class="modal-dialog">
        <div class="modal-content">
            <div class="modal-header">
                <h5 class="modal-title" id="alertModalLabel">ALERTE!!!</h5>
                <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close">X</button>
            </div>
            <div class="modal-body">
                <p id="modalMessage"></p>
            </div>
            <div class="modal-footer">
                <button type="button" id="closeModalBtn" class="btn btn-secondary" data-bs-dismiss="modal">Fermer</button>
            </div>
        </div>
    </div>
</div>
<!-- Preloader Overlay -->
<div id="preloaderOverlay"
     style="display:none; position:fixed; top:0; left:0; width:100%; height:100%; background:rgba(255,255,255,0.8); z-index:9999; text-align:center;">
    <div style="position:absolute; top:50%; left:50%; transform:translate(-50%, -50%);">
        <div class="spinner-border text-primary" role="status" style="width:3rem; height:3rem;">
            <span class="visually-hidden">Loading...</span>
        </div>
        <p class="mt-3">Veuillez patienter...</p>
    </div>
</div>
@include('layouts.scripts')
<!-- JavaScript for Modal and Table Management -->
<script>
document.addEventListener('DOMContentLoaded', function () {
    let allowLeave = false;
    const leaveBtn = document.getElementById('leave-page-btn');
    const confirmBtn = document.getElementById('confirm-leave');
    let targetUrl = '';

    // Block all navigation attempts unless allowLeave is true
    window.addEventListener('beforeunload', function (e) {
        if (!allowLeave) {
            e.preventDefault();
            e.returnValue = '';
        }
    });

    // Back button click -> show confirmation modal
    leaveBtn.addEventListener('click', function (e) {
        e.preventDefault();
        targetUrl = leaveBtn.getAttribute('href');
        const modal = new bootstrap.Modal(document.getElementById('leaveConfirmModal'));
        modal.show();
    });

    // Confirm leave -> allow and navigate
    confirmBtn.addEventListener('click', function () {
        allowLeave = true;
        window.location.href = targetUrl;
    });
});
</script>
<script>
(function() {
  const realShippment = document.getElementById('shippment');
  const realTotalCbm  = document.getElementById('total_cbm');
 const realMonnaie  = document.getElementById('currency');
 const realTaux  = document.getElementById('taux');

  const modalEl    = document.getElementById('gateModal');
  const modalShip  = document.getElementById('modal_shippment');
  const modalCbm   = document.getElementById('modal_total_cbm');
 const modalCurrency   = document.getElementById('modal_monnaie');
 const modalTaux   = document.getElementById('modal_taux');
  const continueBtn= document.getElementById('modalContinueBtn');

  // Helper: validity
  function isFilled() {
    const shipOk = modalShip.value.trim() !== '';
    const cbmVal = modalCbm.value.trim();
    const tauxVal = modalTaux.value.trim();
    const cbmOk  = cbmVal !== '' && !isNaN(cbmVal) && Number(cbmVal) > 0;
 const tauxOk  = tauxVal !== '' && !isNaN(tauxVal) && Number(tauxVal) > 0;
    modalShip.classList.toggle('is-invalid', !shipOk && modalShip.touched);
    modalCbm.classList.toggle('is-invalid', !cbmOk && modalCbm.touched);
 modalTaux.classList.toggle('is-invalid', !tauxOk && modalTaux.touched);
    return shipOk && cbmOk;
  }

  function syncToReal() {
    realShippment.value = modalShip.value;
    realTotalCbm.value  = modalCbm.value;
     realMonnaie.value = modalCurrency.value;
     document.getElementById('monnaie_info').textContent = modalCurrency.value;
 realTaux.value = modalTaux.value;
  }

  function updateContinueState() {
    continueBtn.disabled = !isFilled();
  }

  // Bootstrap modal instance
  let bsModal;
  document.addEventListener('DOMContentLoaded', function() {
    bsModal = new bootstrap.Modal(modalEl, { backdrop: 'static', keyboard: false });

    // Pre-fill modal from existing values (e.g., old() after validation error)
    modalShip.value = realShippment.value || '';
    modalCbm.value  = realTotalCbm.value  || '';
    modalCurrency.value  = realTotalCbm.value  || '';
    modalTaux.value  = realTotalCbm.value  || '';

    // Show modal if any is missing; otherwise keep it closed
    if (realShippment.value.trim() === '' || realTotalCbm.value.trim() === '' || realTaux.value.trim() === '') {
      bsModal.show();
      setTimeout(() => modalShip.focus(), 200);
    }

    // Two-way mirror: modal -> real inputs
    ['input','change'].forEach(evt => {
      modalShip.addEventListener(evt, () => { modalShip.touched = true; syncToReal(); updateContinueState(); });
      modalCbm.addEventListener(evt,  () => { modalCbm.touched  = true; syncToReal(); updateContinueState(); });
       modalCurrency.addEventListener(evt,  () => { modalCurrency.touched  = true; syncToReal(); updateContinueState(); });
       modalTaux.addEventListener(evt,  () => { modalTaux.touched  = true; syncToReal(); updateContinueState(); });
    });

    // If user clears real inputs later, re-open the modal
    ['input','change'].forEach(evt => {
      realShippment.addEventListener(evt, () => {
        if (realShippment.value.trim() === '' || realTotalCbm.value.trim() === '' || realTaux.value.trim() === '') {
          modalShip.value = realShippment.value;
          modalCbm.value  = realTotalCbm.value;
         modalCurrency.value = realMonnaie.value;
         modalTaux.value = realTaux.value;
          updateContinueState();
          bsModal.show();
          setTimeout(() => modalShip.focus(), 200);
        }
      });
      realTotalCbm.addEventListener(evt, () => {
        if (realShippment.value.trim() === '' || realTotalCbm.value.trim() === '' || realTaux.value.trim() === '') {
          modalShip.value = realShippment.value;
          modalCbm.value  = realTotalCbm.value;
         modalCurrency.value = realMonnaie.value;
         modalTaux.value = realTaux.value;
          updateContinueState();
          bsModal.show();
          setTimeout(() => modalShip.focus(), 200);
        }
      });
    realTaux.addEventListener(evt, () => {
         if (realShippment.value.trim() === '' || realTotalCbm.value.trim() === '' || realTaux.value.trim() === '') {
           modalShip.value = realShippment.value;
           modalCbm.value  = realTotalCbm.value;
          modalCurrency.value = realMonnaie.value;
          modalTaux.value = realTaux.value;
           updateContinueState();
           bsModal.show();
           setTimeout(() => modalShip.focus(), 200);
         }
       });
    });

    // Continue button: close gate only when valid
    continueBtn.addEventListener('click', function() {
      if (isFilled()) {
        syncToReal();
        bsModal.hide();
        // put focus back to the first gated field on the page for continuity
        realShippment.focus();
      } else {
        // mark touched to show invalid feedback
        modalShip.touched = true;
        modalCbm.touched  = true;
         modalCurrency.touched = true;
         modalTaux.touched = true;
                                 
        updateContinueState();
      }
    });

    // Initial state
    updateContinueState();
  });

  // Safety: prevent programmatic hide if invalid (e.g., future custom code)
  modalEl.addEventListener('hide.bs.modal', function (e) {
    if (!isFilled()) e.preventDefault();
  });
})();
</script>
<script>
    document.addEventListener('DOMContentLoaded', function () {
        
        // Validation function for numeric fields
        function validateNumericInput(input) {
            const value = parseFloat(input.value);
            if (isNaN(value) || value <= 0) {
                input.classList.add('is-invalid');
                input.classList.remove('is-valid');
                return false;
            }else {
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
            }else {
                input.classList.remove('is-invalid');
                return true;
            }
        }
        function showModal(message) {
            document.getElementById('modalMessage').textContent = message;
            const alertModal = new bootstrap.Modal(document.getElementById('alertModalImage'));
            alertModal.show();
        }

        // Event listener for real-time validation of table fields
        document.querySelector('#orderTable tbody').addEventListener('input', function (event) {
            const input = event.target;

            // Validate numeric fields (cartons, qty_per_ctn, price, etc.)
            if (input.classList.contains('cartons') || input.classList.contains('cbm') || input.classList.contains('qty_per_ctn') || input.classList.contains('unit_price_monnaie') || input.classList.contains('unit_price_sale') || input.classList.contains('ctn_price_sale')) {
                validateNumericInput(input);
                updateSubtotal(input.closest('tr'));  // Recalculate subtotal after input validation
                updatePRUnit(input.closest('tr'));
                updatePrice(input.closest('tr'));
                //updateTotalWeight(input.closest('tr'));
            }

            // Trigger update of totals
            updateTotal();
        });
      let typingTimer;
      const orderTable = document.querySelector('#orderTable tbody');

      document.querySelector('#orderTable tbody').addEventListener('input', function (event) {
          if (event.target.classList.contains('productName')) {
                  const input = event.target;
                  clearTimeout(typingTimer);
                  if (input.value.length >= 3) {
                      typingTimer = setTimeout(() => {
                          fetchProductSuggestions(input.value, input);
                      }, 300);
                  } else {
                      closeSuggestions(input);
                  }
              }
          });

          function fetchProductSuggestions(query, input) {
              fetch(`/fetch-product-details-suggestion?productName=${encodeURIComponent(query)}&suggestions=true`, {
                  method: 'GET',
                  headers: {
                      'Accept': 'application/json',
                      'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
                      }
                  })
                  .then(response => response.json())
                  .then(data => {
                      if (data.success && data.suggestions) {
                          showSuggestions(input, data.suggestions);
                      } else {
                          closeSuggestions(input);
                      }
                  })
                  .catch(error => console.error('Error fetching product suggestions:', error));
              }
        function showSuggestions(input, suggestions) {
          closeSuggestions(input);

          const list = document.createElement('ul');
          list.className = 'suggestions-list';
          list.style.position = 'absolute';
          list.style.background = '#fff';
          list.style.border = '1px solid #ccc';
          list.style.zIndex = 1000;
          list.style.width = `${input.offsetWidth}px`;
          list.style.maxHeight = '200px';
          list.style.overflowY = 'auto';
            list.style.listStyle = 'none';
            list.style.padding = '0';
            list.style.margin = '0';
            list.style.boxShadow = '0 2px 15px rgba(0,0,0,0.2)';
          suggestions.forEach(product => {
              const li = document.createElement('li');
              li.textContent = product.libelle;
              li.style.padding = '8px 12px';
              li.style.cursor = 'pointer';
              li.style.borderBottom = '1px solid #eee';
                      
              li.addEventListener('mouseover', () => {
                  li.style.backgroundColor = '#f5f5f5';
              });
              
              li.addEventListener('mouseout', () => {
                  li.style.backgroundColor = '';
              });
              li.addEventListener('click', () => {
                  input.value = product.libelle;
                  closeSuggestions(input);
                  fetchProductDetails(product.libelle, input.closest('tr')); // now fetch full details
              });
              list.appendChild(li);
          });

          input.parentNode.style.position = 'relative';
          input.parentNode.appendChild(list);
      }
      function closeSuggestions(input) {
          const existing = input.parentNode.querySelector('.suggestions-list');
          if (existing) existing.remove();
      }
      function fetchProductDetails(productName, row) {
          fetch(`/fetch-product-details?productName=${encodeURIComponent(productName)}`, {
              method: 'GET',
              headers: {
                  'Accept': 'application/json',
                  'X-CSRF-TOKEN': document.querySelector('meta[name="csrf-token"]').getAttribute('content')
              }
          })
          .then(response => response.json())
          .then(data => {
              if (data.success && data.product) {
                  const product = data.product;
                    row.querySelector('input[name*="[productName]"]').value = product.libelle || 'null';
                    row.querySelector('input[name*="[cbm]"]').value = product.cbm || 0.00;

                    const imageInput = row.querySelector('input[name*="[image]"]');
                    const imagePreview = row.querySelector('.image-preview');
                    const categorySelect = row.querySelector('select[name*="[category_id]"]');
                    if (categorySelect && product.category_id) {
                        categorySelect.value = product.category_id;
                    }
                    if (product.image) {
                        // Assuming the product image URL is provided in the API response
                        const imageUrl = `/products/${product.image}`;  // Replace this with the actual image URL in your API response

                        // Set the image source to the product image URL
                        imagePreview.src = imageUrl;
                        imagePreview.style.display = 'block';  // Make the image visible
                    } else {
                        // Hide the image preview if no image is available
                        imagePreview.style.display = 'none';
                    }

                    // Optionally, set the input file to the default value (if required)
                    imageInput.value = ''; // Clear the input file value if needed
                  }
              })
              .catch(error => console.error('Error fetching product details:', error));
          }

        updateTotal();
        let rowIndex = document.querySelectorAll('#orderTable tbody tr').length;

        let formData = {}; // Object to store form data

        // Function to store form data before reloading/resetting
        function storeFormData() {
            formData = {};
            document.querySelectorAll('#orderTable tbody tr').forEach((row, index) => {
                formData[index] = {
                    productName: row.querySelector('.productName')?.value || '',
                    cartons: row.querySelector('.cartons')?.value || '',
                    cbm: row.querySelector('.cbm')?.value || '',
                    qty_per_ctn: row.querySelector('.qty_per_ctn')?.value || '',
                    unit_price_monnaie: row.querySelector('.unit_price_monnaie')?.value || '',
                    unit_price_purchase: row.querySelector('.unit_price_purchase')?.value || '',
                    unit_price_sale: row.querySelector('.unit_price_sale')?.value || '',
                    ctn_price_sale: row.querySelector('.ctn_price_sale')?.value || '',
                    subtotal: row.querySelector('.subtotal')?.value || '',
                };
            });
        }

        // Function to restore form data
        function restoreFormData() {
            document.querySelectorAll('#orderTable tbody tr').forEach((row, index) => {
                if (formData[index]) {
                    row.querySelector('.productName').value = formData[index].productName;
                    row.querySelector('.cartons').value = formData[index].cartons;
                    row.querySelector('.cbm').value = formData[index].cbm;
                    row.querySelector('.qty_per_ctn').value = formData[index].qty_per_ctn;
                    row.querySelector('.unit_price_monnaie').value = formData[index].unit_price_monnaie;
                    row.querySelector('.unit_price_purchase').value = formData[index].unit_price_purchase;
                    row.querySelector('.unit_price_sale').value = formData[index].unit_price_sale;
                    row.querySelector('.ctn_price_sale').value = formData[index].ctn_price_sale;
                    row.querySelector('.subtotal').value = formData[index].subtotal;
                }
            });
        }
        const orderTableBody = document.querySelector('#orderTable tbody');
        const addButton = document.getElementById('addRowButton');

        function updateAddButtonVisibility() {
            const rowCount = orderTableBody.getElementsByTagName('tr').length;
            if (rowCount >= 20) {
                addButton.style.display = 'none';
            } else {
                addButton.style.display = 'block';
            }
        }
        // Optional: Preview image before submission (display thumbnail)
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
        const categories = @json($categories);
        document.getElementById('addRowButton').addEventListener('click', function () {
            storeFormData(); // Save data before adding a new row
            rowIndex++;
            const tableBody = document.querySelector('#orderTable tbody');
            
            //console.log(categories);

            const newRow = document.createElement('tr');
            newRow.innerHTML = `
                <td><input type="text" name="products[${rowIndex}][productName]" class="form-control productName"></td>
                ${generateCategorySelect(rowIndex)}
                <td><input type="text" name="products[${rowIndex}][cartons]" class="form-control cartons"></td>
                <td><input type="text" name="products[${rowIndex}][qty_per_ctn]" class="form-control qty_per_ctn"></td>
                <td><input type="text" name="products[${rowIndex}][cbm]" class="form-control cbm" required></td>
                 <td><input type="text" name="products[${rowIndex}][unit_price_monnaie]" class="form-control unit_price_monnaie" required></td>
                <td><input type="text" name="products[${rowIndex}][unit_price_purchase]" class="form-control unit_price_purchase" readonly></td>
                <td><input type="text" name="products[${rowIndex}][unit_price_sale]" class="form-control unit_price_sale" required></td>
                <td><input type="text" name="products[${rowIndex}][ctn_price_sale]" class="form-control ctn_price_sale" required></td>
                <td>
                    <input type="file" name="products[${rowIndex}][image]" class="form-control image-input" accept="image/*">
                    <img class="image-preview" style="max-width: 80px; max-height: 80px; display: none; margin-top: 5px;">
                </td>
                <td><input type="text" name="products[${rowIndex}][subtotal]" class="form-control subtotal" readonly></td>
                <td><a href="javascript:void(0);" class="btn btn-danger removeRowButton"><i class="fas fa-trash-alt"></i></a></td>
            `;
            tableBody.appendChild(newRow);

            updateTotal();

            updateAddButtonVisibility();
            restoreFormData(); // Restore previous data after adding row
        });
        function generateCategorySelect(rowIndex) {
          let select = `<select name="products[${rowIndex}][category_id]" class="form-control">
                          <option value="">Select Category</option>`;
          
          categories.forEach(cat => {
              select += `<option value="${cat.id}">${cat.slug}</option>`;
          });

          select += `</select>`;

          return `<td>${select}</td>`;
      }
        updateAddButtonVisibility();

        // Event Delegation for row removal & subtotal calculation
        document.querySelector('#orderTable tbody').addEventListener('click', function (event) {
            if (event.target.closest('.removeRowButton')) {
                event.target.closest('tr').remove();
                updateTotal();
                updateAddButtonVisibility();
            }
        });

        document.querySelector('#orderTable tbody').addEventListener('input', function (event) {
            if (
                event.target.classList.contains('cartons') ||
                event.target.classList.contains('cbm') ||
                event.target.classList.contains('qty_per_ctn') ||
                event.target.classList.contains('unit_price_monnaie') ||
                event.target.classList.contains('unit_price_sale') ||
                event.target.classList.contains('ctn_price_sale')
            ) {
                updateSubtotal(event.target.closest('tr'));
                updatePRUnit(event.target.closest('tr'));
                updatePrice(event.target.closest('tr'));
            }
        });

        // Function to calculate subtotal for a row
        function updateSubtotal(row) {
            const cartons = parseFloat(row.querySelector('.cartons').value) || 0;
            const qtyPerCtn = parseFloat(row.querySelector('.qty_per_ctn').value) || 1;
            const price = parseFloat(row.querySelector('.unit_price_purchase').value) || 0;

            const subtotal = cartons * price * qtyPerCtn;
            row.querySelector('.subtotal').value = subtotal.toFixed(2);

            updateTotal();
        }
                              
      // Function to calculate PR Unit for a row
      function updatePrice(row) {
          const taux = parseFloat(document.getElementById('taux').value) || 1;
          const price = parseFloat(row.querySelector('.unit_price_monnaie').value) || 0;

          const prix = price * taux;
          row.querySelector('.unit_price_purchase').value = prix.toFixed(2);
          
          updateTotal();
      }
      function updatePRUnit(row) {
          const frais = parseFloat(document.getElementById('shippment').value) || 0;
          const cbm = parseFloat(row.querySelector('.cbm').value) || 0;
          const totalCbm = parseFloat(document.getElementById('total_cbm').value) || 1;
          const cartons = parseFloat(row.querySelector('.cartons').value) || 0;
          const qtyPerCtn = parseFloat(row.querySelector('.qty_per_ctn').value) || 1;
          const price = parseFloat(row.querySelector('.unit_price_purchase').value) || 0;

          const prixRevientUnit = price + ((frais / totalCbm) * ( cbm / qtyPerCtn));
          const prixRevientCtn = prixRevientUnit * qtyPerCtn;
          row.querySelector('.unit_price_sale').value = prixRevientUnit.toFixed(2);
          row.querySelector('.ctn_price_sale').value = prixRevientCtn.toFixed(2);

          updateTotal();
      }

        // Function to update total values in the footer
        function updateTotal() {
            let totalCartons = 0;
            let totalPcs = 0;
            let totalSubtotal = 0;

            document.querySelectorAll('#orderTable tbody tr').forEach(row => {
                const cartons = parseFloat(row.querySelector('.cartons').value) || 0;
                const qtyPerCtn = parseFloat(row.querySelector('.qty_per_ctn').value) || 0;
                const subtotal = parseFloat(row.querySelector('.subtotal').value) || 0;

                totalCartons += cartons;
                totalPcs += cartons * qtyPerCtn;
                totalSubtotal += subtotal;
            });

            document.getElementById('totalCarton').textContent = totalCartons;
            document.getElementById('totalPcs').textContent = totalPcs;
            document.getElementById('totalSubtotal').textContent = totalSubtotal.toFixed(2);
            document.getElementById('total_subtotal').value = totalSubtotal.toFixed(2);
        }

        // Form validation before submit
        /* document.getElementById('commandForm').addEventListener('submit', function (e) {
            let customerSelect = document.getElementById('customer_id');
            let commissionInput = document.getElementById('commission_rate');
            let shippementInput = document.getElementById('shippement');
            let dateProforma = document.getElementById('date_proforma');
            let total_cbm = document.getElementById('total_cbm');

            if (customerSelect.value === "#" || commissionInput.value.trim() === "" || shippementInput.value.trim() === "" || dateProforma.value.trim() === "" || total_cbm.value === "") {
                e.preventDefault();
                const alertModal = new bootstrap.Modal(document.getElementById('alertModal'));
                alertModal.show();
            }

            storeFormData(); // Save form data before submission

        }); */
      let formSuccess = false;
      let redirectUrl = "{{ route('ligneCommandes.index') }}";
        $(document).ready(function () {
            $('#commandForm').on('submit', function (e) {
                e.preventDefault(); // Prevent page reload
                /* let customerSelect = document.getElementById('customer_id');
                let commissionInput = document.getElementById('commission_rate');
                let shippementInput = document.getElementById('shippement');
                let dateProforma = document.getElementById('date_proforma');
                let total_cbm = document.getElementById('total_cbm');

                if (customerSelect.value === "#" || commissionInput.value.trim() === "" || shippementInput.value.trim() === "" || dateProforma.value.trim() === "" || total_cbm.value === "") {
                    e.preventDefault();
                    const alertModal = new bootstrap.Modal(document.getElementById('alertModal'));
                    alertModal.show();
                } */

                let formData = new FormData(this);

                $.ajax({
                    url: "{{ route('commandes.store') }}",
                    method: "POST",
                    data: formData,
                    processData: false,
                    contentType: false,
                    beforeSend: function () {
                        // Optional: show a loader or disable the button
                       $('#preloaderOverlay').show();
                       $('#submitFormbutton').prop('disabled', true);
                    },
                    success: function (response) {
                       $('#preloaderOverlay').hide();
                       $('#submitFormbutton').prop('disabled', false);
                        // Show success message in a Bootstrap modal
                        $('#modalMessage').html('Proforma créée avec succès.');
                        $('#alertModalImage').modal('show');

                        // Reset the form
                        $('#commandForm')[0].reset();

                        // Remove all rows from the table (adjust selector as needed)
                        $('#orderTable tbody').empty(); // Replace with your actual table ID
                    },
                    error: function (xhr) {
                       $('#preloaderOverlay').hide();
                        $('#submitFormbutton').prop('disabled', false);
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
          document.getElementById('closeModalBtn').addEventListener('click', function() {
              if (formSuccess) {
                  window.location.href = redirectUrl;
              }
          });
        });

        /* // Reset form & preserve table structure
        document.querySelector('.btn-cancel').addEventListener('click', function () {
            document.getElementById('commandForm').reset();

            // Preserve table rows but clear inputs
            document.querySelectorAll('#orderTable tbody tr').forEach(row => {
                row.querySelectorAll('input').forEach(input => input.value = '');
            });

            updateTotal();
        }); */
    });
</script>
