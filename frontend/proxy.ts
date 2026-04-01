import { NextResponse } from 'next/server';
import type { NextRequest } from 'next/server';

export function proxy(request: NextRequest) {
  const token = request.cookies.get('token')?.value;
  const { pathname } = request.nextUrl;

  // Public routes that don't require authentication
  // /auth/callback: nhận token từ OAuth (Google) rồi lưu localStorage + cookie và redirect /dashboard
  const publicRoutes = ['/login', '/register', '/landing', '/auth/callback'];
  const isPublicRoute = publicRoutes.includes(pathname);

  // Protected routes (all routes except public ones and static files) require token cookie
  const isProtectedRoute = !isPublicRoute && pathname !== '/' && !pathname.startsWith('/api');

  if (isProtectedRoute && !token) {
    return NextResponse.redirect(new URL('/login', request.url));
  }

  // If logged-in user visits login/register, send to dashboard (allow /landing so "Trading Journal" logo works)
  if (token && (pathname === '/login' || pathname === '/register')) {
    return NextResponse.redirect(new URL('/dashboard', request.url));
  }

  return NextResponse.next();
}

export const config = {
  matcher: ['/((?!api|_next/static|_next/image|favicon.ico).*)'],
};

