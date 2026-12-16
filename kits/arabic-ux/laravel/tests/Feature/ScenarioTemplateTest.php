<?php

namespace Tests\Feature;

use Illuminate\Foundation\Testing\RefreshDatabase;
use Tests\TestCase;

/**
 * قوالب سيناريوهات جاهزة (Dragon · بيت البرمجيات · MIT).
 *
 * انسخ الملف لمشروعك، وغيّر الأماكن المعلّمة بـ «غيّر»: الرابط، والموديل، والبيانات.
 * كل اختبار مقفول بـ markTestSkipped لحد ما تعبّيه، عشان ما يفشل وهو قالب.
 *
 * ⚠️ قبل التشغيل: قاعدة اختبار معزولة بس (SQLite بالذاكرة، أو ~/dragon-ai-kit/tools/test-db.sh).
 *    وإذا الإعدادات بالكاش: php artisan config:clear
 */
class ScenarioTemplateTest extends TestCase
{
    use RefreshDatabase;

    /** الضغط مرتين على «احفظ» أو «ادفع» ما بيعمل طلبين. */
    public function test_double_submit_creates_only_one_record(): void
    {
        $this->markTestSkipped('قالب: عبّي الرابط والبيانات والموديل.');

        $user = \App\Models\User::factory()->create();                        // غيّر إذا لازم
        $payload = ['product_id' => 1, 'quantity' => 1];                      // غيّر
        $key = (string) \Illuminate\Support\Str::uuid();

        $this->actingAs($user)->withHeader('Idempotency-Key', $key)->post('/orders', $payload);   // غيّر الرابط
        $this->actingAs($user)->withHeader('Idempotency-Key', $key)->post('/orders', $payload);

        $this->assertDatabaseCount('orders', 1);                              // غيّر الجدول
    }

    /** تغيير الرقم بالرابط ما بيفرجيك إشي مش إلك. */
    public function test_cannot_open_another_users_record_by_changing_id(): void
    {
        $this->markTestSkipped('قالب: عبّي الموديل والرابط.');

        $owner = \App\Models\User::factory()->create();
        $other = \App\Models\User::factory()->create();
        $order = \App\Models\Order::factory()->for($owner)->create();          // غيّر

        $this->actingAs($other)->get("/orders/{$order->id}")->assertForbidden();        // أو assertNotFound
        $this->actingAs($other)->put("/orders/{$order->id}", ['note' => 'x'])->assertForbidden();
        $this->actingAs($other)->delete("/orders/{$order->id}")->assertForbidden();
    }

    /** خطأ بخانة وحدة ما بيمسح الخانات الصح. */
    public function test_validation_error_keeps_valid_input(): void
    {
        $this->markTestSkipped('قالب: عبّي رابط النموذج وخاناته.');

        $response = $this->from('/register')->post('/register', [             // غيّر
            'name' => 'أحمد',
            'email' => 'not-an-email',
            'phone' => '0590000001',
        ]);

        $response->assertRedirect('/register')
            ->assertSessionHasErrors(['email'])
            ->assertSessionHasInput('name', 'أحمد')
            ->assertSessionHasInput('phone', '0590000001');
    }

    /** نفس الرقم بأشكال مختلفة ما بيسجّل حسابين. */
    public function test_same_phone_in_different_forms_is_one_customer(): void
    {
        $this->markTestSkipped('قالب: عبّي رابط التسجيل والخانات.');

        $this->post('/register', ['name' => 'أ', 'phone' => '0590000001', 'password' => 'Test-pass-123', 'password_confirmation' => 'Test-pass-123']);
        $this->post('/register', ['name' => 'ب', 'phone' => '+970590000001', 'password' => 'Test-pass-123', 'password_confirmation' => 'Test-pass-123'])
            ->assertSessionHasErrors(['phone']);

        $this->assertDatabaseCount('users', 1);
    }

    /** البحث عن «احمد» بيلاقي «أحمد»، و % ما بترجّع كل إشي. */
    public function test_arabic_search(): void
    {
        $this->markTestSkipped('قالب: عبّي الموديل ورابط البحث.');

        \App\Models\Customer::factory()->create(['name' => 'أحمد']);           // غيّر
        \App\Models\Customer::factory()->create(['name' => 'سارة']);

        $this->getJson('/customers?search=احمد')->assertJsonCount(1, 'data');
        $this->getJson('/customers?search=%25')->assertJsonCount(0, 'data');
    }

    /** الدفع اللي ما وصل تأكيده ما بيطلع «نجح» ولا «فشل». */
    public function test_payment_timeout_is_pending_not_failed(): void
    {
        $this->markTestSkipped('قالب: اربطه ببوابة الدفع بوضع الاختبار.');

        // \Illuminate\Support\Facades\Http::fake(['payments.example/*' => fn () => throw new \Illuminate\Http\Client\ConnectionException('timeout')]);
        // $response = $this->post('/checkout', [...]);
        // $response->assertSee(__('messages.pending.payment'));
        // $this->assertDatabaseHas('payments', ['status' => 'pending']);
    }
}
