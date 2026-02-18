<!DOCTYPE html>
<html lang="en">
    @include('layouts.head')
    <body class="account-page">

    <div class="main-wrapper">
        <div class="account-content">
            <div class="login-wrapper">
                <div class="login-content">
                    <div class="login-userset">
                        <div class="login-logo">
                            <img src="{{ asset('assets/img/IbraEngineer Logo 2 COPY.png') }}" alt="img">
                        </div>
                        <div class="login-userheading">
                            <h3>Se Connecter</h3>
                            <h4>Veuillez vous connecter à votre compte</h4>
                        </div>
                        @include('layouts.flash')
                        <form action="{{ route('login_submit') }}" method="post">
                            @csrf
                            <div class="form-login">
                                <label>Email</label>
                                <div class="form-addons">
                                    <input type="text" name="email" placeholder="Enter your email address">
                                    <img src="{{ asset('assets/img/icons/mail.svg') }}" alt="img">
                                    @if ($errors->has('email'))
                                        <span class="text-danger">{{ $errors->first('email') }}</span>
                                    @endif
                                </div>
                            </div>
                            <div class="form-login">
                                <label>Mot de Passe</label>
                                <div class="pass-group">
                                    <input type="password" name="password" class="pass-input" placeholder="Enter your password">
                                    <span class="fas toggle-password fa-eye-slash"></span>
                                    @if ($errors->has('password'))
                                        <span class="text-danger">{{ $errors->first('password') }}</span>
                                    @endif
                                </div>
                            </div>
                            <div class="form-login">
                                <div class="alreadyuser">
                                    <h4>
                                        <svg width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="#7367F0" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                                            <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                                            <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                                        </svg>
                                        <a href="{{ route('forgotPass') }}" class="hover-a"> Mot de Passe Oublié?</a>
                                    </h4>
                                    <h4><img src="{{ asset('assets/img/icons/return1.svg') }}" class="hover-a" alt=""><a href="{{ url('/') }}"> Retour vers la page d'acceuil</a></h4>
                                </div>
                            </div>
                            <div class="form-login">
                                <button class="btn btn-login" type="submit">Se Connecter</button>
                            </div>
                        </form>
                    </div>
                </div>
                <div class="login-img">
                    <img src="{{ asset('assets/img/login.jpg') }}" alt="img">
                </div>
            </div>
        </div>
    </div>

    @include('layouts.scripts')
</body>
</html>
