---
name: php-versions
description: >-
  PHP version feature matrix 7.4 → 8.5. Use when writing or reviewing PHP code in projects
  targeting a specific PHP version — legacy CI3/WordPress apps on 7.4/8.0, or modern apps on
  8.2–8.5. Prevents using features unavailable on the target runtime (e.g. enums on 7.4,
  property hooks on 8.3) and flags EOL/deprecated patterns. Triggers: "PHP 7.4", "PHP 8.x",
  version upgrade, legacy PHP, "is this feature available", composer platform requirements.
license: MIT
---

# PHP Version Matrix (7.4 → 8.5)

## Aturan utama — SELALU lakukan dulu

1. **Deteksi versi target** sebelum menulis kode:
   - `composer.json` → `"php": "^8.2"` atau `config.platform.php`
   - `php -v` di server, atau konstanta `PHP_VERSION` / `PHP_VERSION_ID`
   - CI3 lama/WordPress → biasanya 7.4–8.0. Project modern → 8.2+.
2. **Tulis fitur ≤ versi target.** Tidak boleh pakai `match` di 7.4, `enum` di 8.0, `readonly class` di 8.1, property hooks di 8.3, pipe `|>` di 8.4.
3. **Syntax-level features tidak bisa di-polyfill** (match, enum, promotion, hooks, `|>`) — beda dengan function polyfillable via `symfony/polyfill-php*` (`str_contains`, `array_is_list`, `array_find`).

## Matrix fitur per versi

| Versi | Rilis | Fitur kunci |
|---|---|---|
| **7.4** | 2019 | Typed properties, arrow fn `fn()`, `??=`, spread di array, underscore separator `1_000`, FFI, preloading, WeakReference |
| **8.0** | 2020 | Named args, `#[Attributes]`, **constructor promotion**, union types, `match`, nullsafe `?->`, `str_contains/_starts_with/_ends_with`, JIT, WeakMap, `Stringable` |
| **8.1** | 2021 | **Enums**, readonly properties, first-class callable `foo(...)`, **fibers**, intersection types, `never`, `array_is_list`, octal `0o`, `new` di initializer, final class const |
| **8.2** | 2022 | `readonly class`, DNF types, standalone `true`/`false`/`null` types, `#[SensitiveParameter]`, constants di trait, Random extension (`Random\Randomizer`) |
| **8.3** | 2023 | **Typed class constants**, `#[\Override]`, dynamic class const fetch `C::{$name}`, `json_validate()`, re-init readonly props di `__clone` |
| **8.4** | 2024 | **Property hooks** (get/set), **asymmetric visibility** `public private(set)`, lazy objects, `new Foo()` tanpa kurung `new Foo->m()`, `array_find/_any/_all`, DOM HTML5 (`Dom\HTMLDocument`), `BcMath\Number`, PDO subclass per-driver, `#[\Deprecated]` |
| **8.5** | 2025 | **Pipe operator `\|>`**, **`clone with`** `clone($o, with: [...])`, ext-uri (`Uri\Rfc3986\Uri`, `Uri\WhatWg\Url`), `#[\NoDiscard]`, `array_first`/`array_last`, `get_error_handler`, OPcache selalu aktif |

## EOL & rekomendasi

- **EOL total**: 7.4 (Nov 2022), 8.0 (Nov 2023), 8.1 (Nov 2024) — tidak ada patch keamanan lagi
- **Security-only**: 8.2 (hingga Des 2026)
- **Aktif**: 8.3, 8.4, 8.5
- Project baru → minimal **8.3**, idealnya **8.4/8.5**. Maintain legacy → tulis kode versi target, tapi flag risiko EOL ke user.

## Deprecation traps per versi (sering bikin warning/error)

| Versi | Yang berubah — jangan lakukan |
|---|---|
| 8.0 | `0 == "foo"` kini `false` (perbandingan string-numerik baru); param opsional sebelum required → deprecated |
| 8.1 | `null` ke param non-nullable fungsi internal → deprecated (`strlen(null)` dsb) |
| 8.2 | **Dynamic properties deprecated** → pakai `#[\AllowDynamicProperties]` atau deklarasikan; interpolasi `"${var}"` deprecated → `"{$var}"` |
| 8.3 | `assert()` dengan string assertion deprecated |
| 8.4 | **Implicit nullable** `Type $x = null` deprecated → tulis `?Type $x = null`; `E_STRICT` dihapus |
| 8.5 | Cast non-kanonik `(integer)`/`(boolean)`/`(double)` deprecated → pakai `(int)`/`(bool)`/`(float)` |

## Pola penulisan per versi target

```php
// ===== Target 7.4 (CI3, WordPress lama) =====
class UserDto {
    private string $name;           // typed props OK
    private ?int $age = null;
    public function getName(): string { return $this->name; }
}
$label = $user ? 'aktif' : 'nonaktif';
$total = $a ?? $b ?? 0;             // ??= juga OK: $x ??= hitung()

// ===== Target 8.0 =====
class Point {
    public function __construct(
        private float $x,
        private float $y,
    ) {}                               // promotion — JANGAN di 7.4
}
$type = match($status) {               // match — JANGAN di 7.4
    'a', 'b' => 'active',
    default => 'inactive',
};
$name = $user?->profile?->name;        // nullsafe

// ===== Target 8.1 =====
enum Status: string {                  // enum — JANGAN di ≤8.0
    case Active = 'a';
    case Inactive = 'i';
}
class Config {
    public readonly string $env;       // readonly prop — JANGAN di ≤8.0
}

// ===== Target 8.2 =====
readonly class Money {                 // seluruh class readonly
    public function __construct(public int $amount, public string $ccy) {}
}

// ===== Target 8.3 =====
final class C { public const string VERSION = '1.0'; }   // typed const
class Repo extends Base { #[\Override] public function all() {} }

// ===== Target 8.4 =====
class Product {
    public string $name {
        set => strtolower($value);     // property hook — JANGAN di ≤8.3
    }
    public private(set) int $stock = 0; // asymmetric visibility
}
$first = array_find($users, fn($u) => $u->isAdmin());

// ===== Target 8.5 =====
$slug = $title |> strtolower(...) |> trim(...) |> fn($s) => str_replace(' ', '-', $s);
$copy = clone($user, ['id' => null]);         // clone-with
```

## Upgrade antar versi

- Tooling: `rector` dengan set `UP_TO_PHP_XX` (lihat skill `rector-developer`), `phpstan`/`psalm` untuk cek kompatibilitas, `composer require --dev phpcompatibility/php-compatibility` + phpcs untuk lint versi.
- Urutan aman naik versi: 7.4 → 8.0 → 8.1 → 8.2 → dst (jangan lompat jauh sekaligus; tiap lompatan punya deprecations sendiri).
- CI3 (3.1.x) resmi support hingga **PHP 8.1** saja; di 8.2+ muncul warning dynamic properties masif — kalau project CI3 jalan di 8.2+, tambahkan `#[\AllowDynamicProperties]` di base class atau patch `system/core/`.

## Kombinasi dengan skill lain

- `php-pro` — pola modern 8.3+ (enum, readonly, fiber)
- `php-pro-max` — arsitektur & generator
- `rector-developer` — tulis rule upgrade kustom
- `php-type-safety` — level strictness PHPStan per versi
