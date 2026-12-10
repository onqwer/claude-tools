# 이 PC의 ~/.claude 에서 바뀐 전역 규칙·에이전트를 저장소 config/ 로 가져온다 (그다음 커밋·푸시).
# 가져오는 것: ~/.claude/CLAUDE.md, ~/.claude/agents/ 아래 *.md 전부 (스크립트·보고서 등 다른 파일은 가져오지 않음)
# 사용: powershell -ExecutionPolicy Bypass -File config\collect.ps1
$ErrorActionPreference = 'Stop'
$dst = $PSScriptRoot
$src = Join-Path $HOME '.claude'
Copy-Item (Join-Path $src 'CLAUDE.md') (Join-Path $dst 'CLAUDE.md') -Force
'가져옴: CLAUDE.md'
$agents = Join-Path $src 'agents'
# 에이전트 정의(머리말에 name:)만 가져온다
Get-ChildItem $agents -Recurse -File -Filter *.md | Where-Object { $_.Name -ne 'CLAUDE.md' -and $_.FullName.Substring($agents.Length) -notmatch '^\\\.' -and ((Get-Content $_.FullName -TotalCount 3 -Encoding utf8) -join "`n") -match '^---[\s\S]*\nname:' } | ForEach-Object {
    $rel = $_.FullName.Substring($agents.Length + 1)
    $to = Join-Path $dst ('agents\' + $rel)
    New-Item -ItemType Directory -Force (Split-Path $to) | Out-Null
    Copy-Item $_.FullName $to -Force
    "가져옴: agents\$rel"
}
'완료. 저장소에서 git diff 로 확인한 뒤 커밋·푸시하세요. (공개 저장소: 비밀값·개인정보가 없는지 확인)'
