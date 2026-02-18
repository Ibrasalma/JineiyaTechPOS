@extends('layouts.app')

@section('content')
<div class="text-center mt-5">
    <h1 class="text-3xl font-bold text-red-600">Access Denied</h1>
    <p class="mt-4 text-lg">You must belong to a tenant to access this section.</p>
    <a href="{{ route('home') }}" class="mt-4 inline-block text-blue-600 underline">Return to Dashboard</a>
</div>
@endsection
