@extends('layouts.visitor.app')

@section('content')

<!-- HERO -->
<section class="bg-primary text-white py-5 text-center position-relative overflow-hidden">
    <div class="container">
        <h1 class="display-4 fw-bold mb-3">JINEIYATECH-POS</h1>
        <p class="lead mb-4">Simplify your inventory and sales with a smart, responsive multi-tenant POS system</p>
        <a href="#abonement" class="btn btn-light btn-lg">Get Started</a>
    </div>
</section>

<!-- FEATURES -->
<section id="features" class="py-5 bg-light">
    <div class="container">
        <div class="row text-center g-4">
            <div class="col-md-4">
                <div class="card h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="bi bi-people-fill fs-1 text-primary mb-3"></i>
                        <h5 class="card-title fw-bold">Multi-tenant System</h5>
                        <p class="card-text">Each company gets a separate, secure environment to operate in.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="bi bi-shield-lock-fill fs-1 text-primary mb-3"></i>
                        <h5 class="card-title fw-bold">Roles & Permissions</h5>
                        <p class="card-text">Admin and Manager roles with fine-grained permission control.</p>
                    </div>
                </div>
            </div>
            <div class="col-md-4">
                <div class="card h-100 shadow-sm border-0">
                    <div class="card-body">
                        <i class="bi bi-box-seam fs-1 text-primary mb-3"></i>
                        <h5 class="card-title fw-bold">Purchases & Deliveries</h5>
                        <p class="card-text">Manage proformas, purchases, and deliveries in one streamlined flow.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<!-- ABONEMENT FORM -->
<section id="abonement" class="py-5">
    <div class="container">
        <h2 class="text-center text-primary mb-4">Subscribe to JINEIYATECH-POS</h2>
        <form action="{{ route('abonement.submit') }}" method="POST" enctype="multipart/form-data" class="bg-light p-4 rounded shadow-sm">
            @csrf
            <div class="row g-3">
                <div class="col-md-6">
                    <input name="name" placeholder="Full Name" class="form-control @error('name') is-invalid @enderror" value="{{ old('name') }}">
                    @error('name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
                <div class="col-md-6">
                    <input name="slug" placeholder="Username" class="form-control @error('slug') is-invalid @enderror" value="{{ old('slug') }}">
                    @error('slug')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
                <div class="col-md-6">
                    <input name="phone" type="text" placeholder="Phone" class="form-control @error('phone') is-invalid @enderror" value="{{ old('phone') }}">
                    @error('phone')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
                <div class="col-md-6">
                    <input name="email" type="email" placeholder="Email" class="form-control @error('email') is-invalid @enderror" value="{{ old('email') }}">
                    @error('email')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
                <div class="col-md-6">
                    <input name="company_name" placeholder="Company Name" class="form-control @error('company_name') is-invalid @enderror" value="{{ old('company_name') }}">
                    @error('company_name')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
                <div class="col-md-6">
                    <input type="file" name="logo" id="logo" accept="image/*" class="form-control @error('logo') is-invalid @enderror" onchange="previewLogo(event)">
                    <img id="logo-preview" class="img-fluid mt-2 rounded shadow-sm d-none" alt="Logo Preview">
                    @error('logo')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
                <div class="col-12">
                    <textarea name="address" placeholder="Address" rows="3" class="form-control @error('address') is-invalid @enderror">{{ old('address') }}</textarea>
                    @error('address')<div class="invalid-feedback">{{ $message }}</div>@enderror
                </div>
            </div>

            <h5 class="mt-4">Select Subscription Duration</h5>
            <div class="d-flex flex-wrap gap-2 mb-3">
                @php
                    $durations = [1 => 150, 3 => 420, 6 => 800, 12 => 1500];
                @endphp
                @foreach ($durations as $duration => $price)
                    <div class="form-check form-check-inline">
                        <input class="form-check-input" type="radio" name="duration" id="duration-{{ $duration }}" value="{{ $duration }}" data-price="{{ $price }}" {{ old('duration') == $duration ? 'checked' : '' }}>
                        <label class="form-check-label" for="duration-{{ $duration }}">
                            {{ $duration }} {{ Str::plural('Month', $duration) }} - ¥ {{ $price }}
                        </label>
                    </div>
                @endforeach
                <input type="hidden" name="price" id="selected-price">
                @error('duration')<div class="text-danger small">{{ $message }}</div>@enderror
            </div>

            <button type="submit" class="btn btn-primary w-100">Submit Abonement</button>
        </form>
    </div>
</section>

<!-- CONTACT FORM -->
<section id="contact" class="py-5 bg-light">
    <div class="container">
        <div class="row g-4">
            <h2 class="text-primary text-center mb-3">Contact Us</h2>
            <div class="col-md-8">
                <form action="{{ route('contact.submit') }}" method="POST" class="bg-white p-4 rounded shadow-sm">
                    @csrf
                    <div class="mb-3"><input name="name" placeholder="Your Name" class="form-control" required></div>
                    <div class="mb-3"><input name="phone" placeholder="Your Phone" class="form-control" required></div>
                    <div class="mb-3"><input name="email" placeholder="Your Email" class="form-control" required></div>
                    <div class="mb-3"><input name="subject" placeholder="Your Subject" class="form-control" required></div>
                    <div class="mb-3"><textarea name="message" rows="5" placeholder="Your Message" class="form-control" required></textarea></div>
                    <button type="submit" class="btn btn-primary w-100">Send Message</button>
                </form>
            </div>

            <div class="col-md-4">
                <div class="bg-white p-4 rounded shadow-sm">
                    <h5 class="text-primary mb-3">Our Information</h5>
                    <p><strong>Phone:</strong> +86 19511319802</p>
                    <p><strong>Email:</strong> info@jineiyatech.com</p>
                    <p><strong>Address:</strong> Yiwu, China</p>
                    <div class="d-flex gap-2 mt-2">
                        <a href="#" class="text-primary fs-4"><i class="fab fa-facebook-f"></i></a>
                        <a href="#" class="text-primary fs-4"><i class="fab fa-twitter"></i></a>
                        <a href="#" class="text-primary fs-4"><i class="fab fa-linkedin-in"></i></a>
                        <a href="#" class="text-primary fs-4"><i class="fab fa-instagram"></i></a>
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

@endsection

@push('scripts')
<script>
    function previewLogo(event) {
        const input = event.target;
        const preview = document.getElementById('logo-preview');

        if (input.files && input.files[0]) {
            const reader = new FileReader();
            reader.onload = function(e) {
                preview.src = e.target.result;
                preview.classList.remove('d-none');
            }
            reader.readAsDataURL(input.files[0]);
        } else {
            preview.src = '';
            preview.classList.add('d-none');
        }
    }

    document.querySelectorAll('input[name="duration"]').forEach(radio => {
        radio.addEventListener('change', function () {
            document.getElementById('selected-price').value = this.dataset.price;
        });
        if (radio.checked) {
            document.getElementById('selected-price').value = radio.dataset.price;
        }
    });
</script>
@endpush
