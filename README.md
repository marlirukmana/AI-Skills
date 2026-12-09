# Koleksi AI Skills — Web Developer + Trading + Security + Bahasa (Full-Stack Library)

Kumpulan **380 skill** terkurasi dari sumber-sumber terbaik (termasuk koleksi **resmi Laravel**, **Anthropic**, dan **PlanetScale**). Tiap skill adalah folder berisi `SKILL.md` (+ folder `references/`/`scripts/` pendukung jika ada), sesuai standar [agentskills.io](https://agentskills.io) — kompatibel dengan Devin CLI, Claude Code, Cursor, Windsurf, Copilot, Codex, dll.

## Cara Pakai

### ⭐ Cara Termudah: attach `skill-router` saja

Attach satu file ini: **`skill-router\SKILL.md`** (atau copy folder `skill-router` ke `.devin/skills/`).

Router berisi peta seluruh koleksi — AI akan otomatis memilih & membaca skill yang cocok untuk task Anda, lalu mengikuti instruksinya. Tidak perlu attach banyak skill.

Router sudah **terinstall global** di `%APPDATA%\devin\skills\skill-router\` — cukup ketik `/skill-router` atau langsung tulis task (auto-aktif).

> **Folder library pindah?** Router resolve lokasi library otomatis berurutan: env var `AI_SKILLS_ROOT` (sudah diset) → baris `ROOT:` di `skill-router\SKILL.md` → auto-detect folder `AI-Skills` di semua drive → tanya user. Update cukup 1 baris atau `setx AI_SKILLS_ROOT "path-baru"`.

### Alternatif: install skill satu per satu

Pilih salah satu:

| Cara | Lokasi tujuan | Kapan dipakai |
|---|---|---|
| **Per project** | Copy folder skill → `<project>\.devin\skills\` | Skill ikut ter-commit, dibagi ke tim |
| **Global** | Copy folder skill → `%APPDATA%\devin\skills\` | Aktif di semua project |

Alternatif yang juga didukung: `.windsurf/skills/`, `.agents/skills/`, `.claude/skills/`.

Setelah dicopy, skill bisa:
- Dipanggil manual lewat slash command: `/nama-skill`
- Aktif otomatis oleh agent saat task-nya relevan (dari field `description`)

> Contoh: copy `D:\AI-Skills\laravel\pest-testing-conventions` → `C:\project-ku\.devin\skills\pest-testing-conventions`, lalu panggil `/pest-testing-conventions`.

## Isi Koleksi

### `laravel/` — Laravel (12 skill + 1 agent)

| Skill | Fungsi | Sumber |
|---|---|---|
| `starter-kit-upgrade` | Tarik perbaikan upstream dari starter kit resmi (vue/react/svelte/livewire) per fitur | laravel/agent-skills (resmi) |
| `deploying-to-cloud` | Deploy & kelola app di Laravel Cloud via `cloud` CLI | laravel/agent-skills (resmi) |
| `configure-nightwatch` | Konfigurasi Laravel Nightwatch (sampling, filtering, redaction) | laravel/agent-skills (resmi) |
| `pest-testing-conventions` | Konvensi & workflow Pest 4 (unit, feature, browser, arch test) | ceilidhboy/skills |
| `routing-and-controllers` | Konvensi route, controller, resource API | ceilidhboy/skills |
| `action-pattern` | Action class single-responsibility (`execute()`) ganti fat controller | ceilidhboy/skills |
| `tdd-laravel` | TDD red-green-refactor dengan Pest | ceilidhboy/skills |
| `inertia-react-conventions` | Arsitektur komponen React untuk Inertia.js v2 | ceilidhboy/skills |
| `spatie-data-transfer-objects` | DTO dengan spatie/laravel-data | ceilidhboy/skills |
| `wayfinder-conventions` | Konvensi routing frontend (import `@/actions`, `@/routes`) | ceilidhboy/skills |
| `component-composition-patterns` | Komponen reusable via composition | ceilidhboy/skills |
| `laravel-advanced-concepts` | Feature Flags (Pennant), State Machines, Event Sourcing | peterfox/agent-skills |
| `agents/laravel-simplifier.md` | Definisi **agent**: merapikan kode PHP/Laravel sesuai PSR-12 tanpa ubah fungsi | laravel/agent-skills (resmi) |

### `codeigniter/` — CodeIgniter (6 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `ci4` | Core CI4: MVC, routing, controller, model, query builder, view, migration, filter, Spark CLI | enlivenapp |
| `ci4-api` | REST API CI4: response envelope, versioning, token auth, rate limit, CORS, webhook | enlivenapp |
| `ci4-shield` | Auth Shield: session, access token, HMAC, JWT, grup, permission, 2FA, magic link | enlivenapp |
| `ci4-advanced` | Plugin/module system: addNamespace() runtime, Registrars, auto-discovery, service override | enlivenapp |
| `codeigniter` | **CI3 + CI4 sekaligus** — 1.600 baris pola + 30+ mapping migrasi CI3→CI4 | yasserstudio |
| `ci3-rest-api` | **CI3 REST API dedicated** — 1.400 baris: chriskacerguis/RestServer, JWT (firebase/php-jwt), CRUD, form validation, response envelope, security hardening | defuj/opencode-agent-kit |

### `php/` — PHP (8 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `php-pro-max` | Intelijensi PHP umum: 12 domain, 8 stack (laravel, symfony, codeigniter, dll) | vurakit/agentup |
| `php-type-safety` | Type safety: webmozarts/assert + PHPDoc shapes untuk PHPStan/Psalm | peterfox/agent-skills |
| `composer-upgrade` | Upgrade paket Composer (`outdated`, `why-not`, `bump`) | peterfox/agent-skills |
| `packagist` | Cari & cek paket PHP di Packagist via API | peterfox/agent-skills |
| `phpstan-developer` | Bangun rule/collector/extension PHPStan kustom | peterfox/agent-skills |
| `rector-developer` | Bangun rule Rector untuk transformasi AST | peterfox/agent-skills |

### `mysql/` — Database (1 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `mysql` | Schema, indexing, query tuning, transaksi, diagnosis lock/lambat, migrasi MySQL/InnoDB (+ folder `references/` lengkap) | planetscale/database-skills |

### `ui-ux/` — Desain (7 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `frontend-design` | Desain UI distingtif anti-"AI slop": tipografi, palet, layout berani | anthropics/skills |
| `web-design` | Prinsip hierarchy, spacing, polish visual (keputusan desain, bukan kode) | mintuz/skills |
| `tailwind` | Design system & token dengan Tailwind CSS | mintuz/skills |
| `css` | Best practice CSS: custom property, layout, maintainability | mintuz/skills |
| `theme-factory` | Styling artifact (slide, doc, report) dengan tema profesional | anthropics/skills |
| `web-artifacts-builder` | Bangun HTML artifact multi-komponen (React, Tailwind, shadcn/ui) | anthropics/skills |
| `cv-profile-design` | CV/resume personal + company profile: struktur ATS-safe, bullet terukur, anti-slop khas CV, output docx/PDF/web | custom |

### `testing/` — Testing & Refactoring (5 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `webapp-testing` | Test web app lokal dengan Playwright (screenshot, log viewer) | anthropics/skills |
| `browser-testing` | Journey browser nyata & perbandingan screenshot otomatis | mintuz/skills |
| `frontend-testing` | DOM Testing Library untuk UI (bukan E2E) | mintuz/skills |
| `tdd` | TDD Red-Green-Refactor netral framework | mintuz/skills |
| `refactoring` | Perencanaan refactor aman setelah test hijau | mintuz/skills |

### `workflow/` — Alur Kerja (8 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `bug-fix` | Workflow fix bug produksi yang disiplin | ceilidhboy/skills |
| `troubleshooting` | Panduan troubleshooting umum (backend/frontend) | ceilidhboy/skills |
| `javascript-typescript-conventions` | Konvensi penulisan JS/TS | ceilidhboy/skills |
| `single-task-responsibility` | Deteksi pelanggaran Single Responsibility Principle | ceilidhboy/skills |
| `refactor-comments-that-are-code-smells` | Ubah komentar code-smell jadi refactor nyata | ceilidhboy/skills |
| `npm-upgrade` | Upgrade paket Node.js (npm/yarn/pnpm) | peterfox/agent-skills |
| `commit-messages` | Commit message konvensional, ringkas, why-first | mintuz/skills |
| `skill-creator` | Panduan membuat skill baru sendiri | anthropics/skills |

### `trading/` — Trading & Quant (53 skill, dikelompokkan per sub-kategori)

Mayoritas dari **agiprolabs/claude-trading-skills** (MIT, 68 skill — di sini diambil subset terbaik untuk umum; yang diskip: skill infrastruktur Solana spesifik, cluster pajak AS, dan market Kalshi niche).

| Sub-folder | Skill | Fungsi |
|---|---|---|
| `analysis/` | `pandas-ta`, `ta-lib`, `custom-indicators` | Indikator teknikal (RSI, MACD, dll) |
| | `regime-detection`, `volatility-modeling`, `cointegration-analysis`, `correlation-analysis`, `mean-reversion` | Metode statistik pasar |
| | `sentiment-analysis` | Analisis sentimen |
| | `market-microstructure`, `market-microstructure-traditional` | Microstructure DEX & LOB tradisional |
| `backtesting/` | `vectorbt`, `backtrader`, `strategy-framework`, `walk-forward-validation` | Framework backtest & validasi |
| | `vbt-backtest`, `vbt-optimize`, `vbt-quick-stats`, `vbt-setup`, `vbt-strategy-compare`, `vectorbt-expert` | Paket VectorBT: backtest, optimasi, statistik, compare (India/US/Crypto) — marketcalls |
| `risk/` | `risk-management`, `position-sizing`, `portfolio-analytics`, `kelly-criterion` | Manajemen risiko & ukuran posisi |
| `execution/` | `dex-execution`, `slippage-modeling`, `copy-trading`, `exit-strategies` | Eksekusi order, slippage, exit |
| `market-data/` | `coingecko-api`, `dexscreener-api`, `defillama-api` | API data pasar crypto/DeFi |
| | `ohlcv-processing`, `trading-visualization`, `trade-journal` | Olah OHLCV, chart, jurnal trade |
| `onchain-defi/` | `wallet-profiling`, `whale-tracking`, `token-holder-analysis`, `liquidity-analysis`, `dex-pool-analysis` | Analisis on-chain |
| | `yield-analysis`, `lp-math`, `impermanent-loss`, `token-economics`, `mev-analysis` | DeFi: LP, yield, tokenomics, MEV |
| `ml/` | `signal-classification`, `feature-engineering`, `rl-execution` | ML untuk sinyal & eksekusi |
| `quant/` | `options-pricing`, `fixed-income` | Quant finance |
| `prediction/` | `polymarket-api`, `kalshi-api`, `prediction-market-strategy` | Prediction market |
| `binance/` ⭐ | `binance` | **Resmi Binance (MIT)**: spot, futures USD-S, convert, margin, wallet via `binance-cli` — 38 file referensi (`spot.md`, `futures-usds.md`, `auth.md`, dll) |
| | `p2p` | Trading P2P Binance |
| | `academy-skill` | Konten edukasi Binance Academy |
| | `binance-agentic-wallet`, `binance-onchain-copy-trader`, `binance-wallet-tracker`, `binance-leaderboard` | Binance Web3: wallet, copy-trading, smart-money tracking, leaderboard |
| | `binance-trading-signal`, `trading-signal`, `crypto-market-rank`, `meme-rush` | Sinyal smart-money, ranking pasar, feed meme launchpad |
| | `query-token-info`, `query-token-audit`, `query-address-info` | Riset token, deteksi scam/honeypot, snapshot wallet |

### `trading-bots/` — Bot Trading Siap Pakai (5 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `crypto-futures-desk` | **Operation TEMPEST** — desk futures Binance USD-M multi-agent (scout → debat bull/bear → judge → eksekutor → reflector). Python deterministik pegang semua math/risk/eksekusi; default **paper trading** di data mainnet | rgg81/crypto-trade-claude-code |
| `vizier` | Otak pengambil keputusan stack Scout/Valet/Vizier — riset, sizing by conviction, memori thesis antar sesi; orkestrasi saham/ETF (IBKR) + crypto spot (CCXT) via MCP server | pedrobraiti/vizier-trading-skill |
| `crypto-backtest` | Ubah ide trading bahasa natural jadi backtest + laporan HTML + kode runnable (spot only) | 0xrikt/crypto-skills |
| `crypto-trading-advisor` | Advisor analisis: "should I trade", "can I long/short" — sumber data + prinsip trading profesional | 0xrikt/crypto-skills |
| `gold-futures-assistant` | Asisten intraday gold futures: Al Brooks Price Action + SMC + Order Flow + Volume Profile (perlu feed TradingView/ATAS; konten campuran CN/EN) | WilliamYi951208/trading-assistant |

> ⚠️ **Peringatan bot trading**: `crypto-futures-desk`, `vizier`, dan `gold-futures-assistant` dapat mengeksekusi order sungguhan bila dikonfigurasi live + API key. Selalu mulai dari mode **paper/testnet**, jangan pernah commit API key, dan pahami bahwa tidak ada skill yang menjamin profit.

### `documents/` — Office (5 skill, resmi Anthropic)

| Skill | Fungsi |
|---|---|
| `docx` | Buat, edit, analisis dokumen Word |
| `xlsx` | Buat, edit, analisis spreadsheet Excel (formula, data) |
| `pptx` | Buat, edit, analisis presentasi PowerPoint |
| `pdf` | Ekstrak teks, buat PDF, isi form PDF |
| `doc-coauthoring` | Editing dokumen kolaboratif |

> Catatan: skill dokumen ini *source-available* (bukan open source penuh) — dipakai banyak sebagai referensi produksi Anthropic. Umumnya butuh Python + lib (`python-docx`, `openpyxl`, `python-pptx`, `pypdf`).

### `writing/` — Anti-Slop & Menulis (5 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `anti-slop` | Deteksi & hapus pola "AI writing" di **teks/prosa**: mode rewrite/detect/ingest + living corpus | kjmagnan1s/anti-slop (MIT) |
| `humanizer` | Humanize prosa AI; cocokkan voice penulis; bersihkan Unicode tersembunyi | hannsxpeter/humanizer (MIT) |
| `in-your-own-words` | Rewrite jadi kata-kata sendiri | mintuz/skills |
| `writing-for-humans` | Menulis natural untuk pembaca manusia | mintuz/skills |
| `writing-for-agents` | Menulis dokumen efektif untuk agent AI | mintuz/skills |

### `anti-slop/` — Filter Output Coding Agent (6 skill + rules) — miqdadbadjuber (8,4k★, MIT)

Suite anti-slop untuk **hasil kerja agent saat coding** — beda dengan `writing/anti-slop` yang membersihkan teks. Dirancang "load always" sebagai filter.

| Skill | Fungsi |
|---|---|
| `antislop` | Core filter — selalu diload, hentikan output AI generik |
| `antislop-code` | Hygiene komentar kode: hapus komentar slop AI, jaga yang bernilai |
| `antislop-copywriting` | Teks di produk: headline, tone, CTA, pola anti-AI-writing |
| `antislop-human` | Aksesibilitas: kontras, keyboard, focus state, affordance (+ contrast checker script) |
| `antislop-layoutmobile` | Layout responsif mobile→desktop: grid, overflow, tap target |
| `antislop-ui` | UI/visual: warna, layout, komponen, motion, performance |
| `rules/antislop.md` | Versi *always-on rules* (bisa dipasang sebagai rule, bukan skill) |

### `security/` — Reverse Engineering (1 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `reverse-engineer-anything` | Reverse engineer binary native, managed (.NET/Java), Electron/JS, aplikasi Android, firmware, target browser; decompile, bandingkan versi, panduan rekonstruksi — via engine REA (MCP) | morluto/rea (MIT) |

> Butuh REA engine/MCP server (`rea setup`) untuk analisis penuh — skill ini berisi instruksi + 7 file referensi (native, JS, Android, runtime). **Gunakan hanya pada software yang Anda miliki/berhak analisis** (security research, interop, CTF, audit sendiri).

Tambahan pentest & audit (56 skill total di `security/`):

| Suite | Isi | Sumber |
|---|---|---|
| `open-sesame/` | `web-pentest` (OWASP WSTG: recon→report), `net-pentest` (PTES/NIST 800-115: jaringan, infra, AD) | hassan-algo (MIT) |
| `kali-pentest` | 224 tool Kali, 15 playbook, SSH/Docker, approval gate | quang-ute |
| `offensive/` (18) | `recon-osint`, `vulnerability-analysis`, `web-pentest`, `network-attack`, `active-directory-attack`, `initial-access`, `exploit-development`, `privesc-linux`, `privesc-windows`, `cloud-security`, `container-k8s-escape`, `mobile-pentest`, `wireless-rf`, `malware-analysis`, `scope/engagement/finding-discipline` | hypnguyen1209 |
| `pt-methodology/` (11) | `recon-plan-writer`, `authorized-scope-checker`, `api-attack-surface-mapper`, `manual-web-test-sequencer`, `owasp-wstg-checklist-runner`, `input-filter-bypass-checker`, `parameter-pollution-checker`, `cloud-asset-discovery-planner`, `report-finding-writer`, `repro-steps-writer`, `remediation-priority-ranker` | 45ck |
| `audit/` (24) | Code audit defensif (Trail of Bits): `differential-review`, `insecure-defaults`, `audit-context-building`, `fp-check`, `agentic-actions-auditor`, `supply-chain-risk-auditor`, `vulnerability-triage-brocards`, `semgrep(-rule-creator)`, `codeql`, `sarif-parsing`, `variant-analysis`, `burpsuite-project-parser`, `sharp-edges`, `regression-hunt`(+6 fase) + `security-reviewer`, `secure-code-guardian` | trailofbits + Jeffallan |

> ⚠️ **Pentest**: hanya untuk target yang Anda miliki/berhak uji — skill menuntut konfirmasi scope di awal.

### `images/` — Image & Asset Maker (26 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `logo`, `app-icon`, `favicon`, `illustration`, `og-image`, `svg-authoring`, `transparent-bg`, `vectorize`, `brand-consistency`, `ui-mockup-prompt`, `t2i-prompt-dialect`, `asset-enhancer`, `asset-validation-debug` | Suite aset lengkap: logo→icon pack iOS/Android/PWA, OG image, SVG, vectorize, brand | MohamedAbdallah-14/prompt-to-asset |
| `canvas-design`, `algorithmic-art`, `slack-gif-creator`, `brand-guidelines` | Art PNG/PDF, generative p5.js, GIF, brand guide | anthropics |
| `image-generation`, `brand-assets`, `excalidraw-diagrams`, `generating-video-clips`, `deck-to-video` | Image gen, brand asset pipeline, Excalidraw, video | shaharsha |
| `nano-image-generator` | Generate gambar via Gemini + referensi style | lxfater |
| `asset-set`, `generate-image`, `edit-image` | Set aset konsisten + gen/edit (butuh `codex-imagegen` CLI) | sateezg |

### `languages/` — Bahasa Pemrograman (59 skill)

| Bahasa | Skill |
|---|---|
| Python | `python-pro`, `modern-python` (ToB review) |
| JavaScript/TS | `javascript-pro`, `typescript-pro`, `nodejs`, `frontend` |
| Go | `golang-pro`, `go` |
| Rust | `rust-engineer`, `rust`, `rust-review` (ToB) |
| Java/Kotlin | `java-architect`, `kotlin-specialist` |
| C/C++ | `cpp-pro`, `modern-cpp`, `c-review` |
| Swift/Mobile | `swift-expert`, `mobile` |
| **`dotnet/` (41)** | Suite .NET Aaronontheweb (C# standards, EF Core, Aspire, Akka.NET, testing, performance) + 5 agent + `csharp-developer`, `dotnet-core-expert` |

### `frameworks/` (18 skill, Jeffallan)

`django-expert`, `fastapi-expert`, `rails-expert`, `spring-boot-engineer`, `nestjs-expert`, `nextjs-developer`, `react-expert`, `vue-expert`, `vue-expert-js`, `angular-architect`, `flutter-expert`, `react-native-expert`, `wordpress-pro`, `graphql-architect`, `websocket-engineer`, `microservices-architect`, `architecture-designer`, `api-designer`

### `devops/` — Docker & Infra (8 skill)

| Skill | Fungsi |
|---|---|
| `docker-development` | Dockerfile optimize/compose/security audit |
| `docker-expert`, `docker-compose` | Docker & compose patterns |
| `devops-engineer`, `kubernetes-specialist`, `terraform-engineer`, `sre-engineer`, `monitoring-expert` | DevOps, K8s, IaC, SRE, observability |

### `sdlc/` — Dokumentasi Software & Diagram (11 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `documentation-specialist` ⭐ | Suite dokumentasi software lengkap (77 file): **SRS, PRD, SDD/DESIGN_DOC.md, OpenAPI, user manual, tutorial, runbook** — greenfield dari template atau reverse-engineer dari kode; diagram Mermaid; audit doc; konversi MD→DOCX→PDF | SpillwaveSolutions |
| `design-doc-mermaid` | Diagram Mermaid dari teks/kode: **flowchart, sequence, class, ER, state, C4, architecture** + script render PNG/SVG untuk Confluence/Word | SpillwaveSolutions |
| `mermaid-diagrams` | Referensi sintaks Mermaid komprehensif (semua tipe diagram) | softaworks/agent-toolkit |
| `c4-architecture` | Dokumentasi arsitektur model C4 (context→container→component→code) | agent-toolkit |
| `database-schema-designer` | **Desain schema database**: SQL & NoSQL, normalisasi, indexing, relasi | agent-toolkit |
| `problem-based-srs` | Metodologi SRS berbasis masalah (traceability problem→requirement, Gorski & Stadzisz) | rafaelgorski |
| `requirements-clarity` | Klarifikasi requirement ambigu sebelum desain | agent-toolkit |
| `frontend-to-backend-requirements` | Dokumentasi kebutuhan data frontend → backend | agent-toolkit |
| `backend-to-frontend-handoff-docs` | Handoff doc API backend → frontend | agent-toolkit |
| `draw-io` | Diagram `.drawio`: edit XML, konversi PNG, layout | agent-toolkit |
| `qa-test-planner` | Test plan, test case, regression suite, bug report | agent-toolkit |

### `email/` — Email Development (6 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `email-dev` | Provider-agnostic: pilih provider (SES/Postmark/Mailgun/Resend/SMTP), SPF+DKIM+DMARC, deliverability, queue+retry, template rules, Mailpit testing, bounce handling, keamanan — custom untuk stack PHP/Laravel/CI3/Node | custom |
| `postmark-send-email` | Kirim via Postmark: single, batch (500), template, bulk, attachment, message stream | ActiveCampaign resmi (MIT) |
| `postmark-templates` | Template server-side Postmark | resmi |
| `postmark-webhooks` | Webhook delivery/bounce/open tracking | resmi |
| `postmark-inbound` | Parse inbound email | resmi |
| `postmark-email-best-practices` | Deliverability & praktik Postmark | resmi |

### `data/` — Data Analyst & Data Science (15 skill)

| Skill | Fungsi | Sumber |
|---|---|---|
| `data-analyst` | Analyst core: pandas, validasi data, visualisasi, Jupyter | Mindrally (268-skill pack) |
| `analytics-data-analysis` | Pipeline EDA: load→clean→explore→visualize→validate→document | Mindrally |
| `data-analysis-jupyter`, `data-jupyter-python` | Workflow Jupyter: notebook rapi, reproducible | Mindrally |
| `scientific-data-analysis` | Analisis statistik ketat: uji asumsi, effect size, publikasi | itallstartedwithaidea |
| `pandas-best-practices`, `numpy-best-practices`, `matplotlib-best-practices` | Library-specific best practice | Mindrally |
| `scikit-learn-best-practices`, `scipy-best-practices`, `automl-hyperparameter-optimization` | ML & tuning | Mindrally |
| `sql-best-practices` | SQL untuk analisis | Mindrally |
| `snowflake-data-engineering` | Data warehouse/pipeline Snowflake | Mindrally |
| `dashboard-builder` | Dashboard data dari requirements | defuj |
| `data-scraper-agent` | Scraping data web/API | defuj |

### `databases/` (3) · `ai-ml/` (6)

- `databases/`: `sql-pro`, `postgres-pro`, `database-optimizer`
- `ai-ml/`: `pandas-pro`, `ml-pipeline`, `spark-engineer`, `rag-architect`, `fine-tuning-expert`, `prompt-engineer`

### `server/` — SSH/FTP/Deploy (4)

| Skill | Fungsi |
|---|---|
| `ssh-skill` | SSH/SCP/SFTP: remote exec, upload/download, transfer, tunnel, bastion/ProxyJump, cluster |
| `deploy-ssh` | Deploy web app via SSH (Node/Vue/Python, PM2/Nginx) |
| `ftp-deployer` | Deploy via FTP (artisan `ftp-deployer --format=agent`) — cocok stack Laravel |
| `vscode-sftp-config` | SFTP deploy static site + Nginx config |

### `powershell/` — Windows CLI (4)

| Skill | Fungsi |
|---|---|
| `powershell-windows-cli` | PowerShell 7/5.1 + CMD lengkap: pitfalls, safety, references/scripts |
| `powershell-safe-invocation` | Invokasi program native aman (`& $exe @argList`, quoting, exit code) |
| `powershell-windows` | Pola & pitfalls PS (operator, unicode, null check, error handling) |
| `powershell-reliable` | Eksekusi perintah reliable (chaining, encoding, continuity) |

### `superpowers/` — Metodologi Kerja Agent (15 skill, obra — 313k★, MIT)

Skill *proses* yang menaikkan kualitas output coding (dipakai **bersama** skill domain):

| Skill | Fungsi |
|---|---|
| `brainstorming` | Klarifikasi & refine ide kabur SEBELUM coding |
| `writing-plans`, `executing-plans` | Plan implementasi → eksekusi bertahap + checkpoint |
| `test-driven-development` | TDD ketat red-green-refactor |
| `systematic-debugging` | Wajib root-cause, larangan coba-coba fix |
| `verification-before-completion` | Verifikasi dulu sebelum klaim selesai |
| `dispatching-parallel-agents`, `subagent-driven-development` | Kerja paralel + orkestrasi subagent |
| `requesting-code-review`, `receiving-code-review` | Loop code review antar-agent |
| `using-git-worktrees`, `finishing-a-development-branch` | Worktree isolation + workflow merge/PR |
| `writing-skills` | Menulis SKILL.md baru berkualitas |
| `using-superpowers`, `diagnosing-superpowers` | Meta: cara pakai + self-check |

### Update skill lama

- `laravel/` + `laravel-specialist` → 13 · `php/` + `php-pro` (Jeffallan, pola 8.3+) + `php-versions` (custom: matrix fitur 7.4→8.5, deprecation traps, pola per versi target) → 8
- `workflow/` +9 Jeffallan: `code-reviewer`, `debugging-wizard`, `test-master`, `legacy-modernizer`, `code-documenter`, `playwright-expert`, `mcp-developer`, `cli-developer`, `chaos-engineer` → 17
- `workflow/` +2 custom: `concise-output` (kontrak output hemat token: answer-first, diff-only, tanpa narasi/restating) + `tool-use-safety` (guardrail operasi destruktif/irreversibel ke DB/API/server/MCP — konfirmasi eksplisit per operasi, verify-first read-only, blast radius terukur) → 19

## Catatan Penting

- **Dependensi opsional**: `webapp-testing` & `browser-testing` butuh Playwright terinstall. `pest-testing-conventions` menyinggung tool `search-docs` (Laravel Boost MCP) — opsional, skill tetap berguna tanpanya. Skill trading umumnya butuh Python (`pandas`, `vectorbt`, `ccxt`, `yfinance`, dll) — cek `SKILL.md`/README tiap skill. `vizier` butuh MCP server Scout & Valet. `crypto-futures-desk` butuh `uv sync` + Python env. `gold-futures-assistant` mengacu path `G:/trading-helper/` milik author asli — sesuaikan bila dipakai.
- **Skill Binance** (`trading/binance/`): butuh `binance-cli` + Node.js 22+. Set env `BINANCE_API_KEY`/`BINANCE_SECRET_KEY`. **Wajib**: batasi API key hanya untuk permission yang dibutuhkan (spot saja, withdrawal OFF) dan whitelist IP — lihat `references/auth.md`.
- **`agents/laravel-simplifier.md`** bukan skill, melainkan definisi agent dari repo resmi Laravel. Tempelkan isinya sebagai instruksi, atau daftarkan sebagai custom subagent profile.
- **Konflik nama**: saat meng-copy banyak skill ke satu folder `skills/`, pastikan nama folder unik (nama folder = ID skill).
- **Update**: skill diambil dari repo sumber per November 2026; cek repo aslinya untuk versi terbaru.
- **Cek update upstream**: jalankan `.\check-updates.ps1` (butuh `gh auth login`) — membandingkan baseline di `skill-sources.json` dengan HEAD terbaru 46 repo sumber. Setelah refresh skill, jalankan `.\check-updates.ps1 -Baseline` untuk menyimpan snapshot baru.

## Sumber & Kredit

- [laravel/agent-skills](https://github.com/laravel/agent-skills) — koleksi resmi Laravel
- [anthropics/skills](https://github.com/anthropics/skills) — skill referensi Anthropic (Apache 2.0 / source-available)
- [ceilidhboy/skills](https://github.com/ceilidhboy/skills) — konvensi Laravel/PHP
- [peterfox/agent-skills](https://github.com/peterfox/agent-skills) — workflow PHP (MIT)
- [enlivenapp/Codeigniter4-App-and-API-Skills-for-Claude-Code](https://github.com/enlivenapp/Codeigniter4-App-and-API-Skills-for-Claude-Code) — CI4 + Shield
- [yasserstudio/codeigniter-skills](https://github.com/yasserstudio/codeigniter-skills) — CI3+CI4 (MIT)
- [planetscale/database-skills](https://github.com/planetscale/database-skills) — skill database (MIT)
- [mintuz/skills](https://github.com/mintuz/skills) — skill web & workflow
- [vurakit/agentup](https://github.com/vurakit/agentup) — php-pro-max
- [agiprolabs/claude-trading-skills](https://github.com/agiprolabs/claude-trading-skills) — 68 skill trading/DeFi/quant (MIT)
- [marketcalls/vectorbt-backtesting-skills](https://github.com/marketcalls/vectorbt-backtesting-skills) — backtest VectorBT multi-market
- [rgg81/crypto-trade-claude-code](https://github.com/rgg81/crypto-trade-claude-code) — Operation TEMPEST trading desk
- [pedrobraiti/vizier-trading-skill](https://github.com/pedrobraiti/vizier-trading-skill) — trading brain IBKR + CCXT
- [0xrikt/crypto-skills](https://github.com/0xrikt/crypto-skills) — crypto-backtest & trading advisor
- [WilliamYi951208/trading-assistant](https://github.com/WilliamYi951208/trading-assistant) — gold futures intraday assistant
- [binance/binance-skills-hub](https://github.com/binance/binance-skills-hub) — skill resmi Binance CEX + Web3 (MIT)
- [kjmagnan1s/anti-slop](https://github.com/kjmagnan1s/anti-slop) — de-slop & AI-tell detection (MIT)
- [hannsxpeter/humanizer](https://github.com/hannsxpeter/humanizer) — humanize prosa AI (MIT)
- [miqdadbadjuber/anti-slop](https://github.com/miqdadbadjuber/anti-slop) — filter output coding agent: UI, kode, copywriting (MIT, 8,4k★)
- [morluto/rea](https://github.com/morluto/rea) — reverse engineer anything with agents (MIT)
- [hassan-algo/open-sesame](https://github.com/hassan-algo/open-sesame) — web+net pentest OWASP/PTES (MIT)
- [quang-ute/kali-pentest](https://github.com/quang-ute/kali-pentest) — Kali 224-tool pentest skill
- [hypnguyen1209/offensive-claude](https://github.com/hypnguyen1209/offensive-claude) — offensive security kill-chain suite
- [45ck/pentest-security-testing-skills](https://github.com/45ck/pentest-security-testing-skills) — pentest methodology pack
- [trailofbits/skills](https://github.com/trailofbits/skills) — security audit & language review (ToB)
- [Aaronontheweb/dotnet-skills](https://github.com/Aaronontheweb/dotnet-skills) — 30+ skill .NET + agents
- [Jeffallan/claude-skills](https://github.com/Jeffallan/claude-skills) — 65 skill lintas bahasa/framework/devops (11,5k★)
- [obra/superpowers](https://github.com/obra/superpowers) — metodologi kerja agent: brainstorming, TDD, debugging, review, subagent (313k★, MIT)
- [ActiveCampaign/postmark-skills](https://github.com/ActiveCampaign/postmark-skills) — skill email resmi Postmark (MIT) · [defuj/opencode-agent-kit](https://github.com/defuj/opencode-agent-kit) — ci3-rest-api & koleksi 200+ skill
- [SpillwaveSolutions/document-specialist-skill](https://github.com/SpillwaveSolutions/document-specialist-skill) + [design-doc-mermaid](https://github.com/SpillwaveSolutions/design-doc-mermaid) — dokumentasi software SRS/SDD/OpenAPI + diagram Mermaid
- [rafaelgorski/problem-based-srs](https://github.com/rafaelgorski/problem-based-srs) — SRS problem-based (MIT) · [softaworks/agent-toolkit](https://github.com/softaworks/agent-toolkit) — mermaid, C4, schema DB, requirements, QA plan, draw.io
- [Mindrally/skills](https://github.com/Mindrally/skills) — 268-skill pack (data analyst, pandas, viz, SQL) · [itallstartedwithaidea/agent-skills](https://github.com/itallstartedwithaidea/agent-skills) — scientific data analysis
- [badseal/ssh-skill](https://github.com/badseal/ssh-skill) · [aiyanjiu-git/claude-deploy-skill](https://github.com/aiyanjiu-git/claude-deploy-skill) · [inja-online/ftp-deployer](https://github.com/inja-online/ftp-deployer)
- [UncertaintyDeterminesYou4ndMe/powershell-windows-cli-agent-skill](https://github.com/UncertaintyDeterminesYou4ndMe/powershell-windows-cli-agent-skill) · [Misaka-Mikoto-Tech/agent-skills](https://github.com/Misaka-Mikoto-Tech/agent-skills)
- [MohamedAbdallah-14/prompt-to-asset](https://github.com/MohamedAbdallah-14/prompt-to-asset) · [shaharsha/claude-skills](https://github.com/shaharsha/claude-skills) · [lxfater/nano-image-generator-skill](https://github.com/lxfater/nano-image-generator-skill) · [sateezg/codex-bridge](https://github.com/sateezg/codex-bridge) · [alirezarezvani/claude-skills](https://github.com/alirezarezvani/claude-skills)
