# claude-tools

개인 Claude Code 플러그인 모음 (마켓플레이스 이름: `onqwer-tools`).

## 들어 있는 플러그인

| 플러그인 | 내용 |
|---|---|
| `work-agents` | 에이전트 4개 — 분석가 · 회계사 · 반대론자 · 디자인검토 |
| `app-team` | 앱 개발팀 — 팀장 앱분석리더(Claude)가 REA로 분석하고 Gemini에게 단순 업무 지시, 채택은 팀장이 결정. `/app-team` 으로 시작 |

## app-team 준비 (노트북마다)

`app-team` 은 MCP 서버 두 개가 있어야 동작합니다. 플러그인에는 들어 있지 않으니 따로 설치합니다.

1. **REA** (분석 도구, https://github.com/morluto/rea)
   - 신뢰하는 폴더에서 `npx rea-agents setup` → Claude Code 선택 → Claude Code 재시작
   - 분석 대상에 따라 Ghidra(JDK 필요) 같은 분석 엔진이 필요합니다
2. **PAL** (Gemini 호출)
   - Gemini API 키가 설정된 PAL MCP 서버

설치 후:

```
/plugin install app-team@onqwer-tools
/app-team C:\경로\분석할앱 "만들 기능 설명"
```

팀 진행 기록은 프로젝트의 `docs/team/<작업명>/` (지시서 `01-brief.md`, 근거 `evidence/`, 라운드 기록 `log.md`)에 남습니다.
분석 범위는 제한 없음. 만드는 앱은 개인 테스트용이라 분석 대상의 코드·자산을 그대로 가져와 쓸 수 있고, 가져온 것은 `third_party/` 또는 출처 주석으로 구분합니다. 그런 것이 든 상태로 공개 저장소·배포에 올리기 전에는 리더가 멈추고 목록을 보여 줍니다. Gemini로 보내는 파일은 외부 서비스로 전송되므로, 비밀값·개인정보·기밀 파일은 보내지 않도록 리더에게 규칙을 넣어 두었습니다.

## 새 노트북에 설치 (한 번만)

Claude Code에서:

```
/plugin marketplace add onqwer/claude-tools
/plugin install work-agents@onqwer-tools
/plugin install app-team@onqwer-tools
```

비공개 저장소라서 그 노트북의 git이 GitHub에 로그인되어 있어야 합니다
(`git clone https://github.com/onqwer/claude-tools` 가 되는지 먼저 확인).

## 에이전트를 고친 뒤

1. `plugins/work-agents/agents/*.md` 를 고친다
2. `plugins/work-agents/.claude-plugin/plugin.json` 과 `.claude-plugin/marketplace.json` 의 `version` 을 올린다 (예: 1.0.0 → 1.0.1)
3. 커밋하고 `git push`
4. 다른 노트북에서:

```
/plugin marketplace update onqwer-tools
```

## 에이전트·스킬 추가하기

- 에이전트: `plugins/work-agents/agents/새이름.md` (맨 위에 `name`, `description`, `tools`)
- 스킬: `plugins/work-agents/skills/스킬이름/SKILL.md`
- 명령어: `plugins/work-agents/commands/명령어.md`

## 전역 설정 동기화 (`config/`)

모든 PC에 같은 전역 규칙과 사용자 정의 에이전트를 쓰기 위한 폴더입니다.

| 파일 | 내용 |
|---|---|
| `config/CLAUDE.md` | 전역 규칙 → `~/.claude/CLAUDE.md`. 맨 위 **0번 최우선 규칙**(이해한 근거로 일하고 그대로 말한다)이 모든 업무에 우선 |
| `config/agents/*.md` | 사용자 정의 에이전트 → `~/.claude/agents/`. 각 에이전트에 같은 최우선 규칙 요약이 들어 있음 |
| `config/install.ps1` | 저장소 → 이 PC 설치 (기존 파일은 `~/.claude/backups/config-<시각>/`에 백업) |
| `config/collect.ps1` | 이 PC에서 고친 규칙·에이전트 → 저장소로 가져오기 |

다른 PC에서:

```
git clone https://github.com/onqwer/claude-tools.git
powershell -ExecutionPolicy Bypass -File claude-tools\config\install.ps1
```

규칙을 고친 PC에서: `collect.ps1` → `git diff` 확인 → 커밋·푸시. 다른 PC는 `git pull` 후 `install.ps1`. 새 세션부터 적용됩니다.
이 저장소는 공개이므로 규칙·에이전트에 비밀값·개인정보·비공개 프로젝트 내용을 넣지 않습니다.
