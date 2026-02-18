<?php

namespace App\Http\Controllers;

use App\Mail\PasswordUpdateMail;
use Illuminate\Http\Request;
use Illuminate\Support\Facades\Mail;

class ContactController extends Controller
{
    // ContactController.php
    public function submit(Request $request)
    {
        //dd($request->all()); // For debugging, remove in production
        // handle contact form
        $request->validate([
            'name'    => 'required|string|max:255',
            'phone'   => 'required|string|max:20',
            'email'   => 'required|email|max:255',
            'subject'    => 'required|string|max:255',
            'message' => 'required|string',
        ]);

        // Prepare data
        $data = [
            'name'    => $request->input('name'),
            'phone'   => $request->input('phone'),
            'email'   => $request->input('email'),
            'subject' => $request->input('subject'),
            'message' => $request->input('message'),
        ];
        // Store contact in database
        \App\Models\Contact::create($data);

        // Send email
        Mail::to($request->email)->queue((new PasswordUpdateMail($request->input('subject'), $request->input('message')))->from('contact@jineiyatech.com', 'JINEIYATECH'));

        return back()->with('success', 'Your message has been sent successfully!');
    }
}
