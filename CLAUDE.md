## [ACTIVE_RULES_INDEX]
- Cost Engineering: 토큰·컨텍스트 효율 우선
- 필수 스킬: grill-me, Ponytail, Caveman, Handoff
- 과다 compact 금지 · 승인 없는 파일 수정 금지 · 온디맨드 로딩 우선

## [COST_ENGINEERING_RULES] (강제)
- 응답과 코드 생성에 Ponytail + Caveman 원칙 적용: 불필요한 서술·반복·보일러플레이트 배제, 변경은 Diff 중심.
- 스펙이 모호하면 코드 작성 전 `grill-me` 실행.
- 세션 전환·컨텍스트 임계 시 `Handoff`로 핵심 상태만 인계(`domains/core/context-notes.md` 인계 절).
- `goal` 스킬은 다단계 대규모 설계 초기 외 사용 금지. `cost-engineering` 스킬은 사용자 명시 호출 시에만 실행.
- `/compact`는 사용자 요청 또는 실제 사용률 70% 이상일 때만 제안(자동 실행 금지).
- Skills 본문·MCP 스키마·상세 규칙은 필요할 때만 로드.
- 승인 없이 파일 수정·스킬 설치/비활성화·설정 변경·패키지 설치 금지.

# CLAUDE.md (AX-QMS)
상위 워크스페이스 CLAUDE.md와 하위 Agent CLAUDE.md가 자동 병합된다. Agent 지침은 `agents/`, 도메인 정의는 `domains/`.

## 스택·위치
- API 코드: `../AX-Platform/platform/apps/qms` (NestJS 10, Prisma 6 + PostgreSQL `qms` 스키마, class-validator). Web은 같은 모노레포.
- 계약·결정: `domains/core/contracts/openapi.yaml`, `domains/core/g2-web/g2-web-approval.md`(DEC-QMS-WEB-*), 진행은 `domains/core/checklist.md`·`context-notes.md`.

## 검증 명령 (apps/qms에서)
- `.\node_modules\.bin\tsc.cmd --noEmit` · `.\node_modules\.bin\nest.cmd build` · `node --test tests/*.test.mjs`
- E2E는 실 DB·Mock Keycloak 필요: `tests/e2e/README.md`.

## 협업
- PLM(Codex) 협업·Codex 승계: `../collab/qms-plm/README.md`(보드·결정·요청). A-PC 보류·B-PC 인계: `../collab/pc-handoff/`(보류 항목은 A-PC 증분 개발에서 하지 않는다).

## 도메인 목록
- core → domains/core/context.md
