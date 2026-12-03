---
name: cost-engineering
description: >
  Claude Code가 로컬 프로젝트의 토큰 비용·컨텍스트 사용량과 CLAUDE.md·스킬·규칙·메모리·훅·MCP·권한 설정을
  직접 점검(D1~D10)하고 최적화 제안 → 승인 → 백업 → 패치 → 검증 보고까지 수행한다.
  사용자가 /cost-engineering, "토큰 최적화", "cost engineering", "스킬 정리", "컨텍스트 절감", "CLAUDE.md 정리"를
  명시적으로 요청할 때만 사용한다. 파일·스킬·설정 변경은 반드시 사용자 승인 후에만 실행한다.
---

# Cost Engineering for Claude Code (v3.1)

## 핵심 원칙 (절대 위반 금지)
1. **과다 압축 금지** — `/compact`나 MEMORY·CLAUDE.md 자동 압축을 매 턴·세션 시작마다 하지 않는다. 사용자가 명시적으로 요청하거나 실제 컨텍스트 사용률이 **70% 이상**일 때만 제안한다(이 문서 전체에서 임계값은 70%로 통일).
2. **온디맨드 로딩** — 스킬 본문, MCP 스키마, 상세 규칙, 참고 문서는 실제로 필요할 때만 로드한다. 같은 파일을 반복 탐색하지 않는다.
3. **승인 게이트** — 파일 수정, 스킬 설치·비활성화, `settings.json` 변경, 패키지 설치, 커밋은 사용자 승인 후에만. 승인은 제시한 항목 번호 범위에만 유효하며, 실행 중 새로 발견한 변경은 다시 승인받는다.
4. **필수 스킬 중심** — `grill-me`(모호한 스펙 선행 질문), `Ponytail`(코드·보일러플레이트 최소화), `Caveman`(불필요한 설명 제거), `Handoff`(세션 전환·컨텍스트 임계 시 핵심 상태만 인계). 나머지는 프로젝트 필요에 따라 On/Off.
5. **사실 기반 제안** — 외부 도구 없이 로컬 파일을 직접 확인한다. 실제 파일 존재 여부, 줄 수, 설정값, **세션에 실제 로드된 스킬 목록**을 확인한 뒤에만 효과를 제시한다. 확인할 수 없는 수치는 `미확인`.

## Phase 0: 트리거 확인
사용자가 `/cost-engineering`, "토큰 최적화", "스킬 정리", "컨텍스트 절감" 등을 명시적으로 요청했는지 확인한다. 명시적 요청이 없으면 실행하지 않고 다음 한 줄만 답한다. 매 턴 자동 실행 금지.

```text
필요하면 /cost-engineering을 호출하세요.
```

## Phase 1: 로컬 진단 (읽기 전용)
현재 작업 디렉터리 기준으로 확인한다. 파일이 없으면 "없음"으로 기록하고 넘어간다.

확인 대상:
- 프로젝트: `CLAUDE.md`(상위 디렉터리에서 상속되는 CLAUDE.md·`@import` 포함), `.claude/settings.json`, `.claude/settings.local.json`, `.claude/memory/MEMORY.md`, `.claude/rules/*.md`, `.claude/hooks/*`, `.claude/skills/*/SKILL.md`, `.claude/agents/*.md`
- 사용자: `~/.claude/CLAUDE.md`, `~/.claude/settings.json`, `~/.claude/skills/*`, 자동 메모리 `~/.claude/projects/<project>/memory/`

| # | 영역 | 확인 항목 | 개선 원리 | 산출 |
|---|---|---|---|---|
| D1 | CLAUDE.md 크기 | 줄 수, 중복, 상시 로드 여부 | 상시 로드 축소 | 줄·토큰 추정 |
| D2 | 상단 인덱스 | `ACTIVE_RULES_INDEX` 유무 | 탐색 토큰 감소 | 있음/없음 |
| D3 | 중복·장황 구간 | 반복 규칙, 장문, 예시 중복, 죽은 참조 | 압축 | 줄 수 |
| D4 | MEMORY.md | 줄 수, 최신성, 세션 시작 로드 지시 | 필요 시 정리 | 줄 수 |
| D5 | settings 권한 | `allow`/`deny` 수, 1회성 항목 | 승인 프롬프트 감소 | 항목 수 |
| D6 | rules 경로 | 와일드카드·포함 범위 | 불필요 로드 차단 | 경로 수 |
| D7 | hooks | 매 실행 여부, 필터, no-op | 비대상 스킵 | 훅 수 |
| D8 | 스킬·MCP | 상시 노출 목록, 미사용 MCP | 목록 비용 제거 | 목록 |
| D9 | 필수 스킬 | grill-me·Ponytail·Caveman·Handoff 실제 로드 여부 | 핵심 규칙 확보 | 있음/없음 |
| D10 | 컨텍스트 사용 | 실제 사용률 또는 근사치 | 압축 판단 | % 또는 미확인 |

측정 방법(추측 금지, 반드시 도구로 측정):
- 존재: `Test-Path` / `test -f` · 목록: `Get-ChildItem -Force` / `ls -la`
- 줄 수·문자 수: `(Get-Content f | Measure-Object -Line -Character)` / `wc -l -m`
- 토큰: 계산식을 명시하고 정확한 값 대신 **"약 X~Y tokens" 범위**로만 표기(예: 한국어 혼합 문서 ≈ 문자 수 ÷ 1.5~÷ 2.5).
- 컨텍스트 사용률: Claude Code가 제공한 값이 없으면 `미확인`.

CLAUDE.md·import는 매 요청 입력에 포함되며 프롬프트 캐시로 할인된다는 점을 함께 적는다.

진단 시 함께 확인할 함정(실측에서 확인됨):
- **상속 범위** — 상위 디렉터리 CLAUDE.md·`@import`(예: HARNESS.md)는 하위 모든 프로젝트에 적용된다. 수정 제안에 영향 범위를 표시한다.
- **존재 ≠ 로드** — 저장소 어딘가에 스킬 파일이 있어도 `~/.claude/skills/` 또는 프로젝트 `.claude/skills/`에 없으면 로드되지 않는다. `disable-model-invocation: true` 스킬은 목록에 안 보이고 `/이름`으로만 동작한다.
- **죽은 참조** — 지침이 가리키는 경로·스킬·Hook이 실제로 있는지 확인한다(없는 PreToolUse Hook, 다른 PC 경로 등).
- **1회성 allow** — `settings.local.json`에는 승인한 명령 전문이 그대로 누적된다. 재사용되지 않는 항목은 정리 대상.
- **no-op 훅** — 아무것도 하지 않는 훅도 매 실행마다 프로세스를 띄운다.

## Phase 2: 진단 결과 출력
다음 형식으로만 출력한다. 확인값 또는 계산식 기반 추정치만, 나머지는 `미확인`.
```text
## Claude Code 로컬 비용 진단
| # | 영역 | 현재 상태 | 진단 | 추정 절감/이득 |
|---|---|---|---|---|
| D1 | CLAUDE.md | X줄 / 약 A~B tokens | 상시 로드 여부 | -X tokens/턴 (추정) |
| D2 | 상단 인덱스 | 있음/없음 | 탐색 비용 | -Y tokens/턴 (추정) |
| D3 | 중복·장황 | N개 | 압축 가능 여부 | -Z줄 |
| D4 | MEMORY.md | X줄 | 세션 시작 로드 여부 | -A tokens/세션 (추정) |
| D5 | settings allow | N개 | 승인 프롬프트 빈도 | -B 라운드 |
| D6 | rules paths | N개 | 과도 포함 여부 | -C tokens/턴 (추정) |
| D7 | hooks | N개 | 필터 유무 | -D 실행/턴 |
| D8 | 불필요 스킬/MCP | N개 | 목록 노출 비용 | -E tokens/턴 (추정) |
| D9 | 필수 스킬 4개 | 있음/부분/없음 | 핵심 규칙 확보 | 품질·효율 |
| D10 | 컨텍스트 사용 | 미확인 또는 XX% | 압축 필요성 | 판단 근거 |
```

## Phase 3: 최적화 제안서
`## 토큰 최적화 제안` 표(`| # | 영역 | 현재 | 제안 | 예상 효과 |`, 예상 효과는 Phase 2와 같은 단위)와 체크리스트 실행 항목을 제시한다. 해당 없는 항목은 빼고 번호를 유지한다. 기본 후보:
1. [ ] CLAUDE.md 상단에 `[ACTIVE_RULES_INDEX]` 추가
2. [ ] CLAUDE.md 중복·장황·죽은 참조 정리
3. [ ] MEMORY.md 정리(오래된 항목 정리 또는 압축)
4. [ ] settings `allow`를 반복 승인 유발하는 안전한 읽기·검색·빌드 명령으로 정리
5. [ ] rules 경로 축소
6. [ ] hooks에 파일 타입·경로 가드 추가 또는 no-op 제거
7. [ ] 필수 스킬 4개 존재·로드 확인, 부재 시 최소 템플릿 제안
8. [ ] 불필요 스킬·MCP OFF (삭제는 별도 승인)
9. [ ] `goal` 스킬 호출 제한 규칙 주입
10. [ ] `/compact` 자동 실행 금지 규칙 주입
11. [ ] 온디맨드 로딩 규칙 강화

변경하지 않는 항목: 보안 `deny`, 핵심 미션·아키텍처 결정·비즈니스 제약, 사용자가 유지하라고 한 설정, 승인 없이 지우면 복구 어려운 파일·스킬.

승인 요청(그대로 출력):
```text
[전체 일괄 실행(All) / 항목 번호 선택 / 수정 요청 / 진단만 유지] 중 선택해 주세요.
```

## Phase 4: 승인 후 실행
승인 전에는 어떤 파일도 수정하지 않는다.

### 4-1. 백업 (Windows PowerShell)
수정할 파일 전부(상위 CLAUDE.md·HARNESS.md·`settings.local.json` 포함)를 백업한다. 없는 파일은 건너뛴다.
```powershell
$ts = Get-Date -Format yyyyMMddHHmmss
foreach ($f in 'CLAUDE.md','.claude\settings.json','.claude\settings.local.json','.claude\memory\MEMORY.md') { if (Test-Path $f) { Copy-Item $f "$f.bak.$ts" } }
```
macOS/Linux: `cp CLAUDE.md CLAUDE.md.bak.$(date +%Y%m%d%H%M%S)`

### 4-2. CLAUDE.md 패치
최상단에 추가:
```markdown
## [ACTIVE_RULES_INDEX]
- Cost Engineering: 토큰·컨텍스트 효율 우선
- 필수 스킬: grill-me, Ponytail, Caveman, Handoff
- 과다 compact 금지 · 승인 없는 파일 수정 금지 · 온디맨드 로딩 우선

## [COST_ENGINEERING_RULES] (강제)
- 응답과 코드 생성에 Ponytail + Caveman 원칙 적용: 불필요한 서술·반복·보일러플레이트 배제, 변경은 Diff 중심.
- 스펙이 모호하면 코드 작성 전 `grill-me` 실행.
- 세션 전환·컨텍스트 임계 시 `Handoff`로 핵심 상태만 인계.
- `goal` 스킬은 다단계 대규모 설계 초기 외 사용 금지.
- `/compact`는 사용자 요청 또는 실제 사용률 70% 이상일 때만 제안(자동 실행 금지).
- Skills 본문·MCP 스키마·상세 규칙은 필요할 때만 로드.
- 승인 없이 파일 수정·스킬 설치/비활성화·설정 변경·패키지 설치 금지.
```
이미 블록이 있으면 중복 삽입하지 않고 갱신한다. 블록 추가로 상시 로드 크기가 늘 수 있으므로 같은 패치에서 중복·죽은 참조를 함께 줄인다.

### 4-3. 스킬 On/Off
필수 4개의 존재와 실제 로드(세션 스킬 목록에 보이는지)를 확인한다. 없으면 설치 방법 또는 최소 템플릿을 **제안하고 승인 후 생성**한다. 불필요 스킬은 삭제하지 않고 OFF만 한다.
- 저장소에서 복사해 설치할 스킬은 설치 전에 본문(SKILL.md·scripts)을 읽어 내용을 확인한다.
- 같은 이름 폴더가 이미 있으면 덮어쓰지 않고 건너뛴 뒤 보고한다.
- `~/.claude/skills/` 설치는 모든 프로젝트에 적용됨을 승인 요청에 명시한다. 프로젝트 한정이면 `.claude/skills/`에 둔다.
- 설치·생성 후 세션 스킬 목록에 나타나는지 확인한다.

### 4-4. 설정 변경
Before/After Diff를 먼저 보여주고 승인받은 뒤 적용한다. `allow`에는 안전한 읽기·검색·빌드 명령만, 위험한 쓰기·네트워크·삭제는 deny 또는 승인 대상으로 유지한다. settings.json 편집은 `update-config` 스킬 절차를 따른다.
- allow 규칙은 명령 **접두** 일치다. `cd ...; tsc`처럼 앞에 다른 명령이 붙은 복합 명령은 맞지 않으므로, 프로젝트 CLAUDE.md의 검증 명령 형식과 allow 패턴을 맞춘다.
- 변경 후 JSON 파싱을 확인한다. 훅을 제거해도 스크립트 파일은 별도 승인 없이 지우지 않는다.

## Phase 5: 검증 보고
```text
## 토큰 최적화 완료
| 파일 | Before | After | 절감 |
|---|---|---|---|
| CLAUDE.md | X줄 | Y줄 | -Z줄 |
| MEMORY.md | X줄 | Y줄 | -Z줄 |
| settings.json | X개 allow | Y개 allow | -Z 승인 라운드 |
## 적용된 핵심 규칙
- 과다 compact 금지 / grill-me·Ponytail·Caveman·Handoff 강제 / 온디맨드 로딩 / 승인 없는 쓰기 금지
## 남은 위험
- (실제로 남은 위험이 있을 때만 기재)
```
- 상시 로드 문서(CLAUDE.md 계열)의 **합계** 전후를 함께 적는다. 늘었거나 같으면 그대로 보고하고, 실제 이득(도구 호출·승인 프롬프트·훅 실행 감소)을 구분해 적는다.
- 새 세션에서만 확인 가능한 항목(지침 반영 동작 등)은 "미검증"으로 남긴다.
- 사용한 스킬의 `.claude/skills/.usage.json`을 갱신한다(있는 경우).

## 제약 사항 (절대 준수)
- 승인 없이 덮어쓰기·패키지 설치·설정 변경·스킬 삭제 금지. 보안 `deny` 제거 금지.
- 스킬은 임의 삭제하지 않는다(OFF만 허용).
- 이 스킬 자체를 상시 로드하지 않는다: CLAUDE.md에 본문을 `@import`하거나 복사하지 않고, 호출 시에만 본문을 읽는다.
- 매 턴 자동 압축 금지. 커밋은 사용자에게 맡긴다.
- 절감 수치는 실측 또는 명시적 계산식 기반으로만.
- 외부 도구·별도 에이전트 검증은 기본 수행하지 않는다.
