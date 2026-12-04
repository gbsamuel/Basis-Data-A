<?php

namespace App\Http\Middleware;

use Closure;
use Illuminate\Http\Request;
use Symfony\Component\HttpFoundation\Response;

class SirekaAuth
{
    /**
     * Handle an incoming request.
     *
     * @param  \Closure(\Illuminate\Http\Request): (\Symfony\Component\HttpFoundation\Response)  $next
     * @param  string|null  $role
     */
    public function handle(Request $request, Closure $next, ?string $role = null): Response
    {
        if (!session()->has('user_nik')) {
            return redirect()->route('login')->with('warning', 'Silakan login terlebih dahulu untuk mengakses halaman tersebut.');
        }

        $userRole = session('user_role');

        if ($role === 'admin' && !in_array($userRole, ['admin', 'interviewer'])) {
            return redirect()->route('user.dashboard')->with('danger', 'Anda tidak memiliki hak akses ke halaman administrator.');
        }

        if ($role === 'user' && in_array($userRole, ['admin', 'interviewer'])) {
            // Admins can also access user area or we can redirect to admin
        }

        return $next($request);
    }
}
