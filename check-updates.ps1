# check-updates.ps1 — cek apakah repo upstream sumber skill punya commit baru.
#
# Pemakaian:
#   .\check-updates.ps1            → laporkan status tiap sumber (baseline dibuat otomatis saat run pertama)
#   .\check-updates.ps1 -Baseline  → paksa semua baseline = HEAD sekarang (jalankan SETELAH refresh skill)
#
# Butuh: GitHub CLI (`gh`) yang sudah `gh auth login` — dipakai untuk rate limit 5000 req/jam.
# Baseline disimpan di skill-sources.json (ikut ter-commit → konsisten lintas mesin).

param(
    [switch]$Baseline,
    [string]$SourcesFile = "$PSScriptRoot\skill-sources.json"
)

$ErrorActionPreference = 'Stop'

if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Error "gh CLI tidak ditemukan. Install: winget install GitHub.cli ; lalu: gh auth login"
}
& gh auth status 2>$null | Out-Null
if ($LASTEXITCODE -ne 0) { Write-Error "gh belum login. Jalankan: gh auth login" }

$json   = Get-Content $SourcesFile -Raw | ConvertFrom-Json
$result = foreach ($s in $json.sources) {
    try {
        $commit = & gh api "repos/$($s.repo)/commits?per_page=1" --jq '.[0] | {sha: .sha[0:9], date: .commit.committer.date}' 2>$null | ConvertFrom-Json
        if ($LASTEXITCODE -ne 0 -or -not $commit) { throw "no data" }

        $status = if ($Baseline -or -not $s.baselineSha) {
            $s.baselineSha  = $commit.sha
            $s.baselineDate = $commit.date
            if ($Baseline) { 'baseline-reset' } else { 'baseline-set' }
        } elseif ($s.baselineSha -ne $commit.sha) { 'UPDATE-AVAILABLE' } else { 'ok' }

        [pscustomobject]@{
            Repo     = $s.repo
            Local    = $s.local
            Status   = $status
            Latest   = $commit.date
            Head     = $commit.sha
            Baseline = if ($status -in 'UPDATE-AVAILABLE','ok') { $s.baselineSha } else { $commit.sha }
        }
    } catch {
        [pscustomobject]@{ Repo = $s.repo; Local = $s.local; Status = 'MISSING/ERROR'; Latest = '-'; Head = '-'; Baseline = $s.baselineSha }
    }
}

# Simpan baseline baru/reset ke file
$json | ConvertTo-Json -Depth 10 | Set-Content $SourcesFile -Encoding UTF8

# Laporan: UPDATE dulu, lalu error, lalu sisanya terbaru→terlama
$result | Sort-Object @{
    Expression = { switch ($_.Status) { 'UPDATE-AVAILABLE' {0} 'MISSING/ERROR' {1} default {2} } }
}, @{ Expression = 'Latest'; Descending = $true } | ForEach-Object {
    $c = switch ($_.Status) { 'UPDATE-AVAILABLE' {'Yellow'} 'ok' {'DarkGray'} 'MISSING/ERROR' {'Red'} default {'Cyan'} }
    Write-Host ("{0,-18} {1,-55} {2}  {3}" -f $_.Status, $_.Repo, $_.Latest, $_.Local) -ForegroundColor $c
}

$n = ($result | Where-Object Status -eq 'UPDATE-AVAILABLE').Count
Write-Host ""
if ($n -gt 0) {
    Write-Host "$n sumber punya commit baru di upstream. Refresh skill terkait, lalu jalankan: .\check-updates.ps1 -Baseline" -ForegroundColor Yellow
} else {
    Write-Host "Semua sumber sinkron dengan baseline." -ForegroundColor Green
}
