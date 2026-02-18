<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;

class EnsureTenantUser
{
    /**
     * Handle an incoming request.
     *
     * @param  \Illuminate\Http\Request  $request
     * @param  \Closure(\Illuminate\Http\Request): (\Illuminate\Http\Response|\Illuminate\Http\RedirectResponse)  $next
     * @return \Illuminate\Http\Response|\Illuminate\Http\RedirectResponse
     */
    public function handle(Request $request, Closure $next)
    {
        $user = auth()->user();
        //dd($user);
        // Not logged in → redirect or abort
        if (!$user) {
            return redirect()->route('login');
        }

        // Allow website admin to pass (no tenant_id, but is admin)
        if ($user->is_admin) {
            return $next($request);
        }

        // Block non-admin users with no tenant_id
        if (!$user->tenant_id) {
            abort(403, 'You must belong to a tenant.');
        }

        return $next($request);
    }
}
