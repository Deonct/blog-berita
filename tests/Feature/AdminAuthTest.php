<?php

namespace Tests\Feature;

use App\Models\User;
use Illuminate\Foundation\Testing\DatabaseTransactions;
use Illuminate\Support\Facades\RateLimiter;
use Tests\TestCase;

class AdminAuthTest extends TestCase
{
    use DatabaseTransactions;

    public function test_guest_cannot_access_admin_dashboard(): void
    {
        $response = $this->get('/admin/dashboard');

        $response->assertRedirect('/login');
    }

    public function test_login_page_renders_with_flyonui_and_alpine(): void
    {
        $response = $this->get('/login');

        $response->assertStatus(200);
        $response->assertSee('Portal Berita');
        $response->assertSee('x-data="{ show: false }"', false);
        $response->assertSee(":type=\"show ? 'text' : 'password'\"", false);
    }

    public function test_admin_login_fails_with_wrong_password(): void
    {
        $response = $this->from('/login')->post('/login', [
            'email' => 'admin@blog.test',
            'password' => 'salah-password',
        ]);

        $response->assertRedirect('/login');
        $response->assertSessionHasErrors('email');
        $this->assertGuest();

        $followUp = $this->get('/login');
        $followUp->assertSee('Email atau password salah, atau akun Anda bukan admin.');
    }

    public function test_non_admin_user_cannot_login(): void
    {
        $response = $this->from('/login')->post('/login', [
            'email' => 'user@blog.test',
            'password' => 'password',
        ]);

        $response->assertRedirect('/login');
        $response->assertSessionHasErrors('email');
        $this->assertGuest();
    }

    public function test_admin_can_login_and_view_dashboard(): void
    {
        $response = $this->post('/login', [
            'email' => 'admin@blog.test',
            'password' => 'password',
        ]);

        $response->assertRedirect('/admin/dashboard');
        $this->assertAuthenticated();

        $dashboard = $this->get('/admin/dashboard');
        $dashboard->assertStatus(200);
        $dashboard->assertSee('Administrator');
        $dashboard->assertSee('admin@blog.test');
        $dashboard->assertSee('admin');
    }

    public function test_authenticated_admin_visiting_login_is_redirected_to_dashboard(): void
    {
        $admin = User::where('email', 'admin@blog.test')->firstOrFail();

        $response = $this->actingAs($admin)->get('/login');

        $response->assertRedirect('/admin/dashboard');
    }

    public function test_non_admin_authenticated_user_cannot_access_dashboard(): void
    {
        $user = User::where('email', 'user@blog.test')->firstOrFail();

        $response = $this->actingAs($user)->get('/admin/dashboard');

        $response->assertStatus(403);
    }

    public function test_admin_can_logout(): void
    {
        $admin = User::where('email', 'admin@blog.test')->firstOrFail();

        $response = $this->actingAs($admin)->post('/logout');

        $response->assertRedirect('/');
        $this->assertGuest();
    }

    public function test_login_rate_limiter_blocks_after_five_attempts(): void
    {
        $email = 'ratelimit-test@blog.test';
        $throttleKey = $email . '|127.0.0.1';
        RateLimiter::clear($throttleKey);

        for ($i = 0; $i < 5; $i++) {
            $response = $this->from('/login')->post('/login', [
                'email' => $email,
                'password' => 'wrong',
            ]);
            $response->assertRedirect('/login');
        }

        $blocked = $this->from('/login')->post('/login', [
            'email' => $email,
            'password' => 'wrong',
        ]);

        $blocked->assertStatus(429);
        RateLimiter::clear($throttleKey);
    }
}
