<?php

namespace App\Http\Controllers;

use App\Mail\PasswordMail;
use App\Mail\UserMail;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Auth;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;
use Illuminate\Support\Facades\Validator;
use tidy;

class Authentification extends Controller
{
    public function login()
    {
        return view('users.login');
    }

    public function edit($id)
    {
        $user = User::find($id);
        return view('users.edit', compact('user'));
    }

    public function forgotPass()
    {
        return view('users.forgot_password');
    }

    public function register()
    {
        return view('users.register');
    }

    protected function create(Request $request)
    {
        $request->validate([
            'email' => 'required|email',
            'username' => 'required|string',
            'password' => 'required|string|min:8|max:16',
            'password_confirmation' => 'required|string|min:8|max:16',
            'phone' => 'required|string|max:20',
            'name' => 'required|string|max:255'
        ]);
        if (request()->hasfile('profilePic')) {
            $avatarName = time() . '.' . request()->profilePic->getClientOriginalExtension();
            request()->profilePic->move(public_path('avatars'), $avatarName);
        }
        $token = hash('sha256', time());
        try {
            User::create([
                'name' => $request->name,
                'username' => $request->username,
                'phone' => $request->phone,
                'role_id' => 3,
                'tenant_id' => Auth::user()->tenant_id,
                'email' => $request->email,
                'profilePic' => '1725478994.png',
                'status' => 'Active',
                'token' => $token,
                'description' => $request->description,
                'password' => Hash::make($request->password),
                'motdepasse' => $request->password,
            ]);

            $verification_link = url('registration/verification/' . $token . '/' . $request->email);
            $subject = 'Confirmation request';
            $message = 'Veuillez cliquer sur ce lien de confirmation pour valider votre compte <br> <a href=' . $verification_link . '>' . $verification_link . '</a>';

            Mail::to($request->email)->send(new UserMail($subject, $message));
            return back()->with('success', 'Utilisateur crée avec succès.');
        } catch (\Exception $e) {
            return back()->with('fall', 'une erreur lors de lajout, voici le message : ' . $e->getMessage());
        }
    }

    public function update(Request $request, $id)
    {
        $user = User::find($id);
        //dd($user->tenant_id);
        $user->name = $request->name;
        $user->username = $request->username;
        $user->phone = $request->phone;
        $user->status = 'Active';
        //$user->tenant_id = $user->tenant_id;
        if ($request->password != NULL) {
            $user->password = Hash::make($request->password);
            $user->motdepasse = $request->password;
        }
        try {
            $user->update();
            Mail::to($request->email)->send(new UserMail('Modification mot de Passe', 'Chere Utilisateur, votre mot de passe a ete modifie avec succes. Ceci est votre nouveau mot de passe : ' . $request->password));
            return back()->with('success', 'Utilisateur modifié avec succès.');
        } catch (\Exception $e) {
            return back()->with('fall', 'une erreur lors de la modification, voici le message : ' . $e->getMessage());
        }
    }

    public function registration_verify($token, $email)
    {
	//dd('I am here');
        $userExist = User::where('email', $email)->where('token', $token)->first();
	//dd($userExist);
        if (!$userExist) {
            return redirect()->route('login')->with('fall', 'Utilisateur déjà activé ou n\'existe pas.');
        } else {
            $userExist->status = 'Active';
            $userExist->token = '';
            $userExist->update();
            return redirect()->route('login')->with('success', 'Utilisateur activé avec succès.');
        }
    }

    public function passwordRecovery(Request $request)
    {
        //dd($request->email);
        $existUser = User::where('email', $request->email)->first();
        if ($existUser == NULL) {
            return back()->with('fall', 'User exists not');
        }
        $subject = 'Recuperation de Mot de Passe'; //Auth::user()->getAuthPassword()
        $message = 'Here is your password : ' . $existUser->password;

        Mail::to($request->email)->send(new PasswordMail($subject, $message));
        return redirect()->route('login')->with('success', 'Verifier votre email pour voir votre mot de passe.');
    }

    public function login_submit(Request $request)
    {
        //dd($request->all());
        $request->validate([
            'email' => 'required|email',
            'password' => 'required|string|min:8|max:16'
        ], [
            'email.required' => 'Vous devez remplir le champ email',
            'email.email' => 'Le champ email doit contenir un @ et .',
            'password.required' => 'Vous devez remplir le champ mot de passe',
            'password.string' => 'Le champ mot de passe ne prend que des chaines de caracteres',
            'password.min' => 'Le mot de passe doit contenir au moins 8 caracteres',
            'password.max' => 'Le mot de passe ne doit pas depasser 16 caracteres'
        ]);
        $credentials = [
            'email' => $request->email,
            'password' => $request->password,
            'status' => "Active"
        ];

        //dd(Auth::attempt($credentials));

        if (Auth::attempt($credentials)) {
            $user = User::where('email', $request->email)->first();
            return redirect()->route('home');
        } else {
            return back()->with('fall', 'Utilisateur n\'existe pas');
        }
    }

    public function sendEmail(Request $request)
    {
        $validated = $request->validate([
            'email' => 'required|email',
            'name' => 'required|string',
            'subject' => 'required|string',
            'message' => 'required|string'
        ]);
        /* ,[
            'email.required' => 'Vous devez remplir le champ email',
            'email.email' => 'Le champ email doit contenir un @ et .',
            'name.required' => 'Vous devez remplir le champ name',
            'name.string' => 'Le champ name ne prend que des chaines de caracteres',
            'subject.required' => 'Vous devez remplir le champ subject',
            'subject.string' => 'Le champ subject ne prend que des chaines de caracteres',
            'message.required' => 'Vous devez remplir le champ message',
            'message.string' => 'Le champ message ne prend que des chaines de caracteres',
        ] */

        try {
            Mail::to('contact@dksamadou.com')->send(new UserMail(
                $request->subject,
                'Email envoyeur: ' . $request->email . '\nNom envoyeur: ' . $request->name . '\nMessage: ' . $request->message
            ));
            /* Mail::send([], [], function ($message) use ($request) {
                $message->to('contact@dksamadou.com') // Replace with your recipient
                        ->subject($request->subject)
                        ->setBody($request->message, 'text/html'); // You can send HTML content

                $message->from($request->email, $request->name);
            }); */
            return redirect()->back()->with('success', 'Votre mail a ete envoye avec succes.');
        } catch (\Throwable $th) {
            return redirect()->back()->with('error', 'Erreur lors de envoi de email' . $th->getMessage());
        }
    }
}
