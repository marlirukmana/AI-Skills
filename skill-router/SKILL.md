---
name: skill-router
description: >-
  Router ke perpustakaan 380 skill (Laravel, CodeIgniter, PHP, MySQL, UI/UX, testing,
  workflow, trading, Binance, dokumen Office, anti-slop, pentest/security-audit,
  reverse engineering, image/icon maker, SSH/FTP/PowerShell, Docker/DevOps, semua
  bahasa: Python/JS/TS/Go/Rust/Java/C#/C++/.NET, framework: React/Vue/Angular/Next/
  Django/FastAPI, AI/ML, email, dokumentasi software SDLC: SRS/PRD/diagram Mermaid/
  ERD/flowchart/database-design, data analyst: EDA/pandas/viz/jupyter/SQL/dashboard,
  metodologi superpowers: brainstorming/planning/TDD/
  debugging/code-review/subagent). WAJIB dipakai di awal setiap task untuk memilih
  skill yang paling cocok sebelum mulai coding/analisis/menulis. Triggers: any task —
  web dev, MySQL, UI, testing, refactor, crypto/Binance/bot, Office docs, slop,
  pentest, audit, SSH/FTP deploy, PowerShell, Dockerfile, K8s, bahasa apapun,
  icon/logo, fitur besar, debug, plan, email, dokumentasi SRS/ERD/diagram,
  analisis data, EDA, visualisasi, dashboard, laporan data.
---

# Skill Router

Kamu punya akses ke perpustakaan skill di **`<ROOT>\`**. Tugasmu: pilih skill yang tepat untuk task user, lalu ikuti instruksi skill itu.

## Konfigurasi Lokasi Library (`<ROOT>`)

```
ROOT: D:\AI-Skills
```

`<ROOT>` adalah folder root perpustakaan skill. **Tentukan nilainya saat router dijalankan, dengan urutan:**

1. **Self-locating** → kalau file ini diload dari dalam library (path-nya berakhir `...\AI-Skills\skill-router\SKILL.md` — misalnya user attach manual dari lokasi manapun), pakai **parent folder file ini** sebagai `<ROOT>`.
2. **Env var `AI_SKILLS_ROOT`** → kalau diset DAN foldernya ada, pakai itu.
3. **`ROOT` di atas** → pakai kalau foldernya ada.
4. **Auto-detect** → kalau semua di atas gagal, cari folder bernama `AI-Skills` yang berisi `skill-router\SKILL.md` + `README.md` + `laravel\`:
   - Level root drive: `D:\AI-Skills`, `E:\AI-Skills`, `F:\AI-Skills`, `C:\Users\<user>\AI-Skills`
   - Satu level subfolder (glob `*\AI-Skills\skill-router\SKILL.md` di root tiap drive)
   - Lokasi umum: `Documents`, `Downloads`, `Repos`, `Projects`, `workspace`, `dev` — langsung di bawah home maupun root drive
5. **Tanya user** → kalau masih tidak ketemu, minta user sebutkan lokasi library, lalu lanjutkan dengan path itu (jangan berhenti).

> Pindah library? Opsi dari termudah: **attach manual** file ini dari lokasi barunya (langkah 1 langsung nemu) · pindah ke subfolder 1 level tetap auto-detect (langkah 4) · update env var `AI_SKILLS_ROOT` · atau edit **1 baris `ROOT` di atas**. Selama nama folder tetap `AI-Skills`, library tidak pernah hilang.

## Cara Kerja (lakukan berurutan)

0. **Resolve `<ROOT>`** sesuai urutan di atas, lalu gunakan untuk semua path di bawah.
1. **Klasifikasikan** task user ke satu kategori (lihat tabel routing di bawah).
2. **Pilih 1–3 skill paling relevan.** Jangan load semua — pilih yang sedekat mungkin dengan task.
3. **Load skill-nya** dengan urutan resolusi ini:
   - a. Jika skill terinstall di project → panggil `/nama-skill` atau baca `<project>/.devin/skills/<nama>/SKILL.md`
   - b. Jika tidak → `Read` file `<ROOT>\<kategori>\<nama-skill>\SKILL.md`
   - c. Jika skill punya folder `references/` atau `scripts/` → baca file referensi yang relevan **hanya saat dibutuhkan** (progressive disclosure).
4. **Ikuti instruksi skill tersebut** untuk menyelesaikan task.
5. Jika **tidak ada** skill yang cocok → kerjakan langsung tanpa skill (jangan dipaksakan).

## Routing Table

### Web Dev — Laravel (`<ROOT>\laravel\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Buat/edit route atau controller, resource API | `routing-and-controllers` |
| Tulis/debug test Pest (unit, feature, browser, arch) | `pest-testing-conventions` |
| TDD red-green-refactor di Laravel | `tdd-laravel` |
| Refactor fat controller → action class | `action-pattern` |
| Frontend Inertia.js v2 + React | `inertia-react-conventions` |
| DTO backend→frontend (spatie/laravel-data) | `spatie-data-transfer-objects` |
| Import `@/actions` / `@/routes` di frontend | `wayfinder-conventions` |
| Komponen reusable via composition | `component-composition-patterns` |
| Feature flag (Pennant), state machine, event sourcing | `laravel-advanced-concepts` |
| Upgrade starter kit resmi Laravel | `starter-kit-upgrade` |
| Deploy/manage app di Laravel Cloud | `deploying-to-cloud` |
| Konfigurasi monitoring Laravel Nightwatch | `configure-nightwatch` |
| Rapikan kode PHP/Laravel (PSR-12) tanpa ubah fungsi | `agents/laravel-simplifier.md` |

### Web Dev — CodeIgniter (`<ROOT>\codeigniter\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Project CI3 atau CI4 umum (controller, model, routing, DB, auth) | `codeigniter` (CI3: baca `references/ci3.md`) |
| REST API di CI3 (RestServer, JWT firebase/php-jwt, CRUD, validation) | `ci3-rest-api` |
| Core CI4: MVC, query builder, migration, filter, Spark | `ci4` |
| Bangun REST API di CI4 (envelope, versioning, rate limit, CORS) | `ci4-api` |
| Auth CI4: Shield (session, JWT, token, 2FA, permission) | `ci4-shield` |
| Plugin/module system CI4, namespace runtime, Registrars | `ci4-advanced` |
| Migrasi CI3 → CI4 | `codeigniter` (punya 30+ mapping) |

### PHP & MySQL (`<ROOT>\php\`, `<ROOT>\mysql\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Kode PHP umum — desain, build, review, fix, refactor | `php-pro-max` |
| PHP versi spesifik / fitur versi (7.4→8.5), legacy CI3/WordPress, upgrade versi | `php-versions` |
| Type safety: assert, PHPDoc shapes, PHPStan/Psalm level | `php-type-safety` |
| Upgrade paket/versi PHP via Composer | `composer-upgrade` |
| Cari paket PHP di Packagist | `packagist` |
| Bikin rule PHPStan / Rector kustom | `phpstan-developer` / `rector-developer` |
| Schema, index, query lambat, lock, migrasi MySQL/InnoDB | `mysql` (ada folder `references/` lengkap) |

### UI/UX (`<ROOT>\ui-ux\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Desain UI baru / redesign — arah estetika, tipografi, layout | `frontend-design` |
| Polish visual: hierarchy, spacing, warna (keputusan desain) | `web-design` |
| Styling dengan Tailwind / design token | `tailwind` |
| CSS maintainable (custom property, layout) | `css` |
| Tema untuk artifact (slide, doc, report) | `theme-factory` |
| CV/resume personal atau company profile — struktur, ATS, anti-generik, docx/web | `cv-profile-design` (+ `documents/docx` atau `documents/pdf` untuk output file) |
| HTML artifact multi-komponen (React, Tailwind, shadcn) | `web-artifacts-builder` |

### Testing & Refactor (`<ROOT>\testing\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Test web app lokal dengan Playwright | `webapp-testing` |
| Journey browser nyata / screenshot comparison | `browser-testing` |
| Test UI dengan DOM Testing Library | `frontend-testing` |
| TDD netral (bukan Laravel) | `tdd` |
| Refactor kode yang sudah hijau test-nya | `refactoring` |

### Workflow (`<ROOT>\workflow\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Fix bug di kode produksi | `bug-fix` |
| Troubleshooting umum | `troubleshooting` |
| Konvensi JS/TS | `javascript-typescript-conventions` |
| Task melanggar Single Responsibility | `single-task-responsibility` |
| Komentar code-smell → refactor | `refactor-comments-that-are-code-smells` |
| Upgrade paket npm/yarn/pnpm | `npm-upgrade` |
| Tulis commit message konvensional | `commit-messages` |
| Bikin skill baru | `skill-creator` |
| Review kode, debugging kompleks, testing, dokumentasi | `code-reviewer`, `debugging-wizard`, `test-master`, `code-documenter` |
| Modernisasi kode lama | `legacy-modernizer` |
| Playwright expert, MCP server dev, CLI tool dev, chaos engineering | `playwright-expert`, `mcp-developer`, `cli-developer`, `chaos-engineer` |
| Jawaban hemat token/padat/ringkas, output diff-only, anti-verbose | `concise-output` |
| Operasi berisiko ke DB/API/server/MCP — konfirmasi sebelum DELETE/DROP/rm/deploy/kirim | `tool-use-safety` |

### Bahasa & Framework (`<ROOT>\languages\`, `frameworks\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Python (type-safe, pytest, ruff) | `languages/python-pro` |
| Python review (security/quality, ToB) | `languages/modern-python` |
| JavaScript | `languages/javascript-pro` |
| TypeScript | `languages/typescript-pro` |
| Node.js backend | `languages/nodejs` |
| Frontend JS umum | `languages/frontend` |
| Go | `languages/golang-pro` atau `languages/go` |
| Rust | `languages/rust-engineer`, `languages/rust` (review: `rust-review`) |
| Java | `languages/java-architect` |
| Kotlin | `languages/kotlin-specialist` |
| C / C++ | `languages/cpp-pro`, `languages/modern-cpp`, `languages/c-review` |
| Swift / mobile app | `languages/swift-expert`, `languages/mobile` |
| **C# / .NET apapun** | `languages/dotnet/` — 41 skill (standards, EF Core, Aspire, Akka, testing); cepat: `languages/dotnet/csharp-developer`, `languages/dotnet/dotnet-core-expert` |
| Django / FastAPI / Rails / Spring Boot | `frameworks/<nama>-expert` / `spring-boot-engineer` |
| React / Next.js / NestJS | `frameworks/react-expert`, `nextjs-developer`, `nestjs-expert` |
| Vue / Angular | `frameworks/vue-expert`(-`js`), `angular-architect` |
| Flutter / React Native | `frameworks/flutter-expert`, `react-native-expert` |
| WordPress | `frameworks/wordpress-pro` |
| Arsitektur: API design, GraphQL, WebSocket, microservices | `frameworks/api-designer`, `graphql-architect`, `websocket-engineer`, `microservices-architect`, `architecture-designer` |

### DevOps, Docker & Server (`<ROOT>\devops\`, `server\`, `powershell\`, `databases\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Dockerfile: buat/optimize/audit | `devops/docker-development`, `devops/docker-expert` |
| docker-compose.yml | `devops/docker-compose` |
| Kubernetes, Terraform/IaC, SRE, monitoring | `devops/kubernetes-specialist`, `terraform-engineer`, `sre-engineer`, `monitoring-expert` |
| DevOps/CI-CD umum | `devops/devops-engineer` |
| **SSH**: remote exec, SCP/SFTP upload/download, tunnel, bastion, cluster | `server/ssh-skill` |
| Deploy web app via SSH (PM2/Nginx) | `server/deploy-ssh` |
| Deploy via FTP / SFTP + Nginx config | `server/ftp-deployer`, `server/vscode-sftp-config` |
| **PowerShell** (Windows): scripting, pitfall, quoting, invoke native exe | `powershell/powershell-windows-cli` + `powershell-safe-invocation` (+`powershell-windows`, `powershell-reliable`) |
| SQL umum, PostgreSQL, optimasi DB | `databases/sql-pro`, `postgres-pro`, `database-optimizer` |
| Data/ML: pandas, pipeline ML, Spark, RAG, fine-tune, prompt | `ai-ml/<nama>` |

### Security — Pentest & Audit (`<ROOT>\security\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Reverse engineer binary/APK/firmware/Electron/.NET/Java — decompile, bandingkan versi, rekonstruksi fitur | `reverse-engineer-anything` (butuh REA engine/MCP — `rea setup`; untuk repo source biasa JANGAN pakai ini) |
| **Pentest web app** (OWASP WSTG end-to-end) | `security/open-sesame/web-pentest` |
| **Pentest jaringan/infra/AD/VPS** (PTES) | `security/open-sesame/net-pentest` |
| Pentest dengan tool Kali (224 tool, playbook) | `security/kali-pentest` |
| Tahap spesifik kill-chain: recon, vuln, exploit, privesc, AD, cloud, container, mobile, wireless, malware analysis | `security/offensive/<nama>` (18 skill) |
| Metodologi PT: scope check, attack-surface map, WSTG checklist, report/remediation | `security/pt-methodology/<nama>` (11 skill) |
| **Audit kode defensif**: review keamanan, insecure default, semgrep/codeql rule, triage SAST, supply chain, regression hunt | `security/audit/<nama>` (24 skill, ToB) |
| Security review cepat / secure coding guardian | `security/audit/security-reviewer`, `secure-code-guardian` |

> ⚠️ Pentest: konfirmasi scope+otorisasi dulu (`authorized-scope-checker`). Audit defensif: aman dipakai kapan saja di kode sendiri. Reverse engineering: hanya software yang user miliki/berhak analisis (audit, research, CTF, interop).

### Dokumentasi Software & Diagram SDLC (`<ROOT>\sdlc\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| **Dokumen software lengkap**: SRS, PRD, SDD/DESIGN_DOC, OpenAPI, user manual, runbook — dari template (greenfield) atau reverse-engineer dari kode | `sdlc/documentation-specialist` (77 file: template + panduan per tipe dok) |
| **User guide / manual app**, how-to, getting started, KB article | `sdlc/documentation-specialist` (baca `references/workflows/user-docs-workflow.md` + template `user-manual.md`; output Word → `documents/docx`) |
| Flowchart, sequence, class, **ER diagram**, state, C4, architecture — Mermaid dari teks/kode | `sdlc/design-doc-mermaid` atau `sdlc/mermaid-diagrams` |
| Diagram `.drawio` (edit XML, PNG, layout) | `sdlc/draw-io` |
| Arsitektur C4 (context→container→component) | `sdlc/c4-architecture` |
| **Desain database**: schema SQL/NoSQL, normalisasi, indexing | `sdlc/database-schema-designer` |
| Requirements masih ambigu — klarifikasi sebelum desain | `sdlc/requirements-clarity` |
| SRS metodologi problem-based (traceability problem→requirement) | `sdlc/problem-based-srs` |
| Handoff doc frontend↔backend (API contract, data needs) | `sdlc/frontend-to-backend-requirements`, `backend-to-frontend-handoff-docs` |
| Test plan, test case, regression suite, bug report QA | `sdlc/qa-test-planner` |

> Output diagram default **Mermaid** (render di GitHub/IDE). Untuk Confluence/Word → render PNG/SVG dulu (lihat panduan di `design-doc-mermaid`).

### Email (`<ROOT>\email\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Fitur email di app (reset password, nota, notifikasi, welcome) — PHP/Laravel/CI3/Node | `email-dev` |
| Email masuk spam / setup SPF, DKIM, DMARC / pilih provider | `email-dev` |
| Postmark: kirim (single/batch/template), inbound parse, webhook, best practice | `postmark-send-email`, `postmark-inbound`, `postmark-webhooks`, `postmark-templates`, `postmark-email-best-practices` |
| Template HTML email kompleks (table layout, MJML) | `email-dev` + `languages/dotnet/mjml-email-templates` |
| Copy/tone email natural anti-template | `writing/writing-for-humans` + `writing/anti-slop` |

### Images & Asset Maker (`<ROOT>\images\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Logo, app icon (iOS/Android/PWA), favicon, OG image | `logo`, `app-icon`, `favicon`, `og-image` |
| Ilustrasi, SVG authoring, vectorize raster→SVG, transparent bg | `illustration`, `svg-authoring`, `vectorize`, `transparent-bg` |
| Konsistensi brand, brand guidelines | `brand-consistency`, `brand-guidelines` |
| Generate gambar AI (prompt dialect, canvas art, Gemini) | `t2i-prompt-dialect`, `canvas-design`, `image-generation`, `nano-image-generator` |
| Diagram Excalidraw, GIF, video clip | `excalidraw-diagrams`, `slack-gif-creator`, `generating-video-clips` |
| UI mockup prompt, enhance/validasi aset | `ui-mockup-prompt`, `asset-enhancer`, `asset-validation-debug` |

### Metodologi Kerja — Superpowers (`<ROOT>\superpowers\`)

Skill *proses* (cara agent bekerja), bukan domain. Load **bersama skill domain** yang cocok — misal `brainstorming` sebelum coding fitur, `verification-before-completion` sebelum klaim selesai.

| Kalau task-nya... | Pakai skill |
|---|---|
| Ide fitur masih kabur — user bilang "buatkan X" tanpa detail | `brainstorming` (klarifikasi dulu, JANGAN langsung coding) |
| Implementasi multi-step besar | `writing-plans` → `executing-plans` (plan → eksekusi bertahap + checkpoint) |
| TDD disiplin red-green-refactor (netral framework) | `test-driven-development` |
| Bug/error yang sulit — WAJIB root-cause, bukan coba-coba | `systematic-debugging` |
| Sebelum klaim "selesai"/"done" | `verification-before-completion` |
| Kerja paralel task independen / orchestrasi subagent | `dispatching-parallel-agents`, `subagent-driven-development` |
| Review kode antar-agent | `requesting-code-review`, `receiving-code-review` |
| Kerja di branch isolated (worktree) / selesaikan dev branch | `using-git-worktrees`, `finishing-a-development-branch` |
| Bikin SKILL.md baru berkualitas | `writing-skills` |
| Meta: cara pakai framework superpowers / cek skill gagal jalan | `using-superpowers`, `diagnosing-superpowers` |

> `executing-plans` & `subagent-driven-development` saling memanggil via path relatif — keduanya sudah terinstall bersama.

### Data Analyst & Data Science (`<ROOT>\data\`, `<ROOT>\ai-ml\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| **EDA / analisis dataset** (inspect, clean, explore, insight) | `data/data-analyst`, `data/analytics-data-analysis` |
| Analisis di Jupyter notebook | `data/data-analysis-jupyter`, `data/data-jupyter-python` |
| Analisis statistik ketat (uji hipotesis, effect size, reproducible) | `data/scientific-data-analysis` |
| pandas / numpy / matplotlib best practice | `data/pandas-best-practices`, `data/numpy-best-practices`, `data/matplotlib-best-practices` |
| scikit-learn / scipy / AutoML tuning | `data/scikit-learn-best-practices`, `data/scipy-best-practices`, `data/automl-hyperparameter-optimization` |
| SQL untuk analisis | `data/sql-best-practices` (+ `databases/sql-pro`) |
| Data warehouse Snowflake / pipeline | `data/snowflake-data-engineering` |
| Dashboard / visualisasi data dari requirements | `data/dashboard-builder` |
| Scraping data dari web/API | `data/data-scraper-agent` |
| Pipeline ML, RAG, fine-tune, pandas lanjutan, spark, prompt | `ai-ml/<nama>` |

> Analisis pasar/crypto khusus → tetap ke `trading/` (67 skill: indikator, backtest, risk, on-chain).

### Trading — Analisis & Strategi (`<ROOT>\trading\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Indikator teknikal (RSI, MACD, dst) | `analysis/pandas-ta`, `analysis/ta-lib`, `analysis/custom-indicators` |
| Regime, volatilitas, kointegrasi, korelasi, mean reversion, sentimen, microstructure | `analysis/<nama>` (11 skill di folder ini) |
| Backtest strategi (vectorbt/backtrader), validasi walk-forward | `backtesting/vectorbt`, `backtesting/backtrader`, `backtesting/strategy-framework`, `backtesting/walk-forward-validation` |
| Backtest VectorBT multi-market (India/US/Crypto): backtest, optimize, compare, stats | `backtesting/vbt-backtest`, `vbt-optimize`, `vbt-strategy-compare`, `vbt-quick-stats`, `vbt-setup`, `vectorbt-expert` |
| Manajemen risiko, sizing posisi, portofolio, Kelly | `risk/risk-management`, `risk/position-sizing`, `risk/portfolio-analytics`, `risk/kelly-criterion` |
| Eksekusi DEX, slippage, copy-trading, exit strategy | `execution/<nama>` |
| Data pasar: CoinGecko, DexScreener, DeFiLlama, OHLCV, chart, jurnal | `market-data/<nama>` |
| On-chain/DeFi: wallet profiling, whale, LP math, IL, yield, tokenomics, MEV | `onchain-defi/<nama>` |
| ML untuk sinyal/eksekusi | `ml/signal-classification`, `ml/feature-engineering`, `ml/rl-execution` |
| Options pricing, fixed income | `quant/<nama>` |
| Prediction market (Polymarket/Kalshi) | `prediction/<nama>` |

### Trading — Binance & Bot (`<ROOT>\trading\binance\`, `<ROOT>\trading-bots\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| **Spot/futures/convert/margin di Binance via `binance-cli`** | `binance` (resmi; baca `references/auth.md` + `references/spot.md` dulu) |
| Trading P2P Binance | `p2p` |
| Wallet Web3: swap, DEX order, balance | `binance-agentic-wallet` |
| Sinyal smart-money / ranking pasar / leaderboard trader | `binance-trading-signal`, `trading-signal`, `crypto-market-rank`, `binance-leaderboard` |
| Copy-trading on-chain, tracking wallet | `binance-onchain-copy-trader`, `binance-wallet-tracker` |
| Riset token / deteksi scam / cek holdings wallet | `query-token-info`, `query-token-audit`, `query-address-info` |
| Feed meme launchpad | `meme-rush` |
| Konten edukasi Binance | `academy-skill` |
| **Bot desk futures Binance** multi-agent (paper default) | `trading-bots/crypto-futures-desk` |
| **Bot brain** saham/ETF (IBKR) + crypto spot (CCXT) — butuh MCP Scout/Valet | `trading-bots/vizier` |
| Ide bahasa natural → backtest crypto spot + report | `trading-bots/crypto-backtest` |
| "Should I trade/long/short?" — advisor crypto | `trading-bots/crypto-trading-advisor` |
| Intraday gold futures (Al Brooks PA + SMC + Order Flow + VP) | `trading-bots/gold-futures-assistant` |

### Dokumen Office (`<ROOT>\documents\`) — resmi Anthropic

| Kalau task-nya... | Pakai skill |
|---|---|
| Buat/edit/analisis Word (.docx) | `docx` |
| Buat/edit/analisis Excel (.xlsx), formula, data | `xlsx` |
| Buat/edit/analisis PowerPoint (.pptx), presentasi | `pptx` |
| Ekstrak teks, buat PDF, isi form PDF | `pdf` |
| Edit dokumen kolaboratif / co-authoring | `doc-coauthoring` |

### Writing / Anti-Slop (`<ROOT>\writing\`)

| Kalau task-nya... | Pakai skill |
|---|---|
| Tulisan terasa "AI banget"/generic → de-slop, detect, rewrite | `anti-slop` (mode rewrite/detect/ingest) |
| Humanize prosa, cocokkan voice penulis asli | `humanizer` |
| Parafrase/rewrite jadi kata-kata sendiri | `in-your-own-words` |
| Menulis untuk pembaca manusia (natural, bukan korporat) | `writing-for-humans` |
| Menulis dokumen/AGENTS.md untuk agent AI | `writing-for-agents` |

### Anti-Slop untuk Output Coding (`<ROOT>\anti-slop\`) — suite miqdadbadjuber

Beda dengan `writing/anti-slop` (bersihkan **teks**): suite ini **filter saat agent menghasilkan** UI/kode/copy — cegah output generik sejak awal. `antislop` (core) selalu diload bersama skill spesifiknya.

| Kalau task-nya... | Pakai skill |
|---|---|
| Filter umum anti-slop (selalu load saat coding) | `antislop` |
| Rapatkan komentar kode ala AI, jaga yang bernilai | `antislop-code` |
| Copy produk: headline, tone, CTA anti-generik | `antislop-copywriting` |
| Aksesibilitas: kontras, keyboard, focus, affordance | `antislop-human` |
| Layout responsif mobile→desktop | `antislop-layoutmobile` |
| UI visual: warna, komponen, motion, perf | `antislop-ui` |

> **Anti-slop + dokumen**: kalau user minta buat dokumen Word/PPT yang "nggak kelihatan buatan AI" → gabungkan `docx`/`pptx` + `writing/anti-slop`.
> **Anti-slop + UI**: kalau user minta UI yang nggak generik → `ui-ux/frontend-design` + `anti-slop/antislop` + `anti-slop/antislop-ui`.

## Resep Kombinasi (task umum → paket skill)

| Task | Pakai kombinasi |
|---|---|
| Fitur Laravel baru end-to-end | `routing-and-controllers` + `action-pattern` + `pest-testing-conventions` |
| REST API CI4 dengan auth | `ci4-api` + `ci4-shield` |
| Optimasi query lambat | `mysql` + (framework: `routing-and-controllers`/`ci4`) |
| Halaman/UI baru | `frontend-design` + `tailwind` (atau `css`) |
| Strategi trading baru → validasi | `trading/analysis/pandas-ta` + `trading/backtesting/vectorbt` + `trading/risk/risk-management` |
| Bot Binance spot dari nol | `trading/binance/binance` + `trading-bots/crypto-backtest` + `trading/risk/position-sizing` |
| Dockerize app Laravel/Node/dll | `devops/docker-development` + skill bahasa terkait |
| Deploy ke VPS via SSH | `server/ssh-skill` + `server/deploy-ssh` (+ `devops/docker-development` jika pakai container) |
| Fullstack feature (React + API + DB) | `frameworks/react-expert` + `frameworks/api-designer` + `databases/sql-pro` |
| Pentest VPS/web app sendiri | `security/pt-methodology/authorized-scope-checker` + `open-sesame/net-pentest` (atau `web-pentest`) |
| Bikin icon set app | `images/logo` + `images/app-icon` + `images/brand-consistency` |
| CV atau company profile profesional | `cv-profile-design` + `documents/docx` (atau `documents/pdf`) + `writing/anti-slop` untuk polish teks |
| Fitur besar dari ide kabur | `superpowers/brainstorming` → `writing-plans` → `executing-plans` + `test-driven-development` + skill domain |
| Bug bandel yang gagal diperbaiki | `superpowers/systematic-debugging` + skill domain |
| Task besar bisa dipecah paralel | `superpowers/subagent-driven-development` + `dispatching-parallel-agents` |

## Guardrail Keamanan (selalu aktif)

- **Trading uang nyata**: default selalu paper/testnet. Skill Binance/TEMPEST/vizier bisa eksekusi order nyata — minta konfirmasi eksplisit user sebelum order live; tidak ada skill yang menjamin profit.
- **API key**: jangan pernah tulis key/secret ke kode atau file ter-commit. Ingatkan user: withdrawal OFF + whitelist IP untuk key Binance.
- **Pentest/security**: hanya pada sistem milik user/yang diotorisasi. Skill `security/offensive/` & `open-sesame/` wajib konfirmasi scope dulu; audit defensif (`security/audit/`) aman dipakai kapan saja.
- **SSH/FTP**: jangan expose private key/kredensial; prefer key auth daripada password.
- **Operasi destruktif/irreversibel** (DELETE/DROP/TRUNCATE, rm -rf, force-push, deploy, kirim email/payment, panggil MCP tool asing): load `workflow/tool-use-safety` — wajib konfirmasi eksplisit per operasi + verifikasi read-only dulu (blast radius terukur).
- **Path**: semua path di atas relatif ke `<ROOT>` (resolve sesuai urutan di bagian Konfigurasi). Jika file tidak ditemukan, cari dengan glob `**/SKILL.md` di folder library atau di `.devin/skills/` project.
