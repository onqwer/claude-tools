# 이 저장소의 config/ 를 이 PC의 ~/.claude 로 설치한다 (전역 규칙 CLAUDE.md + 사용자 정의 에이전트).
# 덮어쓰기 전에 기존 파일을 ~/.claude/backups/config-<시각>/ 에 백업한다.
# 사용: powershell -ExecutionPolicy Bypass -File config\install.ps1   (-Target 다른폴더 로 시험 가능)
param([string]$Target = (Join-Path $HOME '.claude'))
$ErrorActionPreference = 'Stop'
$src = $PSScriptRoot
$dst = $Target
$bak = Join-Path $dst ('backups\config-' + (Get-Date -Format 'yyyyMMdd-HHmmss'))
New-Item -ItemType Directory -Force $dst, (Join-Path $dst 'agents') | Out-Null

$files = @('CLAUDE.md') + (Get-ChildItem (Join-Path $src 'agents') -Recurse -File -Filter *.md | ForEach-Object { $_.FullName.Substring($src.Length + 1) })
foreach ($rel in $files) {
    $from = Join-Path $src $rel
    $to = Join-Path $dst $rel
    if (Test-Path $to) {
        $b = Join-Path $bak $rel
        New-Item -ItemType Directory -Force (Split-Path $b) | Out-Null
        Copy-Item $to $b
    }
    New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
    Copy-Item $from $to -Force
    "설치: $rel"
}
if (Test-Path $bak) { "기존 파일 백업: $bak" }
'완료. 새 Claude Code 세션부터 적용됩니다.'
