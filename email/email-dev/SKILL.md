---
name: email-dev
description: >-
  Transactional email development for web apps — provider selection, SMTP vs API, DNS setup
  (SPF/DKIM/DMARC), deliverability, queue + retry, templates, testing, bounce handling.
  Use when adding email features (password reset, receipts, notifications, welcome email) to
  PHP/Laravel/CI/Node apps, fixing emails landing in spam, choosing an email provider, or
  setting up SMTP. NOT for marketing campaign strategy (use writing/ for copy tone).
license: MIT
---

# Email Development — Provider-Agnostic

## Keputusan pertama

| Kebutuhan | Pilihan |
|---|---|
| App PHP/Laravel kirim transactional | API provider (bukan SMTP mentah) — Laravel Mail + driver `ses`/`postmark`/`mailgun`/`resend` |
| CI3/PHP polos | `PHPMailer` (SMTP) atau HTTP API provider via `file_get_contents`/Guzzle |
| Volume besar murah | **Amazon SES** (~$0.10/1.000 email) |
| Deliverability terbaik | **Postmark** (lihat skill `email/postmark-*` di library) |
| Dev flexibility + routing | **Mailgun** |
| Scale + marketing combo | **SendGrid** |
| Dev/testing lokal | **Mailpit** / **Mailtrap** — tangkap email, tidak pernah kirim beneran |
| Modern DX (Node/React Email) | **Resend** |

## WAJIB: DNS deliverability (penyebab #1 masuk spam)

Sebelum kirim email production, domain pengirim WAJIB:

```dns
; SPF — siapa boleh kirim atas nama domain
TXT  @  "v=spf1 include:_spf.provider.com ~all"   (softfail ~all, bukan -all saat testing)

; DKIM — tanda tangan (key dari dashboard provider)
TXT  selector._domainkey  "v=DKIM1; k=rsa; p=..."

; DMARC — kebijakan + report
TXT  _dmarc  "v=DMARC1; p=quarantine; rua=mailto:postmaster@domain.com"
```

- **Jangan pakai `@gmail.com` sebagai From** — selalu lolos spam check tapi bukan praktik benar; pakai domain sendiri yang sudah terverifikasi di provider.
- **Transactional ≠ marketing**: pisahkan stream/subaccount (Postmark `outbound` vs `broadcast`). Mencampur merusak reputation IP.
- Warm-up IP/domain baru: mulai volume kecil, naikkan bertahap.

## Pola arsitektur pengiriman

1. **Selalu lewat queue** untuk email non-blocking (Laravel `Mail::queue()`, job worker). Email sinkron = request lambat.
2. **Retry + idempotency**: provider kadang timeout — retry dengan backoff, deduplicate via `Message-ID`/idempotency key.
3. **Rate limit**: hormati limit provider (misal SES sandbox 1/dtk); throttle di queue.
4. **Log hasil** — simpan message ID provider untuk tracking bounce/complaint via webhook.
5. **Unsubscribe link** wajib untuk email marketing/bulk (RFC 8058 one-click untuk Gmail/Yahoo 2024+).

## Integrasi per stack

```php
// === Laravel ===
Mail::to($user)->queue(new OrderShipped($order));      // driver di MAIL_MAILER
// config/mail.php: 'postmark' => ['transport' => 'postmark'] via composer symfony/postmark-mailer

// === CI3 (PHPMailer via Composer — JANGAN Email class bawaan untuk produksi) ===
$mail = new PHPMailer\PHPMailer\PHPMailer(true);
$mail->isSMTP();
$mail->Host       = getenv('SMTP_HOST');               // smtp.postmarkapp.com
$mail->SMTPAuth   = true;
$mail->Username   = getenv('SMTP_USER');               // API token provider
$mail->Password   = getenv('SMTP_PASS');
$mail->SMTPSecure = PHPMailer::ENCRYPTION_STARTTLS;    // port 587 — bukan 465/25
$mail->Port       = 587;
$mail->setFrom('app@domain.com', 'App Name');
$mail->addAddress($to);
$mail->isHTML(true);
$mail->Subject = $subject; $mail->Body = $html; $mail->AltBody = $text;
$mail->send();

// === Node ===
await resend.emails.send({ from, to, subject, html });   // atau nodemailer + transport provider
```

## Template email (aturan keras)

- **Table layout + inline CSS** — email client tidak support flex/grid/eksternal CSS. Pakai inliner (`juice`, `inline-css`, atau MJML).
- **MJML** untuk template kompleks → compile ke HTML aman-email (lihat `languages/dotnet/mjml-email-templates` — tekniknya lintas-stack).
- Selalu sediakan **`AltBody` plain text** — deliverability + aksesibilitas.
- Width ≤600px, font system (Arial/Helvetica), gambar dengan alt, dark-mode-safe (`prefers-color-scheme` + meta color-scheme).
- Test render: **Litmus/Email on Acid** atau minimal Mailtrap preview.

## Testing & dev

- **JANGAN kirim email asli di dev** — pakai Mailpit (`docker run axllent/mailpit`), Mailtrap, atau Laravel `MAIL_MAILER=log`.
- Test deliverability: kirim ke **mail-tester.com** / GlockApps, cek skor spam.
- Verifikasi DNS: `dig TXT domain.com`, `dig TXT _dmarc.domain.com`, atau mxtoolbox.com.

## Bounce & complaint handling

- Setup webhook provider → endpoint Anda → proses bounce (hard bounce: stop kirim ke alamat itu permanen; soft: retry).
- Pertahankan **suppression list** — jangan kirim ke alamat yang unsubscribe/complaint (kewajiban hukum + deliverability).
- Monitor: bounce rate <2%, complaint <0.1%. Lebih dari itu = reputasi rusak.

## Keamanan

- Kredensial SMTP/API di **env var / secrets manager** — JANGAN di kode, JANGAN di repo.
- Port 587 + STARTTLS (bukan 25 tanpa TLS, bukan 465 deprecated-implicit untuk kebanyakan provider).
- App password Gmail hanya untuk keperluan pribadi/sangat kecil — bukan transactional production.
- Sanitasi input yang masuk subject/body (header injection: blok `\r\n` di input user).
- Rate-limit endpoint yang memicu email (forgot password = vektor abuse/email bombing).

## Kombinasi dengan skill lain

- `email/postmark-send-email`, `postmark-templates`, `postmark-webhooks`, `postmark-inbound`, `postmark-email-best-practices` — jika provider = Postmark
- `writing/anti-slop` + `writing/writing-for-humans` — copy email yang tidak terasa template-an
- `databases/` / framework skills — trigger email dari event app (order selesai, dll)
