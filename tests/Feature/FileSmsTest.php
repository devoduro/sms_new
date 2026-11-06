<?php

namespace Tests\Feature;

use App\Models\Campaign;
use App\Models\Message;
use App\Models\User;
use Illuminate\Foundation\Testing\RefreshDatabase;
use Illuminate\Http\UploadedFile;
use Illuminate\Support\Facades\Storage;
use PhpOffice\PhpSpreadsheet\Spreadsheet;
use PhpOffice\PhpSpreadsheet\Writer\Xlsx;
use Tests\Concerns\MakesData;
use Tests\TestCase;

class FileSmsTest extends TestCase
{
    use MakesData, RefreshDatabase;

    private User $me;

    protected function setUp(): void
    {
        parent::setUp();
        $this->me = $this->makeUser('user', 50);
        $this->makeSender($this->me, 'ACME');
        $this->actingAs($this->me);
    }

    private function upload(string $csv, string $name = 'fees.csv'): string
    {
        $res = $this->post('/file-sms', ['file' => UploadedFile::fake()->createWithContent($name, $csv)]);
        $res->assertRedirect();

        return basename($res->headers->get('Location'));
    }

    private function send(string $token, array $over = [])
    {
        return $this->post("/file-sms/{$token}", $over + ['phone_column' => 'phone', 'message_mode' => 'template', 'template' => 'Hi {name}', 'sender_id' => 'ACME']);
    }

    // ── upload ──────────────────────────────────────────────────────────────

    public function test_pages_and_sample_file(): void
    {
        $this->get('/file-sms')->assertOk()->assertSee('Excel / File SMS');
        $sample = $this->get('/file-sms/sample');
        $sample->assertOk();
        $this->assertStringStartsWith('phone,name,message,balance', $sample->getContent());
    }

    public function test_upload_validates_the_file(): void
    {
        $this->post('/file-sms', [])->assertSessionHasErrors('file');
        $this->post('/file-sms', ['file' => UploadedFile::fake()->create('x.pdf', 5, 'application/pdf')])->assertSessionHasErrors('file');
        $this->post('/file-sms', ['file' => UploadedFile::fake()->createWithContent('empty.csv', "phone,name\n")])->assertSessionHasErrors('file');
        $this->post('/file-sms', ['file' => UploadedFile::fake()->createWithContent('blank.csv', "phone,name\n,\n ,\n")])->assertSessionHasErrors('file');
    }

    public function test_review_page_shows_columns_a_preview_and_guesses_the_right_columns(): void
    {
        $token = $this->upload("Full Name,Mobile Number,Balance Due\nKofi Mensah,0241111111,GHS 150\nAma,0202222222,GHS 0\n");

        $r = $this->get("/file-sms/{$token}")->assertOk()->assertSee('Review')->assertSee('fees.csv')->assertSee('Kofi Mensah');

        $this->assertSame('Mobile Number', $r->viewData('guess')['phone']);
        $this->assertSame('Full Name', $r->viewData('guess')['name']);
        $this->assertSame(['Full Name', 'Mobile Number', 'Balance Due'], $r->viewData('file')['headers']);
        $r->assertSee('{Balance Due}', false);
    }

    public function test_the_review_page_previews_only_the_first_five_rows(): void
    {
        $rows = implode("\n", array_map(fn ($i) => "0241{$i}0000,Person{$i}", range(1, 9)));
        $token = $this->upload("phone,name\n{$rows}\n");
        $this->assertCount(5, $this->get("/file-sms/{$token}")->viewData('preview'));
    }

    public function test_headers_with_spaces_and_semicolon_separated_files_are_read_correctly(): void
    {
        $token = $this->upload("First Name;Phone Number\nKofi;0241111111\n");
        $file = $this->get("/file-sms/{$token}")->viewData('file');
        $this->assertSame(['First Name', 'Phone Number'], $file['headers']);
        $this->assertSame('0241111111', $file['rows'][0]['Phone Number']);
    }

    public function test_excel_files_work_too(): void
    {
        $sheet = new Spreadsheet();
        $sheet->getActiveSheet()->fromArray([['phone', 'name'], [241111111, 'Kofi']]);
        $path = tempnam(sys_get_temp_dir(), 'xl') . '.xlsx';
        (new Xlsx($sheet))->save($path);

        $res = $this->post('/file-sms', ['file' => new UploadedFile($path, 'people.xlsx', null, null, true)]);
        $token = basename($res->headers->get('Location'));
        $this->send($token)->assertRedirect();

        $this->assertSame(['233241111111' => 'Hi Kofi'], Message::pluck('body', 'phone')->all());
    }

    public function test_an_unknown_or_malformed_upload_token_is_not_found(): void
    {
        $this->get('/file-sms/' . str_repeat('a', 32))->assertNotFound();
        $this->post('/file-sms/' . str_repeat('a', 32), [])->assertNotFound();
        $this->get('/file-sms/short')->assertNotFound();
        $this->get('/file-sms/' . str_repeat('../', 10))->assertNotFound();
    }

    // ── sending a template ──────────────────────────────────────────────────

    public function test_every_row_gets_its_own_personalised_message_from_any_column(): void
    {
        $token = $this->upload("phone,name,balance\n0241111111,Kofi Mensah,GHS 150\n20 222 2222,Ama,GHS 0\n");

        $this->send($token, ['template' => 'Dear {name}, you owe {balance}.', 'name_column' => 'name'])->assertRedirect();

        $this->assertSame(['233241111111' => 'Dear Kofi Mensah, you owe GHS 150.', '233202222222' => 'Dear Ama, you owe GHS 0.'], Message::pluck('body', 'phone')->all());
        $this->assertSame(['Kofi Mensah', 'Ama'], Message::orderBy('id')->pluck('name')->all());
        $c = Campaign::firstOrFail();
        $this->assertSame(['file', 'ACME', 'completed', 2], [$c->type, $c->sender_id, $c->status, $c->total_recipients]);
        $this->assertSame(48, $this->me->fresh()->credits);
    }

    public function test_columns_with_spaces_in_their_names_work_as_placeholders(): void
    {
        $token = $this->upload("Phone Number,Amount Due\n0241111111,GHS 5\n");
        $this->send($token, ['phone_column' => 'Phone Number', 'template' => 'Pay {Amount Due} now']);
        $this->assertSame('Pay GHS 5 now', Message::first()->body);
    }

    public function test_the_built_in_phone_placeholder_is_available(): void
    {
        // The file has no column called "phone" here, so {phone} is the built-in, nicely formatted number.
        $token = $this->upload("mobile\n0241111111\n");
        $this->send($token, ['phone_column' => 'mobile', 'template' => 'We will call {phone}']);
        $this->assertSame('We will call 024 111 1111', Message::first()->body);

        // A column of the file that is itself called "phone" keeps the file's own text.
        $token = $this->upload("phone\n0242222222\n");
        $this->send($token, ['template' => 'Ring {phone}']);
        $this->assertSame('Ring 0242222222', Message::where('phone', '233242222222')->value('body'));
    }

    public function test_rows_with_bad_numbers_are_skipped_and_reported(): void
    {
        $token = $this->upload("phone,name\n0241111111,Good\n123,Bad\n,Empty\n");
        $this->send($token)->assertSessionHas('toast.message', fn ($m) => str_contains($m, '2 row(s) skipped'));
        $this->assertSame(1, Message::count());
    }

    public function test_the_same_number_with_the_same_text_is_sent_once_but_different_texts_are_kept(): void
    {
        $token = $this->upload("phone,name\n0241111111,Kofi\n241111111,Kofi\n0241111111,Yaw\n");
        $this->send($token);
        $this->assertEqualsCanonicalizing(['Hi Kofi', 'Hi Yaw'], Message::pluck('body')->all());
    }

    public function test_the_upload_is_used_up_after_sending(): void
    {
        $token = $this->upload("phone\n0241111111\n");
        $this->send($token);
        Storage::disk('local')->assertMissing("uploads/{$token}.json");
        $this->get("/file-sms/{$token}")->assertNotFound();
    }

    // ── sending a message column ────────────────────────────────────────────

    public function test_each_row_can_carry_its_own_message(): void
    {
        $token = $this->upload("phone,message\n0241111111,Your code is 111\n0242222222,Your code is 222\n0243333333,\n");

        $this->send($token, ['message_mode' => 'column', 'message_column' => 'message', 'template' => null]);

        $this->assertSame(['233241111111' => 'Your code is 111', '233242222222' => 'Your code is 222'], Message::pluck('body', 'phone')->all());
    }

    // ── validation & failure ────────────────────────────────────────────────

    public function test_sending_validates_its_inputs(): void
    {
        $token = $this->upload("phone,name\n0241111111,Kofi\n");

        $this->send($token, ['phone_column' => null])->assertSessionHasErrors('phone_column');
        $this->send($token, ['phone_column' => 'nonexistent'])->assertSessionHasErrors('phone_column');
        $this->send($token, ['message_mode' => 'other'])->assertSessionHasErrors('message_mode');
        $this->send($token, ['template' => ''])->assertSessionHasErrors('template');
        $this->send($token, ['message_mode' => 'column', 'message_column' => 'missing'])->assertSessionHasErrors('message_column');
        $this->send($token, ['sender_id' => ''])->assertSessionHasErrors('sender_id');
        $this->send($token, ['sender_id' => 'NOPE'])->assertSessionHasErrors('sender_id');
        $this->assertSame(0, Campaign::count());
        $this->assertSame(50, $this->me->fresh()->credits);
    }

    public function test_a_file_where_no_row_can_be_sent_gives_an_error(): void
    {
        $token = $this->upload("phone,name\n123,Bad\n");
        $this->send($token)->assertSessionHasErrors('phone_column');
        $this->assertSame(0, Campaign::count());
    }

    public function test_messages_longer_than_six_parts_are_refused(): void
    {
        $token = $this->upload("phone\n0241111111\n");
        $this->send($token, ['template' => str_repeat('a', 1000)])->assertSessionHasErrors('template');
        $this->assertSame(0, Campaign::count());
    }

    public function test_not_enough_credits_blocks_the_whole_file(): void
    {
        $this->me->forceFill(['credits' => 1])->save();
        $token = $this->upload("phone\n0241111111\n0242222222\n");

        $this->send($token)->assertSessionHasErrors('phone_column');

        $this->assertSame(0, Campaign::count());
        $this->assertSame(1, $this->me->fresh()->credits);
        $this->get("/file-sms/{$token}")->assertOk(); // the upload is still there to retry after buying credits
    }

    public function test_a_file_can_be_scheduled(): void
    {
        $token = $this->upload("phone\n0241111111\n");
        $this->send($token, ['schedule' => 1, 'scheduled_at' => now()->addDay()->format('Y-m-d\TH:i')]);
        $this->assertSame('scheduled', Campaign::first()->status);
        $this->assertSame(49, $this->me->fresh()->credits);

        $token2 = $this->upload("phone\n0242222222\n");
        $this->send($token2, ['schedule' => 1, 'scheduled_at' => now()->subDay()->format('Y-m-d\TH:i')])->assertSessionHasErrors('scheduled_at');
    }

    public function test_the_campaign_name_defaults_to_the_file_name(): void
    {
        $token = $this->upload("phone\n0241111111\n", 'November fees.csv');
        $this->send($token);
        $this->assertSame('File SMS: November fees.csv', Campaign::first()->name);
    }

    public function test_someone_elses_upload_token_cannot_be_used_to_send_as_you_with_their_sender(): void
    {
        $other = $this->makeUser('user', 50);
        $this->makeSender($other, 'THEIRS');
        $token = $this->upload("phone\n0241111111\n");
        $this->send($token, ['sender_id' => 'THEIRS'])->assertSessionHasErrors('sender_id');
    }
}
