@extends('layouts.visitor.visitor')
@section('content')
<main class="main">

    <!-- Page Title -->
    <div class="page-title dark-background">
      <div class="container position-relative">
        <h1>Contact</h1>
        <nav class="breadcrumbs">
          <ol>
            <li><a href="{{ route('home') }}">Home</a></li>
            <li class="current">CONTACT</li>
          </ol>
        </nav>
      </div>
    </div><!-- End Page Title -->

    <!-- Contact Section -->
    <section id="contact" class="contact section">

      <div class="container" data-aos="fade-up" data-aos-delay="100">

        <div class="row gy-4">

          <div class="col-lg-6">
            <div class="info-item d-flex flex-column justify-content-center align-items-center" data-aos="fade-up" data-aos-delay="200">
              <i class="bi bi-geo-alt"></i>
              <h3>Address</h3>
              <p>Guinee Conakry, Madina Marché, Gare Voiture Kankan</p>
            </div>
          </div><!-- End Info Item -->

          <div class="col-lg-3 col-md-6">
            <div class="info-item d-flex flex-column justify-content-center align-items-center" data-aos="fade-up" data-aos-delay="300">
              <i class="bi bi-telephone"></i>
              <h3>Appelez Nous</h3>
              <p>+224 626311915</p>
            </div>
          </div><!-- End Info Item -->

          <div class="col-lg-3 col-md-6">
            <div class="info-item d-flex flex-column justify-content-center align-items-center" data-aos="fade-up" data-aos-delay="400">
              <i class="bi bi-envelope"></i>
              <h3>Email</h3>
              <p>contact@dksamadou.com</p>
            </div>
          </div><!-- End Info Item -->

        </div>

        <div class="row gy-4 mt-1">
            @include('layouts.flash')
            <form action="{{ route('sendEmail') }}" method="post" class="php-email-form" data-aos="fade-up" data-aos-delay="400">
              @csrf
              <div class="row gy-4">

                <div class="col-md-6">
                  <input type="text" name="name" value="{{ old('name') }}" class="form-control" placeholder="Votre Nom">
                  @error('name')
                  <span class="text-danger">{{ $message }}</span>
                  @enderror
                </div>

                <div class="col-md-6 ">
                  <input type="email" class="form-control" value="{{ old('email') }}" name="email" placeholder="Votre Email">
                  @error('email')
                  <span class="text-danger">{{ $message }}</span>
                  @enderror
                </div>

                <div class="col-md-12">
                  <input type="text" class="form-control" value="{{ old('subject') }}" name="subject" placeholder="Sujet">
                  @error('subject')
                  <span class="text-danger">{{ $message }}</span>
                  @enderror
                </div>

                <div class="col-md-12">
                  <textarea class="form-control" name="message" value="{{ old('message') }}" rows="6" placeholder="Message"></textarea>
                  @error('message')
                  <span class="text-danger">{{ $message }}</span>
                  @enderror
                </div>

                <div class="col-md-12 text-center">
                  <button type="submit">Envoi Message</button>
                </div>

              </div>
            </form>
        </div>

      </div>

    </section><!-- /Contact Section -->

  </main>
@endsection
