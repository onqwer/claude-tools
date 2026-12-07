# claude-tools

개인 Claude Code 플러그인 모음 (마켓플레이스 이름: `onqwer-tools`).

## 들어 있는 플러그인

| 플러그인 | 내용 |
|---|---|
| `work-agents` | 에이전트 3개 — 분석가 · 회계사 · 반대론자 |

## 새 노트북에 설치 (한 번만)

Claude Code에서:

```
/plugin marketplace add onqwer/claude-tools
/plugin install work-agents@onqwer-tools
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
