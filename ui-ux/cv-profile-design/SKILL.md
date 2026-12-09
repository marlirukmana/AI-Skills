---
name: cv-profile-design
description: Use when creating, redesigning, or reviewing a personal CV/resume/curriculum vitae or a company profile document — lamaran kerja, profil perusahaan, portfolio document, ATS optimization — in any output format (docx, PDF, print, web). Covers information hierarchy for recruiter scanning, ATS-safe structure, quantified achievement bullets, credible company profiling, and removing the generic AI-written patterns that make these documents instantly forgettable. Activate even when the user only says "buatkan CV" or "company profile" without mentioning design.
---

# CV & Company Profile Design

## Overview

**Core principle:** These documents are scanned, not read. A recruiter gives a CV 6–10 seconds before deciding; a prospect flips a company profile looking for proof, not promises. Every choice — structure, words, layout — serves the scanner.

**Second principle:** Specific is human, generic is AI. The single biggest quality lever is replacing claims anyone could write with facts only this person/company could write.

**Output format handoff:** this skill holds the *domain knowledge* (what to write, how to structure, what to avoid). For the file itself, load the execution skill: `documents/docx` for Word, `documents/pdf` for PDF, `ui-ux/frontend-design` + `anti-slop/antislop-ui` for web versions, `ui-ux/theme-factory` for color/font themes, `writing/anti-slop` + `writing/humanizer` for final prose polish.

---

## Part 1 — Personal CV / Resume

### Know the two readers

Every CV has two audiences, in order:

1. **The ATS (machine)** — most mid/large companies parse CVs automatically before a human ever sees them
2. **The human** — a recruiter scanning top-to-bottom in an F-pattern: name/headline → most recent job title → company names → dates. The top third of page one carries the decision.

A beautiful CV that fails ATS parsing is never seen. An ATS-perfect CV full of generic bullets is seen and discarded.

### Structure (the default order)

```
Name + target-role headline (not "Curriculum Vitae" as a title)
Contact: phone, email, city, LinkedIn/portfolio link — one line
Professional summary — ONLY if it contains specifics (see below)
Work experience — reverse chronological, the bulk of the document
Skills — grouped, concrete (see below)
Education — after experience, unless fresh graduate (then before)
Optional: certifications, languages, projects, publications
```

- **Headline** is the role the person is targeting, not their life story: "Backend Engineer — PHP/Laravel" beats "A highly motivated individual seeking opportunities".
- **Fresh graduate predicate:** if total work experience < 2 years, education goes before experience and projects/internships carry the weight.

### Bullet formula — the heart of the CV

Every experience bullet follows this shape:

```
[Strong action verb] + [what specifically] + [quantified result or scale]
```

- "Migrated 40k-user payment system from CI3 to Laravel, cutting response time 55%"
- "Closed 23 new B2B accounts in 12 months, worth Rp 1.8B combined"
- Weak alternative when numbers genuinely don't exist: scale or scope instead — "for a 6-person team", "across 3 branches", "processing 200+ invoices/month"

**Forbidden bullet openings:** "Responsible for…", "Duties included…", "Helped with…", "Assisted in…" — these describe a job posting, not a person. If a bullet could be pasted unchanged into the vacancy ad, rewrite it.

**Verb variety:** no verb opens more than two bullets in the whole document. Managed/led/handled rotating on every line is an AI tell.

### The professional summary — conditional

The summary exists only when it contains facts. Two lines maximum, keyed on predicate:

- **The candidate has 5+ years or a clear specialization** → one sentence of positioning with numbers: "Backend engineer, 8 years in payment systems; led migration of 3 production platforms serving 40k+ users."
- **Anyone else** (fresh graduate, career changer without a concrete angle) → delete the section entirely. No summary is always better than a generic one.

### Skills section

Grouped and concrete — the test is whether a skill line could distinguish this person from another candidate:

- Yes: "Laravel, CI3/CI4, MySQL (query tuning, indexing), Redis, Docker"
- No: "Microsoft Office, teamwork, leadership, communication, fast learner"

Soft skills do not appear in the skills list at all — they are demonstrated by the experience bullets or they are noise.

### ATS safety rules

Parsing fails are silent and fatal. Non-negotiables for any CV that goes through an application portal:

- **Single column.** No multi-column layouts, no tables for structure, no text boxes — parsers read linearly and scramble them
- **Standard section headings in English or the target language:** "Work Experience", "Education", "Skills" — not creative renames like "My Journey"
- **Nothing critical in headers/footers** — many parsers skip them; contact info goes in the body
- **No graphics-as-information:** no skill bars, star ratings, pie charts — a parser reads "★★★★☆" as nothing, and humans find them meaningless (4/5 of what?)
- **Keywords mirror the vacancy.** The exact terms in the job posting (tools, frameworks, certifications) appear verbatim in the CV where honestly applicable — matching is literal, "Laravel" does not match "PHP frameworks"
- **Standard fonts** (Calibri, Arial, Georgia, Helvetica class) for the ATS version

**Two-version pattern:** when the design matters (networking, direct email to a human, creative roles), produce the designed PDF *and* a plain ATS-safe version. Keyed on predicate: if the document enters a portal/ATS → plain version; if it goes hand-to-hand or inbox-to-inbox → designed version.

### Length & format discipline

- **Under 10 years experience → 1 page.** Over 10 years or senior/academic → 2 pages maximum. Academic CVs (publications, grants) are the exception and run long by convention.
- A4 for Indonesian/international use, Letter only for US-targeted applications. PDF for human reading, .docx when a portal demands it.
- Margins ≥ 1.5cm, body text 10–11pt, one typeface family (two maximum). Whitespace is information hierarchy, not wasted space.

### Country conventions — keyed on target job market

- **US/UK/Canada/Netherlands:** no photo, no marital status, no date of birth, no religion — anti-discrimination norms make these red flags
- **Indonesia/SEA/India/Germany/Japan:** photo and brief personal data (place/date of birth) remain common practice; include when applying domestically, omit when applying to multinationals that follow Western norms
- When unsure which applies: omit — no photo has never disqualified anyone; a photo in the wrong market signals unfamiliarity with norms

---

## Part 2 — Company Profile

### Structure (default order)

```
Cover: name + specific tagline + one strong visual
About: who, founded when, legal entity, focus — facts first
What we do: services/products, each with scope or proof
Track record: numbers, portfolio highlights, case snapshots
Clients/partners: real names or logos (with permission)
Why us: differentiators with evidence, not adjectives
Contact: complete — address, phone, email, web, maps link
```

### Credibility rules

- **Numbers carry trust, adjectives destroy it.** "Berdiri 2014, 120+ proyek selesai, 34 klien retainer aktif" persuades; "perusahaan terdepan yang inovatif dan terpercaya" is noise. Every superlative must be replaced by a verifiable fact or deleted.
- **Tagline test:** if the tagline fits any company in any industry, rewrite it. "Solusi digital untuk masa depan" — fails. "Jaringan logistik cold-chain untuk produk segar, Jawa–Bali" — passes.
- **Case snapshots** follow problem → what was done → measurable result, in 3–4 lines each. Real client names multiply credibility; anonymous "a leading company" subtracts it.
- **Complete contact details are a trust signal** — for the Indonesian market especially, a physical address and landline/WA number materially affect whether the company reads as real.

### Length discipline

- Print/PDF: 8–16 pages A4 portrait is the practical band; a 40-page profile goes unread, a 2-page one reads as a flyer
- One service per block/section — resist merging everything into dense paragraphs; white space and clear section breaks are what "professional" looks like on paper

---

## Part 3 — Anti-AI-Slop Patterns (both document types)

These phrases are the purple-blue gradient of CV/profile writing — statistically overrepresented in AI output, present in thousands of competing documents, and read as "no real content" by experienced scanners. They do not appear in the output, even as a starting point:

| Slop | Why it fails | Write instead |
|---|---|---|
| "Results-driven professional with a proven track record" | Fits anyone; zero information | The actual track record, in numbers |
| "Passionate about excellence / passionate team player" | Claimed traits are unfalsifiable | Evidence of the trait in a bullet |
| "Dynamic and highly motivated individual" | Pure filler | Nothing — delete the sentence |
| "Leveraged synergies / spearheaded initiatives" | Buzzword fog hiding unclear work | The plain verb: built, sold, cut, fixed, trained |
| "We are a leading provider of innovative solutions" | Leading = unproven superlative, innovative = claimed not shown | Founded year + what specifically is provided + for whom |
| "World-class services tailored to your needs" | World-class by whose measure? | Certifications, client names, response-time SLAs |
| "Your trusted partner" | Trust is earned by facts, not declared | The facts |
| "Committed to excellence and customer satisfaction" | Every company claims it; none evidences it | Retention rate, repeat-client percentage, NPS |

**Further AI tells in this domain:**

- Every bullet the same length with perfectly parallel grammar — humans write unevenly; vary bullet length naturally with the content
- Adjective stacking: "highly skilled, extremely experienced, exceptionally talented" — one concrete noun outperforms three adjectives
- Summary paragraphs that summarize nothing the bullets don't already prove — if deleting it loses no information, delete it
- Invented numbers. **Never fabricate metrics.** If the user hasn't supplied numbers, ask for them or leave the metric out — a plausible-sounding fake statistic in a CV is a lie the candidate must defend in the interview.

---

## Process

1. **Gather raw facts first.** Before designing anything, extract from the user: target role/industry/country, real work history, real numbers, real tools. Weak input → weak CV no matter the design. For a company profile: founding facts, services, proof points, client list.
2. **Ask what's missing, don't invent.** The most common failure is the user providing a job-description-style history with no achievements. The single highest-value question: "apa hasil/dampak nyata yang bisa diukur dari tiap pekerjaan itu?"
3. **Draft content before layout.** Structure and bullets first, get user sign-off on facts, then apply visual design.
4. **Apply design per output target** using the handoff skills above. For docx, a clean single-column layout survives both ATS and human reading; reserve decorative layouts for the human-only version.
5. **Final pass: the stranger test.** Read each sentence as a skeptical stranger — "could this sentence appear in a competitor's document?" If yes, it needs a fact or deletion.

## Quick Reference

| Situation | Do |
|---|---|
| User gives job-description-style history | Ask for measurable outcomes before writing |
| User has no numbers | Use scope/scale (team size, volume, frequency) |
| Applying via portal | ATS-safe plain version, mirror keywords |
| Direct to human/networking | Designed version allowed, still single-column preferred |
| Fresh graduate | Education first, projects/internships as experience |
| Target market US/UK | No photo, no personal data |
| Target market Indonesia domestic | Photo + brief personal data acceptable |
| Company profile tagline fails the any-industry test | Rewrite with specifics or drop it |
| Any superlative appears | Replace with verifiable fact or delete |
