# AGENTS.md — Konvensi Repo AI-Skills

## Preferensi user

- **Setelah commit, langsung push ke `origin main`** — user selalu ingin perubahan terpublish tanpa perlu konfirmasi ulang tiap kali.
- Bahasa komunikasi dengan user: Indonesia.

## Konvensi library

- Isi skill (`SKILL.md`) ditulis dalam **bahasa Inggris** (mengikuti sumber upstream); `README.md` dan `skill-router/SKILL.md` dalam **bahasa Indonesia**.
- Skill custom buatan sendiri diberi sumber `custom` di tabel README.
- Skill disiplin (proses/larangan) mengikuti form superpowers: iron law + rationalization table + red flags. Skill shaping (bentuk output) mengikuti form kontrak positif + exception sebagai conditional.

## Wajib saat menambah/mengubah skill

1. Update routing table di `skill-router/SKILL.md` + hitungan total skill di frontmatter-nya.
2. Update `README.md` (tabel kategori + hitungan total di baris 3).
3. **Sync copy router** — file `%APPDATA%\devin\skills\skill-router\SKILL.md` harus identik dengan `skill-router/SKILL.md` di repo (copy manual setelah edit):
   ```
   cp skill-router/SKILL.md "$APPDATA/devin/skills/skill-router/SKILL.md"
   ```
4. `skill-sources.json` hanya untuk skill dari upstream eksternal — skill custom tidak perlu dicatat di sana.

## Git

- Tidak ada git identity terkonfigurasi di mesin ini; commit memakai identitas per-commit:
  `git -c user.name="Devin" -c user.email="158243242+devin-ai-integration[bot]@users.noreply.github.com" commit ...`
- Style commit historis: ringkas, imperative, bahasa Inggris/Indonesia campur, tanpa prefix conventional-wajib.
