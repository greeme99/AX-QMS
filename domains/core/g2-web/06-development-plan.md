# AX-QMS 포탈 Web — 개발 계획서 (Development Plan)

문서 버전 0.1.0-draft · 2026-09-10 · 상위 문서 `01~05`. 사용자 승인(DEC-QMS-WEB-001~005 포함) 전 구현에 착수하지 않는다.

## 1. 전제와 경계

- 대상은 `AX-Platform/platform/apps/qms-web`만이다. QMS Backend API·Prisma·Event 계약은 변경하지 않는다. 화면 요구로 서버 변경이 필요하면 별도 결정 요청으로 분리한다.
- 중앙 packages, Event Catalog, 타 도메인 앱, Claude 소유 자산 비변경(기존 비간섭 경계 유지).
- 인증은 브라우저 세션 토큰 + 서버 SoD 판정 위임(기존 방식 유지). 개발 검증은 Keycloak 시드 3-actor(`qms.engineer`·`qms.reviewer`·`qms.approver`)를 사용하되, inspector·effectiveness-reviewer 검증을 위해 `seed-qms-actors.sh` 확장이 필요하다 → 결정 요청 DEC-QMS-WEB-006(시드 스크립트에 2개 역할 사용자 추가, Keycloak 개발 realm 한정).
- Wave 1 Web 동결(ADR-020)에 대한 예외는 2026-07-29 사용자 승인으로 이미 성립했으며 이번 확장도 동일한 사용자 명시 승인을 착수 조건으로 한다.

## 2. 구현 단계 (수직 슬라이스 순서)

| 단계 | 범위 | 완료 판정 |
|---|---|---|
| W1 공통 기반 | 상태 뱃지·Stepper·오류 배너·타임라인·인쇄 레이아웃 공통 컴포넌트, Idempotency-Key/If-Match-Version 클라이언트 유틸, 목록 URL query 규약 | typecheck·build + 컴포넌트 단위 테스트 |
| W2 검사 실행 | F2 전체(Queue·상세·측정·정정·완료·판정 표시·NCR 링크) | 3-actor 수동 시나리오 + E2E-QMS-006 Web 재현 |
| W3 NCR | F3 전체(등록·Containment·원인·처분 요청/승인·실행 타임라인·종결 차단) | E2E-QMS-001·002 Web 경로 재현, SoD 403 확인 |
| W4 CAPA·8D | F4 전체(작성·검토·승인·시작·Action·효과성·8D 인쇄 뷰) | E2E-QMS-004 Web 경로 재현 |
| W5 포탈 | F5 Queue·F6 Board·F7 Traceability | 역할 탭 노출·집계 정확성 표본 대조 |
| W6 Audit | F8 감사 이력·증빙 팩 인쇄 뷰 | 증빙 팩 구성 7항목 표시·쓰기 0건 확인 |
| W7 안정화 | 회귀·접근성 점검·성능 확인·문서 동기화 | 07-test-plan.md 전체 통과 |

각 단계 종료 시 `pnpm --filter @ax/qms-web typecheck`·`build`·테스트와 Learning Loop 검증을 실행하고 결과를 `context-notes.md`에 기록한다.

## 3. 기술 방침

- 데이터 접근. 기존 동일 출처 프록시(`/api/qms/*`) 유지. fetch 래퍼 1개로 Idempotency-Key·If-Match-Version·RFC 9457 파싱을 일원화한다.
- 상태 관리. 서버 상태 재조회 우선(선반영 금지). 전역 상태 라이브러리 도입 금지, React 기본 훅 + URL query.
- Queue·Board. 기존 목록 API 필터 조합과 클라이언트 집계(DEC-QMS-WEB-002·003). 신규 서버 엔드포인트 금지.
- 인쇄. print CSS(DEC-QMS-WEB-004). PDF 서버 생성·전자서명은 이월 항목.
- 신규 런타임 의존성 0을 목표로 한다. 필요 시 사전 결정 요청.

## 4. 리스크와 대응

| 리스크 | 대응 |
|---|---|
| 목록 API 필터만으로 Queue 성능 부족 | 페이지네이션·기간 기본 필터로 완화, 실측 후 BFF 별도 결정 |
| inspector 등 시드 미비로 검증 공백 | DEC-QMS-WEB-006 승인 후 시드 확장, 승인 전 해당 단계 착수 보류 |
| Mock 회신과 실 데이터 혼동 | 개발 데이터 배지 강제(DEC-QMS-WEB-005), Audit 뷰에도 병기 |
| 화면 로직이 서버 정책과 이중화되어 어긋남 | 화면은 비활성화+안내만 담당, 판정은 항상 서버 응답 기준. 상태 매핑 단일 모듈 |
| 32 Operation 대비 화면 요구 불일치 발견 | 서버 변경 없이 화면 축소 또는 결정 요청으로 분리, 임의 서버 수정 금지 |

## 5. 완료 기준 (Definition of Done)

1. REQ-W-001~011 구현과 07-test-plan.md 테스트 통과.
2. TypeScript strict·Next.js production build·기존 회귀 테스트 전체 통과.
3. 비간섭 검수. 외부 원본 쓰기 0건, 중앙 패키지·타 앱 diff 0건.
4. 신규 파일 첫 줄 한글 역할 주석(기존 규약), Ponytail Review로 과잉 구현 점검.
5. `checklist.md`·`task-plan.md`·`context-notes.md` 동기화와 독립 Evaluator 검수 의뢰(미완 항목 "G1 이후 코드 Evaluator 검수"와 병합 수행 권장).

## 6. 승인 요청 사항

- DEC-QMS-WEB-001~005(01-srs.md §7) 및 DEC-QMS-WEB-006(시드 확장) 사용자 승인.
- 사용자 승인 후 Claude 주 책임자 사후 추인 절차는 기존 g1-g2 노트 방식을 따른다.
