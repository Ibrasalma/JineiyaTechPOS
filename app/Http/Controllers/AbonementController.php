<?php

namespace App\Http\Controllers;

use App\Mail\PasswordUpdateMail;
use App\Models\User;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\File;
use Illuminate\Support\Facades\Hash;
use Illuminate\Support\Facades\Mail;

class AbonementController extends Controller
{
    // AbonementController.php
    public function submit(Request $request)
    {
        $request->validate([
            'name'          => 'required|string|max:255|unique:tenants,name',
            'slug'          => 'required|string|max:100|unique:tenants,slug',
            'email'         => 'required|email|max:255|unique:tenants,email',
            'company_name'  => 'required|string|max:255',
            'address'       => 'required|string|max:500',
            'logo'          => 'nullable|image|mimes:jpeg,png,jpg,gif,svg|max:2048',
            'duration'      => 'required|in:1,3,6,12',
            'price'         => 'required|numeric|min:0',
            'phone'         => 'required|string|max:15',
        ]);
        // validate and store tenant registration
        //dd($request->all()); // For debugging, remove in production
        try {
            $tenant = \App\Models\Tenant::create([
                'name'  => $request->name,
                'slug'  => $request->slug,
                'email' => $request->email,
            ]);
            //dd($tenant); // For debugging, remove in production
            if (isset($request->logo)) {
                /* $logoName = time() . '.' . request()->logo->getClientOriginalExtension();
                request()->logo->move(public_path('companies'), $logoName); */
                $file = $request->file('logo');
                $filename = time() . '.' . $file->getClientOriginalExtension();

                // Save to 'tenants' directory first
                $file->move(public_path('avatars'), $filename);

                // Copy to other folders
                File::copy(public_path("avatars/$filename"), public_path("companies/$filename"));
                File::copy(public_path("avatars/$filename"), public_path("avatars/$filename"));
            }
            \App\Models\Company::create([
                'tenant_id' => $tenant->id,
                'name'      => $request->company_name,
                'address'   => $request->address,
                'logo'      => $filename ?? null,
                'about'     => "Notre company " . $request->company_name . " est la meilleure dans son domaine.",
            ]);

            // Create abonement
            \App\Models\Abonement::create([
                'tenant_id'       => $tenant->id,
                'duration'        => $request->duration,
                'price'           => $request->price, // Example price, adjust as needed
                'description'     => 'Premier abonement de ' . $request->company_name,
                'start_date'      => now()->format('Y-m-d'),
                'end_date'        => now()->addMonths($request->duration)->format('Y-m-d'),
            ]);
            $username = $request->slug;
            if (strlen($username) < 7) {
                $username .= date('Y'); // Append current year
            }
            $password = $username . '@';

            User::create(
                [
                    'name'      => $request->name,
                    'tenant_id' => $tenant->id,
                    'role_id'   => 2, // Assuming 2 is the role ID for users
                    'is_admin'  => false,
                    'description' => 'Utilisateur de base',
                    'motdepasse' => $password,
                    'status'    => 'Active',
                    'token'     => hash('sha256', time()),
                    'profilePic' => $filename ?? 'default.png', // Default profile picture
                    'username'  => $username,
                    'email'     => $request->email,
                    'phone'     => $request->phone,
                    'password'  => Hash::make($password),
                ]
            );
            $message = 'Vous venez de souscrire avec succès à l\'abonement de ' . $request->duration . ' mois du produit JINEIYATECH-POS avec le pack   Votre email de connexion est: ' . $request->email . ' et Votre mot de passe est : ' . $password;

            Mail::to($request->email)->queue((new PasswordUpdateMail($request->company_name, $message))->from('contact@jineiyatech.com', 'JINEIYATECH'));

            return redirect('/login')->with('success', 'Abonement réussi, veuillez vérifier votre boîte mail pour voir vos identifiants d’inscription.');
        } catch (\Exception $e) {
            return back()->withErrors(['error' => 'An error occurred while processing your request.']);
        }
    }
}
