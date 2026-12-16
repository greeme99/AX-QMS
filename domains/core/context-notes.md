# CONTEXT NOTES (core)

작업 중 결정과 근거를 append한다. 사용자·Claude 승인 전 제안은 승인된 기준선과 구분한다.

## 2026-07-18. QMS G0 개발계획 초안

- 사용자 목표는 AX-Platform 설계 기준에 따른 최적의 QMS 구축이다.
- 05 통합개발계획은 QMS를 P3 Tier 3 Platform-Native 시스템으로 정의하고 검사기준·부적합·CAPA의 원본 Owner로 지정한다.
- 현재 ERP 프로토타입과 MES에 검사·NCR·CAPA 유사 기능이 있으나 승인된 QMS 목표 원본은 아니다. 기존 코드는 수정하지 않고 G3 전환·정합 대상 현행 자산으로 취급한다.
- QMS는 검사기준·검사 Lot·측정·판정·NCR·처분·CAPA·8D 원본을 관리하는 권고안을 작성했다.
- PLM은 Product·Revision·EBOM·ECO, MES는 생산실적·재작업 실행, WMS는 실물재고·Hold 실행, ERP는 Partner·거래·회계, CRM은 Claim 접수 원본을 유지한다.
- QMS는 품질 처분을 결정하고 실행 시스템은 소유 업무를 수행한 뒤 Event로 결과를 회신하는 경계를 제안했다.
- 초기 구조는 `AX-Platform/platform/apps/qms` 단일 배포 모듈러 모놀리스와 PostgreSQL `qms` 논리 스키마를 권고한다. 중앙 packages는 수정하지 않는다.
- 1차 MVP는 검사기준·검사·NCR·처분·CAPA·8D로 제안하고 SPC/SQC·공급사 품질평가 고도화는 후속으로 분리했다.
- DEC-QMS-001~006과 상태전이·역할·직무분리·E2E 후보가 승인되기 전에는 제품 코드를 만들지 않는다.
- 이번 작업은 `AX-QMS/domains/core` 문서로 제한하며 Claude 소유 자산, 다른 시스템, 중앙 packages를 변경하지 않는다.

## 2026-07-18. G0 계획 검증

- `context.md`, `task-plan.md`, `checklist.md`, `context-notes.md`, `g0-development-plan.md`의 존재·필수 기준선·승인 차단 문구 정적 검증이 통과했다.
- `AX-Platform/platform/apps/qms`가 존재하지 않아 승인 전 구현 차단 상태가 유지됨을 확인했다.
- `project-workflow`, `ponytail`, `ponytail-review` 사용을 기록했고 Learning Loop 구조 검증이 통과했다.
- Ponytail 검수에서 초기 Microservice 분리, SPC/SQC 고도화, AI Quality 기능, 중앙 Package 변경을 G0·MVP에서 제외했다. 추가 삭제 대상은 없어 `Lean already. Ship.`으로 판정했다.

## 2026-07-18. G0 상세설계와 계약 후보

- `g0-domain-design.md`에 Context Map, InspectionSpecification·InspectionLot·Nonconformance·CAPA Aggregate, 상태전이·역할·결정표 후보를 작성했다.
- QMS는 품질 판정과 처분을 소유하고 MES·WMS·ERP는 각자 실행을 소유한다. Hold·Release 요청과 실행 완료 Event를 분리했다.
- OpenAPI 3.1 후보는 30개 Operation이며 21개 쓰기 전체에 Idempotency-Key를 적용하고 `{id}` 상태변경에 If-Match-Version을 적용했다.
- 검사기준 Review 증적, NCR 원인분석, CAPA 제출, CAPA Action 완료 경로를 추가해 상태전이 후보의 실행 공백을 제거했다.
- 입력 스키마의 `additionalProperties`와 응답 `allOf` 충돌을 발견해 공통 Fields와 요청·응답 Wrapper로 분리했다.
- QMS 발행 Event 8종과 소비 Event 8종을 작성했다. 소비 Event는 중앙 등록, PLM Proposal, CRM Future Proposal을 구분했다.
- E2E-QMS-001~010과 DEC-QMS-007~012를 추가했다.
- YAML·OpenAPI·Event 정적 검증이 통과했고 결과를 `g0-contract-validation-evidence.md`에 기록했다.
- 상세설계와 계약은 Proposal이며 사용자·Claude·EA 승인 전 제품 코드와 중앙 Catalog를 변경하지 않는다.
- Ajv 2020으로 OpenAPI Component Schema 31개 컴파일이 통과했다. 계약 구조 검증은 Operation 30개, 쓰기 21개, 내부 Reference 39개, 발행·소비 Event 각 8종을 확인했다.
- E2E-QMS-001~010과 DEC-QMS-001~012 연속성, `apps/qms` 미생성, Learning Loop 검증이 통과했다.
- Ponytail Review 결과 초기 Microservice·Repository 추상화·SPC·AI·전용 Workflow Engine 추가 대상이 없어 `Lean already. Ship.`으로 판정했다.

## 2026-07-18. G0 독립 Evaluator 검수

- CAPA DRAFT가 생성 시 원인·효과성 기준을 강제하지만 수정 API가 없고 APPROVED→IN_PROGRESS 전이 경로도 없는 Lifecycle 단절을 발견했다.
- CAPA Create는 출처·기한만 강제하고 Draft PATCH, Submit 사전조건, `startCapa`를 추가했다.
- 측정 정정 ID·사유와 조건부 승인 사유·예외근거에 양방향 의존성을 적용했다.
- Containment·Disposition은 실행 시스템과 대상 Reference를 필수로 보강했다.
- 중앙 Event Catalog에는 QMS 요청 이후의 WMS 품질처분·MES 재작업·ERP 공급사반품 완료 회신이 없음을 확인했다.
- 실행 완료 Event 3종을 Platform Team Proposal Required로 추가하고 requestId, 상태, 회사 경계 최소 Payload를 정의했다. 중앙 packages는 수정하지 않았다.
- 검사 Lot의 PLANNED→READY는 외부 참조 해석 완료 시 내부 Projection 전이로 확정 후보를 명시했다.
- Ajv Schema 32개, OpenAPI Operation 32개·쓰기 23개·Reference 40개, 발행 Event 8종·소비 Event 11종·필수 회신 3종 검증이 통과했다.
- G0 Evaluator 판정은 Conditional Pass이며 DEC-QMS-001~013 승인 전 제품 구현을 차단한다.
- 공통 Fields 분리 후 응답의 업무 필수값 required가 누락된 것을 추가 발견해 Specification·Lot·NCR·CAPA·Action 응답을 보강했다.
- Ajv 긍정·부정 예제 9건으로 Draft CAPA, 빈 Patch, 측정값 단일형식, 정정 사유, 조건부 승인, 처분 대상, CAPA 응답 필수값을 검증했다.

## 2026-07-18. 사용자 승인과 구현 착수 게이트

- 사용자가 DEC-QMS-001~013 권고안 일괄 승인, 전체 Quality-to-Resolution MVP, 활성 건과 핵심 이력 전환 계획을 승인했다.
- 사용자 지시는 구현 착수를 요청하지만 승인된 실행계획은 Claude 주 책임자·EA Board의 G0 추인을 제품 코드 생성 선행조건으로 둔다.
- 중앙 ADR은 v1.5이며 ADR-017까지 편입돼 있다. QMS G0를 승인하는 ADR은 아직 없다.
- 현재 상태를 사용자 승인·Claude·EA 추인 대기로 기록하고 `apps/qms`와 중앙 `packages/event-schema`는 생성·수정하지 않았다.
- 추인 검토를 위한 `g0-ratification-request.md`와 Platform Team 전달용 `platform-event-registration-request.md`를 작성한다.
- 재검증 결과 OpenAPI 3.1 Operation 32개, 쓰기 23개 전부 Idempotency-Key 적용, 발행 Event 8종, 소비 Event 11종, 완료 회신 계약 3종, E2E 10종이 유지됐다.
- `apps/qms`와 `apps/qms-web` 미생성, 중앙 Package 비변경을 확인해 착수 차단을 유지했다.
- Learning Loop 검증이 통과했고 `project-workflow`, `ponytail`, `ponytail-review` 사용을 기록했다.
- Ponytail Review에서 두 요청서는 승인 주체와 전달 대상이 달라 분리를 유지했다. 추가 삭제 대상은 없어 `Lean already. Ship.`으로 판정했다.

## 2026-07-18. G0 사용자 승인 기준선과 사후 추인 이월

- Claude 주 책임자의 토큰 갱신 대기 중 작업 중단을 피하기 위해 사용자가 DEC-QMS-001~013과 G0 산출물을 임시 기준선으로 승인했다.
- `g0-user-authorization-note.md`에 사용자 승인 범위, 비간섭 경계, Claude 사후 검토 항목과 충돌 시 조정 절차를 기록했다.
- G0 판정은 `g0-gate-decision.md`의 User-Authorized Pass로 종료했다. 이는 G1 제품 코드 착수 승인이 아니다.
- OpenAPI와 E2E 문서는 사용자 승인 G0 기준선으로 상태를 갱신했다. Event 계약은 Platform Team 중앙 등록 전 Proposal 상태를 유지한다.
- Claude 소유 파일, 중앙 ADR, 중앙 Package와 다른 시스템은 변경하지 않았다.
- 재검증 결과 OpenAPI 기준선 버전 `0.1.0-g0-user-approved`, Operation 32개, 쓰기 23개 멱등성, 발행 Event 8종, 소비 Event 11종, 완료 회신 3종과 E2E 10종이 통과했다.
- G0 증적 문서 7종의 존재, `apps/qms`와 `apps/qms-web` 미생성, Learning Loop 검증 통과를 확인했다.

## 2026-07-18. G1·G2 사용자 착수 승인

- 사용자가 Claude 토큰 갱신 대기 중 G0 사용자 승인 기준선을 전제로 G1과 G2 Backend 개발 착수를 승인했다.
- `g1-g2-user-authorization-note.md`에 범위, 검증 기준, 비간섭과 Claude 사후 추인 절차를 기록했다.
- 기존 PLM의 QMS와 공통인 Platform-Native 인프라 패턴을 재사용하되 QMS 전용 Prisma Client와 업무 역할을 분리한다.
- 중앙 Event Catalog와 실브로커는 Platform Team 소유이므로 Log Adapter와 Outbox pending 경계까지만 구현한다.
- `AX-Platform/platform/apps/qms`에 QMS 전용 Prisma Client와 공통 인프라 4종, 검사기준·검사 Lot·Measurement·NCR·CAPA·Action 모델을 구현했다.
- OIDC·회사 경계·QMS 업무 역할, RFC 9457, DB Idempotency-Key 재생, If-Match-Version, AuditLog, Outbox, Inbox 모델과 Health·Readiness를 구현했다.
- OpenAPI 32개 Operation을 Controller에 정확히 연결하고 검사 자동 판정, FAIL 원자 NCR 생성, 측정 정정 계보, 직무분리, 특채 근거, NCR 실행 완료 차단과 CAPA 효과성 정책을 구현했다.
- Prisma 스키마 검증과 전용 Client 생성, TypeScript strict, Nest build, 정책·경계 테스트 5건이 통과했다. OpenAPI와 Controller 경로 32개 일치, 기존 PLM·WMS 타입체크 통과를 확인했다.
- pnpm 9 로컬 실행 파일 누락과 번들 pnpm 11의 자동 설치 충돌로 의존성을 네트워크 승인 후 `--ignore-scripts`로 복구했다. Prisma Client 생성은 별도 승인 실행으로 완료했다.
- Ponytail Review에서 Repository, Workflow Engine, Broker SDK와 신규 업무 추상화가 없음을 확인해 `Lean already. Ship.`으로 판정했다.
- G2 Backend는 구현됐으며 `apps/qms-web`, 실 PostgreSQL 통합 테스트, 완료 Event 소비 API와 Pilot Gate 6은 후속 작업으로 남는다.
- 이전 `declaration: true` 증분 캐시가 QMS 전용 Prisma 반환 타입 오류를 재현해 배포 앱의 선언 생성과 증분 빌드를 비활성화했다. 캐시를 사용하지 않은 strict 타입체크와 Nest build가 통과했다.
- 최종 검증에서 모든 새 TypeScript 파일의 첫 줄 한글 역할 주석, Prisma Validate, strict 타입체크, Nest build, 테스트 5건, OpenAPI 경로 32개 일치와 PLM·WMS 타입체크가 통과했다.
- 모노레포에는 Platform Team이 고정한 Next.js LTS 버전과 Unified Portal Shell이 아직 없어 `apps/qms-web`에서 임의 버전을 선택하지 않았다. Frontend 버전 기준 또는 Shell 계약 확정 후 구현한다.

## 2026-07-19 [비준 완료 — Claude 주 책임자 + EA] QMS G0 (06 ADR-019)

배포(apps/qms·스키마 qms)·소유권(검사기준·검사Lot·측정·판정·NCR·처분·CAPA·8D)·외부 참조 원칙(FK·JOIN·Dual Write 금지)·QMS 처분결정과 실행책임 분리 모두 정합해 승인. 06 ADR-019로 Baselined.

**Platform Team 처리 완료.** QMS 발행 9종 등록(`packages/event-schema/src/qms-events.ts`, v0.5.0). 제안 8종 + `customer-claim.status-changed.v1`(CRM 클레임 회신 경로 완결용) 추가.

**[정정 반영 요청 — QMS 조치 필요]** 소비 선언한 `com.ax.crm.claim.registered.v1`은 **존재하지 않는 이벤트**다. CRM 실제 발행 명칭 `com.ax.crm.customer-claim.received.v1`로 정정할 것(`contracts/qms-event-proposals.yaml`).

**[미등록 의존 4종 — 소유자 배정]** 아래는 생산자가 아직 발행하지 않아 등록 보류. Mock으로 개발하고 Owner 발행 후 실 Adapter 전환.
- `com.ax.erp.supplier-return.completed.v1` → ERP(MM 착수 시)
- `com.ax.mes.rework.completed.v1` → MES
- `com.ax.wms.quality-disposition.executed.v1` → WMS(Codex) — QMS 처분 실행 회신
- `com.ax.plm.revision.released.v1` → PLM G1(ADR-017 승인분)

## 2026-07-21. 승인 후 Pending 정리 착수

- 06 ADR-019 비준 결과를 미반영 체크리스트와 G0 승인 문서에 동기화한다.
- Claude 정정 요청에 따라 QMS 소비 Event 오기 `com.ax.crm.claim.registered.v1`를 중앙 등록 명칭 `com.ax.crm.customer-claim.received.v1`로 교체한다.
- 06 ADR-020에 따라 Wave 1 완료 증적 전 QMS Web과 후속 Gate 신규 착수는 제외한다.
- 소비 Event 명칭과 상태를 `com.ax.crm.customer-claim.received.v1`, `REGISTERED`로 정정하고 관련 등록 요청서의 조치 상태를 완료로 바꿨다.
- ADR-019 비준과 G1 착수 상태를 Context·Task Plan·승인 문서·체크리스트에 반영했다.
- QMS Prisma Validate, TypeScript strict, Nest build와 테스트 5건이 통과했다.
- Web, G1 이후 독립 코드 Evaluator, 실 완료 Event Adapter와 Pilot Gate는 이번 계약 정리 범위 밖의 잔여 항목이다.

## 2026-07-26 R-6 Event Archive QMS 착수

- 문서 26 §3.1·§5를 기준선으로 사용한다. Archive는 QMS 발행 Event의 소비자가 아니며 C-2 소비자 확정·부채 판정에는 반영하지 않는다.
- QMS의 승인 전 Broker는 계속 `log`다. Archive 전달은 별도 배치에서 `archived_at`만 갱신하고, 업무 전달 상태인 `published_at`와 `attempts`를 공유하지 않는다.
- Archive 수집은 개발 `AUTH_MODE=dual`에서만 런타임 검증한다. QMS 전용 서비스 계정 계약은 미확정이므로 PLM 전용 자격증명을 재사용하지 않는다.

## 2026-07-26 R-6 Event Archive QMS 정적 검증

- QMS Outbox Prisma에 `archivedAt`을 추가하고, Broker `log` 전달과 분리된 `ArchiveRelay`를 2초 주기로 실행한다. Archive 배치는 `archived_at`만 갱신한다.
- Archive HTTP 503은 상태 갱신 없이 남고, 200 재시도는 `archivedAt`만 갱신하는 테스트로 고정했다. 업무 `publishedAt`·`attempts`에는 Archive 코드가 접근하지 않는다.
- Prisma validate와 QMS build·테스트 7건이 통과했다.
- QMS 서비스 계정 IAM 계약 전 운영 활성화는 보류한다. Archive는 P-B9상 소비자가 아니며 C-2 소비자 확정에 영향을 주지 않는다.

## 2026-07-26 R-6 Archive IAM 정합화

- Claude가 확정한 `svc-event-archive` 서비스계정 기준에 맞춰 Archive Relay를 client_credentials 토큰과 exp-30s 캐시 방식으로 정합화했다. QMS 기본 4040은 기동 중인 PLM과 충돌해 런타임 기동은 하지 않았다.
- Archive는 P-B9상 소비자가 아니며 C-2 소비자 확정에 영향을 주지 않는다.

## 2026-07-29 R-7·R-8 착수

- 문서 24 §5-2·§5-3과 문서 20 §3.2를 기준선으로 확인했다. QMS OIDC 관통은 `qms:engineer`·`qms:reviewer`·`qms:approver`의 서로 다른 `sub`가 필요하며, CRM·QMS 기본 포트는 각각 4060·4070이다.
- QMS의 상태 전이 발행은 `activateSpecification`에서 발생한다. dual 모드는 단일 `dual-mode` 주체라 review와 activate의 SoD를 통과할 수 없으므로 우회하지 않는다.
- Claude 소유 `wave-crm-qms-archive-verify.sh`는 QMS가 OIDC로 기동된 경우 업무 API 요청에 Bearer 토큰을 전달하지 않는다. 따라서 하네스 무수정 실행은 401 또는 dual SoD SKIP으로 끝나며, 하네스 PASS는 Claude가 토큰 주입을 추가한 뒤에만 판정할 수 있다.
- 이번 변경은 QMS 앱과 명시 배정된 Keycloak 개발 시드, CRM·QMS 설정에만 제한한다. Event Archive는 P-B9상 소비자가 아니며 소비자·부채 판정에 반영하지 않는다.

## 2026-07-29 R-7·R-8 검증 결과

- `seed-qms-actors.sh`는 개발 Keycloak에서 `OK 31 · FAIL 0`으로 완료했다. `qms.engineer`·`qms.reviewer`·`qms.approver` 토큰은 모두 `company_code=1000`, 해당 QMS 업무 역할과 서로 다른 `sub`를 가졌다.
- QMS를 `AUTH_MODE=oidc`, 4070으로 기동하고 업무 API만 사용해 검사기준 생성·submit·review·activate를 실행했다. 생성자의 review는 403이고, 분리된 reviewer·approver 전이는 성공했다. 생성된 `com.ax.qms.inspection-specification.activated.v1`은 `qms.outbox`와 `archive.event_log`가 event_id·type으로 1건 일치했고 미보관은 0건이었다.
- `assertDifferentActor`는 `ForbiddenException`을 내도록 정정해 SoD 위반이 500이 아닌 403으로 반환된다. 분리 승인자의 DRAFT activate로 예기치 않은 500 경로를 확인했고, 예외 필터는 요청 메서드·경로와 스택을 로그에 남겼다.
- CRM·QMS 기본 포트를 문서 20 §3.2에 맞춰 4060·4070으로 정정했고 CRM 20건·QMS 8건 회귀 테스트가 통과했다.
- Claude 소유 `wave-crm-qms-archive-verify.sh`는 수정하지 않고 실행했다. CRM은 통과했으나 OIDC QMS 요청에 Bearer 토큰을 넣지 않아 `PASS 9 · FAIL 1`, `Bearer token is required`가 발생했다. QMS 현재 상태 보관 조인 자체는 1건·type 불일치 0건으로 통과했다. 하네스가 engineer·reviewer·approver 토큰을 각 상태 전이에 주입하기 전에는 "하네스 무수정 PASS" 인수 기준을 만족할 수 없다.
- Archive는 P-B9상 소비자가 아니며, 위 실보관 결과는 소비자·부채 등급·관통 판정으로 집계하지 않는다.

## 2026-07-29 QMS Web Workbench 착수

- 사용자가 QMS Web 구축을 별도 작업으로 명시 승인했다. 기존 Wave 1의 Web 동결 기록보다 현재 승인이 우선한다.
- 범위는 `apps/qms-web`의 검사기준 Workbench와 Inspection Lot·NCR·CAPA 읽기 현황이다. 원본 생성, 처분 실행, MES·WMS 호출과 Event 계약 변경은 포함하지 않는다.
- 포트 3004와 QMS API `http://127.0.0.1:4070/api/v1`을 사용한다. 서버 토큰·정적 Bearer·사용자 토큰 저장은 금지하고 브라우저 세션에만 토큰을 보관한다.
- 검토와 활성화는 서로 다른 QMS 역할 토큰을 사용하도록 화면에서 분리 안내한다. SoD 판정은 기존 QMS API가 수행하므로 화면은 우회 경로를 제공하지 않는다.

## 2026-07-29 QMS Web Workbench 완료

- `AX-Platform/platform` 커밋 `867a884`에서 `apps/qms-web`을 포트 3004으로 추가했다. 동일 출처 프록시는 `QMS_API_BASE_URL` 또는 기본 `http://127.0.0.1:4070/api/v1`로만 요청을 전달한다.
- 화면은 Engineer의 검사기준 생성·제출, Reviewer의 검토, Approver의 활성화를 분리 안내하고 `If-Match-Version`과 Idempotency-Key를 기존 API에 전달한다. 활성화는 검토자가 기록된 기준에만 표시한다.
- Inspection Lot·NCR·CAPA는 읽기 현황만 제공한다. 외부 원본 생성, 처분 실행, MES·WMS 제어, Event 계약·소비자 판정은 변경하지 않았다.
- `pnpm --filter @ax/qms-web typecheck`, `pnpm --filter @ax/qms-web build`, `Test-LearningLoop.ps1`, `GET http://127.0.0.1:3004/`, `GET /api/qms/health`가 모두 통과했다. Health는 `ax-qms`·`ok`을 반환했고 현 개발 dual 기동에서 검사기준 목록 프록시도 200을 반환했다.
- Ponytail 검토는 기존 Web 패턴·브라우저 표준 API·고정 프록시만 재사용한 최소 구성으로 확인했다. 신규 의존성, 토큰 저장소, 역할 우회 계층, 외부 업무 실행 화면은 추가하지 않아 `Lean already. Ship.`으로 판정했다.

## 2026-07-29 MES 룩앤필 정렬 착수

- 사용자가 제공한 MES 화면과 동일한 업무 포털 룩앤필을 PLM·WMS·CRM·QMS Web에 적용하도록 명시 승인했다.

## 2026-07-29 MES 룩앤필 정렬 완료

- QMS Web에 2단 네이비 헤더, QMS 좌측 업무 메뉴, 밝은 캔버스와 상태 KPI 카드 스타일을 적용했다. 검사기준 SoD API와 브라우저 세션 토큰 보관 방식은 변경하지 않았다.
- `pnpm --filter @ax/qms-web typecheck`, 프로덕션 빌드, Learning Loop, 포트 3004 렌더링을 확인했다. Ponytail 검토 결과 신규 의존성·공용 추상화 없이 기존 앱 범위만 바꾼 최소 변경이므로 `Lean already. Ship.`으로 판정했다.
- 이번 QMS 변경은 Web 레이아웃·CSS에 한정한다. API 프록시, 검사기준 SoD 업무, OIDC 토큰 세션 보관, Event·DB·도메인 계약은 변경하지 않는다.

## 2026-09-10 G2 Web 확장 기획 산출물 작성

- 사용자가 7단계 절차(SRS → PRD/FS → IA → 와이어프레임 → UI 디자인 → 개발 → 테스트) 준수와 풀 세트 산출물 작성을 지시했다. 대상은 체크리스트 잔여 항목인 QMS 포탈 Web(G2 Web 확장: 검사실행·NCR·CAPA 업무 화면, Queue·Board·Traceability·Audit 증빙)이다.
- `domains/core/g2-web/01-srs.md ~ 07-test-plan.md` 7종을 작성했다. G0 기준선(06 ADR-019)·`g0-domain-design.md` 불변식·기존 Web 규약(포트 3004, 동일 출처 프록시, 세션 토큰, MES 룩앤필)을 상위 기준으로 유지했다.
- 화면은 판정·SoD·불변식을 복제하지 않고 서버 판정을 안내·전달만 한다. Queue·Board는 신규 서버 API 없이 기존 목록 API 필터·클라이언트 집계로 1차 구현한다(YAGNI).
- Mock 실행 회신은 "개발 데이터" 배지로 구분해 Audit 증빙과의 혼동을 차단한다. P-B5·P-B6 준수를 테스트 판정 기준에 명시했다.
- 승인 요청 DEC-QMS-WEB-001~006을 신설했다. 승인 전 `apps/qms-web` 확장 구현에 착수하지 않는다. Backend·중앙 packages·Event Catalog·타 도메인은 변경하지 않았다.
- 문서 상호 참조(REQ·DEC·F1~F8·파일명) 정적 검증이 통과했고 checklist.md에 진행 상태를 동기화했다.

## 2026-09-10 프로젝트 폴더 이동

- 사용자 지시로 `C:\Users\harry.kim\Downloads\Workspace\AX-QMS`를 상위 워크스페이스 `C:\Users\harry.kim\Downloads\AX-Portal\AX-QMS`로 전체 이동했다(73개 파일, diff 무결성 검증 통과).
- 이동 위치는 AX-Portal `.gitmodules`에 등록된 AX-QMS 서브모듈 경로와 일치한다. 이동한 사본에는 `.git`이 없으므로 서브모듈로 커밋하려면 `git clone https://github.com/greeme99/AX-QMS.git` 후 작업본 반영 또는 폴더 내 `git init`+원격 연결이 별도로 필요하다.
- 폴더 내 모든 설정(.claude, .claude-plugin, .Codex)과 문서는 상대 경로만 사용해 수정 없이 유효하다. 문서가 참조하는 `../CLAUDE.md`, `../AGENTS.md`는 이동 후 정상 해석된다.
- `../Project_document`, `../AX-Platform`은 서브모듈 미초기화로 비어 있고 `../AX-PLM`은 폴더가 없다. 기준선 문서 참조는 `git submodule update --init` 후 유효해진다. 경로 자체는 정합하므로 문서 수정은 불필요하다.

## 2026-09-11 신규 구축 계획 승인과 Phase 0 완료

- 사용자가 DEC-QMS-WEB-001~006 권고안을 일괄 승인하고, 오픈소스 기반 자체 QMS 확장 구축 계획(포탈 연동 Mode A + 단독실행 Mode B)을 승인했다. 신규 결정은 DEC-QMS-WEB-007~013으로 `g2-web/g2-web-approval.md`에 기록했다.
- 확장 비전. IQC→공정→OQC, MRB(수리·재작업·폐기)+출하 차단, 시리얼 Traceability(재귀 CTE), ISO 9001/IATF 16949 감사 대응(문서관리·전자서명 레코드), 바코드/QR(bwip-js·jsQR), 교정 관리, Slack/Telegram 무료 알림, Metabase BI/SPC, 5분 모의감사 드릴.
- 아키텍처 결정. 신규 앱 없이 `apps/qms`·`apps/qms-web` 확장(형제 모듈 document·calibration·notification·labeling). Camunda 도입 안 함(YAGNI, 정책 계층 교체 경로 유지). 데모 인증은 mock이 아닌 데모 realm import Keycloak. 신규 이벤트는 카탈로그 확장 승인 전 발행 보류.
- Phase 0 완료. `seed-qms-actors.sh`를 5-actor(qms.inspector·qms.effectiveness-reviewer 추가)로 확장하고 SoD 고유 sub 판정을 5로 정정했다. Keycloak 재기동 시 재실행으로 검증 예정.

## 2026-10-12 Phase 1 W1~W7 웹 화면 구현

- `apps/qms-web`을 단일 Workbench에서 IA(03-ia.md) 기준 다중 화면 포탈로 전환했다. 경로는 `/`(Board)·`/my-work`·`/specifications[/id]`·`/inspection-lots[/id]`·`/nonconformances[/new|/id]`·`/capas[/new|/id|/id/8d]`·`/traceability[/caseId]`·`/audit[/case/caseId]`·`/session`이다. 기존 `qms-workbench.tsx`는 화면 분리로 대체되어 삭제했다.
- W1 공통. `lib/api.ts`(세션 토큰·Idempotency-Key·If-Match-Version·RFC 9457 파싱 일원화), `lib/status.ts`(상태 라벨·색 단일 매핑, ExecutionStatus는 문자열 충돌로 별도 라벨), `components/ui.tsx`(뱃지·Stepper·오류 배너·타임라인·포커스 트랩 모달·개발 데이터 배지), `components/portal-shell.tsx`(MES 룩앤필 공통 프레임, 인쇄 경로는 프레임 제외).
- 승인 결정 반영. Queue·Board·Traceability 검색은 기존 목록 API 클라이언트 집계(DEC-002·003), 증빙은 print CSS(DEC-004), Mock 실행 회신은 개발 데이터 배지(DEC-005). 신규 런타임 의존성 0건, 미니차트는 자체 SVG.
- 프록시에 PATCH(검사기준·CAPA 수정 Operation)를 추가했고 502 응답에 detail을 넣었다. 그 외 헤더 화이트리스트·업스트림 고정은 변경하지 않았다.
- 검증. `pnpm --filter @ax/qms-web typecheck`·`build`(20 라우트) 통과, Backend 회귀 8/8 통과. 로컬에 Postgres·Keycloak·Docker가 없어 scratchpad의 Mock API(4070)로 프록시 경로를 검증했다. NCR 종결 차단(실행 회신 미완료), 역할 미보유 버튼 비활성+사유, 필수 측정 누락 시 완료 차단, 정정 계보 원기록 보존 표시, 409 재조회 배너, 403 SoD 배너, Idempotency-Key·If-Match-Version 전달, 증빙 팩 7항목·쓰기 버튼 0건을 확인했다.
- 한계. 실 백엔드 E2E(07-test-plan 전체)는 미검증이다. 판정·SoD 서버 동작은 G1·G2에서 검증된 기존 API에 위임하며, 화면 단독 PASS로 간주하지 않는다(P-B6). Audit 7번 항목은 AuditLog 조회 API가 없어 엔티티 시각·행위자 요약으로 갈음했다.

## 2026-10-12 Phase 2 포탈 SSO(Mode A) 구현

- Keycloak. `seed-web-sso-clients.sh`에 공개 클라이언트 `ax-qms-web`(:3004, PKCE S256, ax-claims 기본 scope)을 추가했다. 포탈 판정 매퍼(`entitled-systems`·`portal-roles`)는 `ax-platform-web` 클라이언트 전용이었으므로 `seed-portal-rbac.sh`가 `ax-qms-web`에도 같은 매퍼를 붙이도록 확장했다. `check-sso-login.sh`는 `AX_SSO_CLIENT`로 검사 대상 클라이언트를 지정할 수 있게 했다(기본값 유지).
- Web. `lib/sso.ts`가 포탈 `sso.js`의 PKCE 흐름을 이식했다. 진입 시 `prompt=none` → 3-티어 판정(`lib/sso-policy.ts`) → SSO 대상이 아니면 `prompt=login` 재인증(개별 로그인, 자체 인증 없이 Keycloak 재인증으로 구현). 탭 단위 silent 1회 가드로 리다이렉트 루프를 막고, StrictMode 이중 effect에서 code를 두 번 교환하지 않도록 1회 실행을 보장했다. `components/sso-gate.tsx`가 인수 완료 전 업무 화면 렌더링을 막는다. 수동 토큰 붙여넣기는 제거하고 `/session`을 사용자 전환·로그아웃 화면으로 바꿨다.
- API. `OIDC_ALLOWED_AZP`(쉼표 목록)를 설정하면 QMS API가 허용 클라이언트 토큰만 받는다. `@ax/auth` parseClaims가 azp를 보존하지 않아 서명 검증 통과 후 payload에서 직접 읽는다. 미설정 시 기존 동작 그대로다. 권장값은 `ax-qms-web,ax-qms-api`(하네스 direct grant 호환).
- 계획 대비 단순화 2건. (1) Refresh Token을 httpOnly 쿠키·라우트 핸들러 대신 메모리에만 둔다. 리로드 시에는 Keycloak 세션으로 silent 재인수되므로 서버 측 토큰 처리가 불필요하고 NFR-W-003(서버 토큰 저장 금지)과도 충돌하지 않는다. (2) 프록시의 `@ax/auth` 재검증 대신 API에서 azp를 검증한다. API가 신뢰 경계이며 ERP·R&D P0-2 패턴과 같고, qms-web에 jose 의존을 추가하지 않는다.
- 검증. Backend 11/11(azp 3건 추가), Web 단위 7/7(Node 타입 스트리핑, 신규 의존성 0), typecheck·build 통과. 실 Keycloak이 없어 scratchpad Mock IdP(8081)+Mock API(4070)로 브라우저 E2E를 확인했다. 세션 없음 → 로그인 안내(딥링크·쿼리 보존), 티어1·티어2 무입력 진입, 티어3 재인증 후 개별 로그인 표시, PKCE verifier·redirect_uri 일치, API Bearer azp=ax-qms-web, 401 → refresh → 동일 요청 재시도, 로그아웃 후 토큰 제거·로그인 안내 복귀.
- 한계. 실 Keycloak 26에서의 매퍼·CORS·logout 확인 페이지 동작은 미검증이다. Keycloak logout은 id_token_hint 없이 호출하므로 확인 화면이 한 번 표시될 수 있다.

## 2026-10-12 Phase 2 보안 검토(security-reviewer)와 반영

- High 없음. 이번 변경분 4건을 반영했다. (1) 운영(`NODE_ENV=production`, `AUTH_MODE=oidc`)에서 `OIDC_ALLOWED_AZP`가 비면 기동을 거부한다(fail-open 방지). (2) `?error=` 콜백도 pending state와 대조해 이 탭이 시작한 요청만 처리하고, 외부 입력인 `error_description`은 표시하지 않고 형식 검증된 error 코드만 쓴다. (3) 프록시가 빈·`.`·`..` 세그먼트를 400으로 거부한다(Next 정규화와 별개의 이중 방어). (4) 토큰 교환 전에 콜백 URL을 정리하고 `Referrer-Policy: no-referrer`를 적용했다.
- 재검증. Backend 12/12, Web 7/7, typecheck·build 통과. Mock IdP로 위조 오류 링크 무시 후 정상 SSO 진입, `..` 경로 업스트림 미도달, Referrer-Policy 헤더를 확인했다.
- 미반영(후속 결정 필요). aud 검증(`ax-qms-web` audience mapper + `OIDC_AUDIENCE` 필수화), redirect_uri 고정 콜백 경로와 Keycloak redirectUris 정확 URI 축소(`seed_client` 공용 함수가 모든 클라이언트에 `origin/*`을 쓰므로 플랫폼 공통 변경), CSP 도입(Next 인라인 스크립트 nonce 필요), Refresh Token 회전(동시 갱신 직렬화 동반).
- 기존 이슈(이번 변경 범위 밖, 보고만). `seed-portal-rbac.sh`의 임시 통일 계정 기본 비밀번호와 portal-admin 부여, Keycloak 관리자 `admin/admin` 기본값(루트 checklist의 임시 자격증명 정리 항목과 동일 계열), `platform.ts` Idempotency scope에 actor(sub) 미포함.
- 설계 확인. 3-티어 판정은 SSO UX 정책이며 API는 `entitled_systems`를 강제하지 않는다. 최종 권한 경계는 QMS 역할(`qms:*`)과 서버 SoD다.

## 2026-10-12 Phase 3 바코드/QR + 제품 이력(Genealogy) 구현

- 경계 결정. 계획의 `SerialUnit`(QMS 시리얼 마스터)은 G0 기준선(context.md "WMS의 Lot·Serial 원본 변경 금지", 외부 식별자 참조만 허용)과 충돌하므로 채택하지 않았다. 대신 `TraceLink`(상위 ← 하위 투입, `sourceSystem/referenceType/referenceId` 값 참조만, append-only)를 두고 정정은 `voidsLinkId` 무효 기록으로 남긴다. 외부 FK·JOIN·Dual Write 없음.
- 계약. OpenAPI를 `0.2.0-genealogy`로 올리고 3 Operation을 추가했다(`POST /trace-links` inspector, `POST /trace-links/{id}/void` engineer, `GET /trace-links/trace`). 기존 32 Operation 계약 테스트는 그대로이며 별도 `GenealogyController`로 분리했다. 신규 이벤트는 중앙 카탈로그 미등록이라 발행하지 않는다.
- 동작. 재귀 CTE가 활성 연결만 따라가며 경로 배열로 순환을 끊고 depth 상한+1까지 조회해 `truncated`를 알린다(기본 10, 최대 20). 등록 시 자기참조·구분자 422, 활성 중복 409, 순환 422. 노드마다 lotNo·serialNo 값으로 검사 Lot(판정·기준 개정·검사원)을, 영향 참조 ID 또는 해당 검사 Lot으로 NCR을 상관 연결한다. 연결·무효화는 같은 트랜잭션에서 AuditLog에 남는다.
- 계획 대비 변경. 라벨 페이로드는 원본 시스템을 담도록 `QMS1|시스템|유형|번호`로 확장했다. 바코드 해석 API는 YAGNI로 두지 않고 클라이언트에서 형식을 해석한다. 카메라는 내장 BarcodeDetector 우선, 미지원 시 jsQR(QR 전용) 지연 로딩. 의존성은 DEC-QMS-WEB-007 승인분 `bwip-js ^4.11.4`(MIT)·`jsqr ^1.4.0`(Apache-2.0) 2건이며 TypeScript가 브라우저 빌드 타입을 쓰도록 qms-web tsconfig에 `customConditions: ["browser"]`를 더했다.
- Web. `/genealogy`(스캔 → 역추적·순추적 트리, 요약 건수, 투입 부품 등록, 무효화 모달), `/labels`(100×50mm 라벨 인쇄 전용 뷰, 판정 상태 표기), 검사 Lot 상세 "라벨 인쇄·사용처 추적", NCR 상세 "영향 범위(사용처)", Traceability 검색의 QMS 라벨 직행. 900px 이하에서 좌측 메뉴는 숨겨지는데 그리드 열이 남아 본문이 250px에 갇히던 기존 CSS를 1열로 바로잡았다(태블릿 대응).
- 검증. Backend 17/17(정책·그래프·계약 5건 추가), Web 11/11, typecheck·build 통과. scratchpad의 embedded PostgreSQL 17 + RS256 Mock Keycloak + 실제 QMS API(OIDC, azp 허용 목록)로 API E2E 12/12를 통과했다(G0 SoD·자동판정·NCR·Idempotency 포함, 부품 200종 역추적 81~99ms). 브라우저에서 USB 스캐너 입력 → 역추적 트리, 검사원 연결 등록, 사용자 전환 후 엔지니어 무효화, 라벨 QR·Code128 렌더링, 태블릿 768px 배치를 확인했고, bwip-js 생성 QR을 jsQR로 해독해 페이로드 왕복(한글 포함)을 확인했다. E2E 스크립트와 Mock Keycloak은 `apps/qms/tests/e2e/`로 보존했다.
- 발견(범위 밖, 보고). 기존 G2 백엔드는 검사기준 제출·검토, Lot 생성·시작, NCR 생성·격리·원인분석·종결, CAPA 생성·수정·전이·Action에 AuditLog를 남기지 않는다(실 DB 집계로 확인). ISO 9001/IATF 감사추적 요건상 보완이 필요하다. `assertTransition`이 일반 Error를 던져 잘못된 상태전이가 409가 아닌 500이 되는 기존 문제도 남아 있다.
- 미검증. 실 Keycloak 26, 실 태블릿 카메라(BarcodeDetector), 라벨 프린터 실물 출력. 카메라는 HTTPS·localhost에서만 동작한다.

## 2026-10-12 Phase 4 문서관리(Document Control) 구현

- 범위(DEC-QMS-WEB-009). `src/document` 모듈에 `ControlledDocument`(문서번호·분류)·`DocumentVersion`(개정·상태·파일 메타·서명자)·`DocumentSignature`(전자서명, append-only)를 두었다. OpenAPI를 `0.3.0-documents`로 올리고 11 Operation을 추가했다(목록·등록·상세·새 개정·파일 업로드·다운로드·제출·검토·승인·발효·폐지). 전체 46 Operation.
- 상태와 직무분리. DRAFT → IN_REVIEW → APPROVED → EFFECTIVE → SUPERSEDED|OBSOLETE. 승인과 발효를 분리해 교육 후 발효 관행을 따른다. 작성(제출자)·검토자·승인자는 서로 달라야 하며 한 사람이 세 역할을 모두 가져도 서버가 403으로 막는다. 진행 중 개정은 문서당 1개, 발효 시 이전 발효본은 같은 트랜잭션에서 SUPERSEDED가 된다. 상태 변경은 `updateMany(id, version)` 낙관적 잠금으로 경합 시 409다.
- 전자서명. 로그인 세션의 서명자 sub·사용자명·역할·의미(AUTHORED·REVIEWED·CHANGES_REQUESTED·APPROVED·RELEASED·OBSOLETED)·의견과 서명 시점 본문 SHA-256을 함께 기록한다. 모든 변경은 AuditLog와 같은 트랜잭션이다(실 DB 집계로 CREATE·UPLOAD·SUBMIT·REVIEW·REJECT·APPROVE·RELEASE·SUPERSEDE·OBSOLETE 확인).
- 파일. multer(`@nestjs/platform-express` 기존 의존성) 메모리 업로드, 확장자 허용 목록으로 MIME 결정(클라이언트 Content-Type 불신), 저장 경로는 `회사/문서ID/개정ID.bin`으로 사용자 입력 미사용, 임시 파일 후 rename 원자 쓰기, 상한 `DOCUMENT_MAX_BYTES`(기본 20MB). 제출·발효·다운로드 시 저장 해시를 재검증해 변조·손상이면 409. 운영에서는 `DOCUMENT_STORAGE_DIR` 필수(영속 볼륨). 신규 런타임 의존성 0.
- 현장 노출. engineer·reviewer·approver가 아니면 목록·상세에 발효본만 포함하고, 그 외 개정 파일은 404로 존재를 숨긴다. Web은 현장 역할에게 서명 버튼을 표시하지 않는다.
- 발견·수정. busboy가 multipart 파일명을 latin1로 해석해 한글 파일명이 깨지는 문제를 E2E로 발견해 `decodeMultipartName`으로 복원했다. 문서 상태 `EFFECTIVE`·`APPROVED`가 CAPA 라벨과 겹쳐 문서 전용 라벨(`documentMeta`)과 Stepper 라벨 주입을 추가했다. Web 프록시가 본문을 텍스트로 전달해 바이너리 업로드가 깨지던 구조를 arrayBuffer 전달로 바꾸고 PUT·파일 응답 헤더를 허용했다.
- 검증. Backend 25/25(문서 정책 8건 추가), Web 11/11, typecheck·build 통과. 실 PostgreSQL + RS256 Mock Keycloak + 실제 QMS API로 문서 E2E 10/10과 기존 API E2E 12/12 회귀 통과. 브라우저에서 UI 문서 등록 → 한글 파일 업로드(브라우저 SHA-256과 서버 값 일치) → 작성 서명(해시 표시) → 검사원 전환 시 발효본만 표시·서명 버튼 미노출 → 프록시 다운로드 무결성 일치를 확인했다.
- 한계. 서명 시 재인증(비밀번호 재입력)은 하지 않는다(사용자 요구는 로그인 세션 기반). 21 CFR Part 11 수준이 필요하면 서명 직전 Keycloak `prompt=login` 재인증을 추가한다. 발효본 단일성은 트랜잭션으로 보장하며 DB 부분 유니크 인덱스는 두지 않았다. 신규 이벤트(`document.effective`)는 중앙 카탈로그 미등록으로 발행하지 않는다.

## 2026-10-12 Phase 4 보안 검토(security-reviewer)와 반영

- High 없음. 이번 모듈에서 생긴 Medium 4·Low 4건을 반영했다. (1) 개정 생성·발효를 문서 행 `SELECT … FOR UPDATE`로 직렬화해 진행 중 개정·발효본이 둘 생기는 경합을 막았다(동시 생성 3건 중 1건만 201, E2E). (2) 저장 키를 `회사/문서/개정/SHA-256.bin` 내용 주소로 바꾸고 같은 키는 덮어쓰지 않으며, DB 반영(버전·DRAFT 조건 updateMany)이 실패하면 새 파일만 지운다. 반려 전 서명된 초안 파일이 보존된다(E2E). rename 실패 시 임시 파일을 정리한다. (3) `uploadedBy`를 기록하고 현재 파일을 올린 사람만 작성 서명(제출)할 수 있게 해 대리 제출로 업로더가 검토자로 빠져나가는 2인 공모를 막았다. 발효자도 작성자·검토자와 달라야 한다. (4) Web 프록시는 Authorization이 없으면 본문을 읽기 전에 401, Content-Length가 없으면 411, 상한(`QMS_PROXY_MAX_BODY_BYTES`, 기본 21MB) 초과면 413을 반환한다.
- Low 반영. 현장 역할 응답에서 서명 의견·sub를 빼고 `{meaning, signerName, role, signedAt, contentSha256}`만 보내며 작성·검토·승인자 sub는 null. `platform:admin`을 문서 담당으로 간주해 `hasRole`과 판정을 일치시켰다. 파일명 제어·양방향(U+202E 등) 문자 거부, 확장자별 시그니처(PDF·ZIP·PNG·JPEG, txt는 NUL 금지) 검사, 다운로드 응답 `Content-Security-Policy: default-src 'none'; sandbox`(프록시 전달 포함).
- 미반영(공용 코드·후속). Idempotency 해시에 multipart 파일이 포함되지 않고 scope에 actor가 없다(`common/platform.ts` 공용, 같은 키 재사용 시 이전 응답 재생. 키는 UUID라 악용 조건은 높음). AV 스캔 훅. `AUTH_MODE=dual`의 무토큰 통과(개발 전용, 운영은 차단).
- 재검증. Backend 27/27, Web 11/11, typecheck·build 통과. 실 PostgreSQL 문서 E2E 11/11(대리 제출 403·작성자 발효 403·위장 파일 422·이전 파일 보존·현장 응답 축소·동시 개정 직렬화 추가), 기존 API E2E 12/12. 프록시 직접 호출로 401·413·411, 브라우저 경유 한글 업로드·위장 파일 422·CSP 헤더·해시 일치를 확인했다.


## 2026-11-05 P1 부적합 입력 고도화 구현 (DEC-QMS-WEB-015·016)

- 범위. `src/defect` 모듈에 `DefectCode`(유형)·`DefectLocation`(위치) 회사별 카탈로그(비활성화만, 삭제 없음), NCR `defectCodes[]`·`defectLocation`·`quantity`, `NcrAttachment`(문서 저장소 재사용, 내용 주소·SHA-256), Pareto·추세 분석 API(`groupBy` 4종·`bucket` 일/주/월, 회사 시간대 일 경계), 스캔 기반 다건 NCR 일괄 생성(전부 성공 또는 전부 롤백)을 두었다. OpenAPI `0.4.0-defects`.
- Web. `/defect-catalog`, NCR 등록·상세의 코드 선택기(칩)·증적 파일, `/nonconformances/analytics`(Pareto 막대 + 누적선, 추세 막대), `/nonconformances/bulk`(스캐너 연속 입력). 의존성 추가 0.
- 계획 대비 변경. (1) 첨부 허용 형식은 DEC-016의 CSV 대신 문서관리와 같은 목록(PDF·PNG·JPEG·TXT·DOCX·XLSX·PPTX)이다. 시그니처 검사를 그대로 재사용하기 위해서다. (2) 수동 NCR 생성도 AuditLog CREATE와 `qms.nonconformance.raised` Outbox를 남긴다(기존 공백 보완). (3) `RequireQmsRole`을 다중 역할로 확장했다.
- 검증. Backend 단위·실 PostgreSQL `defect-e2e` 통과, Web typecheck·build·화면 확인.

## 2026-11-05 P1 보안 검토(security-reviewer)와 반영

- 반영. 첨부 열람을 engineer·inspector·reviewer·approver로 제한(viewer 403, Web은 목록을 숨기고 안내), NCR당 첨부 20건 상한과 같은 SHA 재업로드 시 기존 행 반환(`@@unique(nonconformanceId, fileSha256)`), 분석 원본 행 5만 건 초과 422, 수량 정규식(음수·지수 표기 거부), `UNCODED` 예약 코드 금지, 존재하지 않는 검사 Lot 참조 422, 외부 참조 필드 길이 128, 카탈로그 중복 409, 빈 수정 400, `If-Match-Version` 정수 범위 검사.
- Web. 분석 화면의 `groupBy`·`bucket`·`sourceType`을 허용 목록으로 거르고 URLSearchParams로 조립, 파일 선택 시 Idempotency 키 교체, 내려받은 파일의 SHA-256을 브라우저에서 직접 계산해 저장 당시 값과 대조(이전에는 서버 헤더 값을 그대로 "일치"로 표시했다. 문서 화면도 같이 정정).
- 미반영(O1·O3·P11로 이월). 첨부 DB 반영 실패 시 고아 blob GC, 분석 SQL 집계 전환, 카탈로그 비활성화와 NCR 생성 사이 TOCTOU(영향 낮음).

## 2026-11-05 P2 실시간 SPC 구현 (DEC-QMS-WEB-017·018)

- 계산(`src/spc/spc.policy.ts`, 순수 함수). I-MR(X̄ ± 2.66·MR̄), X̄-R(A2·D3·D4·d2, n=2~10), Nelson 8규칙, Cp·Cpk(군내 σ)·Pp·Ppk(전체 s), p·np·c·u. 최근 100점(부분군) 창에서 한계를 다시 계산하는 Phase I 방식이며 점이 10개 미만이면 규칙을 판정하지 않는다. 정정된 원 측정은 제외하고 같은 기준 코드의 개정은 하나의 관리도로 잇는다.
- 실시간 판정. 측정 저장 트랜잭션 안에서 Lot을 `FOR UPDATE`로 잠그고 판정한다. 위반이면 `SpcSignal`(측정당 1건, AuditLog `SPC_SIGNAL`)을 남기고 특성 설정 `action`에 따라 WARN(기록만)·NCR(`sourceType=TREND` NCR을 Lot·특성당 1건, 멱등)·GATE(미확인 신호가 있으면 Lot 완료 409). 신호 확인은 qms:engineer가 메모와 함께 하며 되돌릴 수 없다(낙관적 잠금 409).
- 계약. OpenAPI `0.5.0-spc`, 5 Operation 추가(특성 목록·계량형·계수형·신호 목록·확인), 전체 61. 검사기준 특성에 `spc` 설정, 측정 응답에 `spcSignal`.
- Web. `/spc`(특성 선택·계량형 X̄/I + R/MR 관리도·공정능력 타일·위반 점 표·계수형 p/np/c/u·신호 확인 모달, 선택은 URL 보존), 검사기준 등록의 특성별 SPC 설정 행, 검사 Lot 상세의 SPC 신호 배너와 GATE 시 완료 버튼 비활성, 좌측 메뉴 "SPC 관리도". SVG 관리도는 의존성 없이 구현했다.
- 해석 규약(문서화). 규칙 5·6은 현재 점이 패턴에 포함될 때만 표시한다(이상점 두 개 뒤 정상점 재표시 방지, E2E로 발견). X̄-R 부분군은 같은 Lot 안 연속 측정이다. 계수형은 규칙 1만 판정하며 Lot 완료 시각은 `updatedAt`으로 본다. 운영 한계 고정(Phase II)은 후속 과제다.
- 검증. Backend 단위 46/46(관리도 상수·한계·8규칙 패턴·능력·계수형 기준값), 실 PostgreSQL `spc-e2e` 9/9(설정 422, I-MR 이상점 → 신호·TREND NCR 멱등, X̄-R GATE 409 → 확인 → 완료, 역할 403·버전 409, 계수형 P=0.5·C=2), 회귀 api-e2e 12/12·document-e2e 11/11·defect-e2e 통과. Web typecheck·단위 11/11·build 통과, 관리도·신호·Lot 배너 화면 확인.
- 부가. 로컬 기동기 `AX-QMS/start-qms.bat`(Mock IdP·API·웹 기동 후 Chrome 열기, 설정은 git 제외 `.env.qms-dev`).

## 2026-11-05 P2 보안 검토(security-reviewer)와 반영

- 반영. 측정·완료 트랜잭션 첫 문장에서 `version`·`IN_PROGRESS` 조건부 갱신으로 Lot을 잠가 동시 측정·완료 경합을 409로 정리(동일 버전 동시 요청은 정확히 하나만 성공), GATE 검사를 완료 트랜잭션 안으로 이동, `measuredAt`을 Lot 생성 1일 전~현재 5분 후로 제한, 정정 대상은 같은 Lot·특성만·이중 정정 409, 수치 입력 정규식(정수 14자리·소수 10자리, 지수 표기 거부), 규격 하한 ≥ 상한 422, 신호 확인 직무분리(측정자 본인 403), 계수형 원본 Lot 2만 건 초과 422, 특성 목록 1000건 상한.
- 미반영. SPC 신호는 중앙 이벤트 카탈로그에 없어 Outbox 발행 안 함(AuditLog만). X̄-R 창 경계 부분군 절단·신호 목록 200건 상한은 유지(P11 분석에서 재검토).
- 검증. Backend 단위 46/46, `spc-e2e` 11/11(입력 무결성·직무분리 단계 추가), api 12/12·document 11/11·defect 8/8.

## 2026-11-05 P3 샘플링(ISO 2859-1)·검사 주기 구현 (DEC-QMS-WEB-017·025)

- 계산(`src/sampling/sampling.policy.ts`, 순수 함수). 표 1 샘플 문자(7개 검사 수준), 표 2-A·B·C 1회 샘플링(보통·까다로운·수월한)을 대각 패턴 상수로 두고 화살표를 따라 첫 계획을 찾는다. n ≥ Lot 크기면 전수검사. 전환 규칙: 보통 연속 5 Lot 중 2 Lot 불합격 → 까다로운, 까다로운 연속 5 Lot 합격 → 보통, 까다로운 누적 5 Lot 불합격 → 중지, 수월한 1 Lot 불합격 → 보통, 전환 점수(Ac 0·1 합격 +2, Ac ≥ 2는 1단계 엄격 AQL에서도 합격일 때 +3, 아니면 0).
- 통합. 검사기준 `sampling` 설정(수준·AQL·주기 분/수량), Lot 생성 시 계획 고정(`InspectionLot.sampling`), 완료 시 `sampleInspected`·`nonconformingCount` 필수(n 이상, 부적합 ≤ 검사 수, 기록된 규격 이탈 측정 수 이상), 판정은 부적합 수 ≤ Ac. 결과는 완료 트랜잭션 안에서 `SamplingState`를 `FOR UPDATE`로 잠그고 반영하며 자동 전환은 AuditLog `SAMPLING_SWITCH`. 특채는 전환 판단 후 적용(원 검사 결과로 전환).
- 계약. OpenAPI `0.6.0-sampling`, 4 Operation(계획 미리보기·검사 주기·전환 상태 목록·수동 전환), 전체 65.
- Web. 검사기준 등록에 샘플링 설정, 검사기준 상세에 샘플링 패널(엄격도·최근 5 Lot·연속 합격·전환 점수·까다로운 누계, 허용된 수동 전환만 버튼, Lot 크기별 계획 미리보기, 검사 주기), Lot 상세에 고정 계획·결과 패널과 완료 모달의 검사 수·부적합 수 입력.
- 해석 규약. DEC-QMS-WEB-025. 단위 테스트의 표 기준값은 보통 검사 공개 계획 위주이고, 까다로운·수월한 셀은 구매한 KS Q ISO 2859-1 원문과 O4에서 대조한다(예: 수월한 J·AQL 1.0은 화살표로 K n=50이 된다).
- 검증. Backend 단위 58/58(샘플 문자·보통·까다로운·수월한 계획·전수검사·전환·점수·주기·부적합 계수·계약), 실 PostgreSQL `sampling-e2e` 7/7(미리보기·설정 400·수량 누락 422·완료 수량 검증·까다로운 자동 전환·전환 전 Lot 미반영·수월한 수동 통제 403/422/409·중지 409와 재개), 회귀 api 12/12·spc 11/11·document 11/11·defect 8/8. 감사 기록 `SAMPLING_SWITCH`는 DB에서 전환 순서대로 확인. Web typecheck·단위 11/11·build 통과, 검사기준·Lot 화면 확인.

## 2026-11-05 P4 계측기·교정·MSA 구현 (DEC-QMS-WEB-017·019·026)

- 모델. `Equipment`(관리 번호 회사 내 유일, 분해능, 교정 주기, 상태 ACTIVE·OUT_OF_SERVICE·RETIRED, 유효 교정 결과·만료일 캐시), `CalibrationRecord`(추가만, `correctsRecordId @unique`로 원기록당 정정 1건), `MsaStudy`(입력·결과·판정 보존), `Measurement.equipmentId`.
- 측정 차단. 측정 트랜잭션에서 계측기 행을 `FOR SHARE`로 읽고 미교정·불합격·만료·사용 중지면 422. 판정 시각은 측정 시각과 현재 중 늦은 쪽이라 소급 입력으로 만료를 우회할 수 없다. 특성 `gaugeRequired=true`면 계측기 없는 측정(정정 포함) 422. 교정 등록은 계측기 행 `FOR UPDATE`로 측정 판정과 직렬화한다.
- 교정. 미래 교정일·교정일 이전 만료일 422, 만료일 미입력 시 교정일+주기, 불합격은 만료일 없음. 등록·정정 후 유효 교정을 다시 계산해 캐시 갱신, AuditLog `CALIBRATE`·`CALIBRATION_CORRECT`. 불합격이면 응답과 상세에 영향 범위(직전 유효 합격 이후 이 계측기 측정 수, 검사 Lot 200개까지·truncated).
- MSA(`metrology.policy.ts`, 순수 함수). Type 1 Cg·Cgk·분해능, Gage R&R 2원 ANOVA(F 분포 상측 확률은 정칙화 불완전 베타 연분수), 상호작용 합침(p > 0.25), EV·AV·GRR·PV·TV의 %Contribution·%Study Var·%Tolerance, ndc. AIAG MSA 4판 예제(10×3×3)에서 SS·σ·%GRR 27.86·ndc 4가 공개값과 일치.
- 계약. OpenAPI `0.7.0-metrology`, 8 Operation(계측기 목록·등록·상세·변경, 교정 등록, MSA 목록·등록·상세), 전체 73. 측정에 `equipmentId`, 특성에 `gaugeRequired`.
- Web. `/equipment`(상태·교정 도래 필터, 만료·미교정 강조, 등록), `/equipment/[id]`(기본 정보·상태 변경 사유, 교정 이력·정정 계보, 불합격 영향 배너와 Lot 링크, MSA 연구 목록·결과 표·새 연구 모달—Type 1 값 붙여넣기, GRR은 부품,평가자,값 줄), 검사기준 특성 "교정 유효 계측기 필수", Lot 측정·정정에 교정 유효 계측기 선택(필수 특성은 미선택 시 저장 비활성)과 측정 이력 계측기 열, 좌측 메뉴 "계측기·교정·MSA".
- 검증. Backend 단위 66/66(AIAG ANOVA·F 분포 임계값·상호작용 유지·불균형 422·Type 1 수기 계산값·유효 교정·사용 판정·배선), 실 PostgreSQL `metrology-e2e` 7/7, 회귀 api 12/12·spc 11/11·document 11/11·defect 8/8·sampling 7/7. Web typecheck·단위 11/11·build 통과, 목록·불합격 상세·GRR 결과·Lot 계측기 선택 화면 확인.

## 2026-11-05 P4 리뷰(reviewer·security-reviewer)와 반영

- 반영(정확성·무결성). 과거 기록 날짜로 불합격을 숨기는 두 경로 차단: 새 기록이 현재 유효 교정보다 이른 날짜면 422, 정정이 원기록 순서를 바꾸면(예: 3월 합격을 7월로 정정해 6월 불합격을 덮기) 422. 불합격→합격 정정은 그 불합격을 기록한 사람 외 엔지니어만(403). 명시 만료일 상한(교정일 + 주기 + 1일), FAIL에 만료일 422. 영향 범위를 불합격 기록별 구간(`failureWindows`, 순수 함수)으로 바꿔 재교정 합격 뒤에도 `failureImpacts`로 보존하고, 소급 입력 측정을 놓치지 않게 측정 시각 또는 기록 시각으로 포함, 전체 교정 이력으로 계산, truncated 오탐 제거. 정정 측정은 계측기를 생략하면 원측정 계측기를 승계. `gaugeRequired`는 수치 특성만(422).
- 반영(입력·감사). 계측 DTO에서 null을 400으로(`@IsOptional` 대신 undefined만 생략 허용), MSA 공차 양수·Type 1 값 25개 이상을 DTO에서 400(계약과 일치), 통계 입력 ±1e14·비유한 결과 422, F 분포 연분수 미수렴 422, 통계 결과 유효숫자 7자리(정밀 계측기 분산 0 표시 방지). 감사로그에 before/after(계측기 변경 전후, 교정 기록 전체·이전/이후 유효 교정 id, MSA 연구 id·판정) 기록 — `PlatformService.audit`에 선택 인자 추가(앱 범위, 중앙 패키지 무수정). 교정 기록 후속 조회에 companyCode 조건 추가.
- Web. 지난 불합격 영향 범위 표, 정정 모달에서 원측정 계측기 기본 선택·승계 안내, 사용 가능 판정 경계(`>=`)를 서버와 일치, GRR 붙여넣기에서 해석 못 한 줄 수 표시·분석 비활성, 교정 도래 필터 "사용 중만" 표기.
- 미반영(근거). 측정·교정 동시성 테스트(FOR SHARE/FOR UPDATE 직렬화는 리뷰로 확인, 부하 테스트는 O4), DB 복합 FK로 테넌트 무결성(앱 계층 검증으로 충분, O1 재검토), 계측기 1000대 초과 시 측정 화면 선택 목록 절단(ponytail: 검색형 선택으로 업그레이드), Type 1 소수 쉼표 입력(마침표 안내).
- 검증. Backend 단위 69/69(정정 순서·불합격 구간·만료일 상한·음수 편의·범위 초과·ACCEPTABLE/UNACCEPTABLE·정밀 계측기), `metrology-e2e` 8/8(자기 정정 403·순서 앞지르기 422·재교정 후 영향 보존·정정 계측기 승계 추가), 회귀 api 12/12·spc 11/11·document 11/11·defect 8/8·sampling 7/7, Web typecheck·build 통과, 재교정 계측기 화면 확인. 계약 `0.7.0-metrology` 갱신(failureImpacts, CalibrationImpact recordId·failedAt·until, 정정 규칙).

## P5 현장 작업자 화면 — 완료 (2026-12-01)
- 완료: Prisma `InspectionLot.workCenter`(+인덱스 companyCode·workCenter·status), `InspectionSpecification.workInstructions`(문서 번호 ≤10, 중복 제거), 로트 스냅샷에 workInstructions 고정, `GET inspection-lots?workCenter=` 필터(목록에 규격 코드 포함). 계약 `0.8.0-kiosk`. Web `/kiosk`(사원증=세션 바인딩 DEC-QMS-WEB-028, 10분 무입력 SSO 종료, 작업장 로트 큐, 특성 1건씩 입력·규격 색상, 스캐너 계측기 선택, SPC 미니 관리도, 작업표준 PDF 보기, 완료 후 다음 지시 포커스). 로트·규격 폼에 작업장·작업표준 필드.
- 검증: `kiosk-e2e` 2/2, 단위 배선 테스트, Web typecheck, 820px 태블릿 폭 키보드 전용 흐름 10단계 스크린샷.
- 2026-12-01: Web 프로덕션 빌드 통과, reviewer·security-reviewer 완료. 키오스크 설비 사전 판정을 P4b 구분(교정은 계측기만·보전·수명·계측기 필수 특성)과 맞춤.
- 후속(보안 검토, 미반영): 유휴 타이머가 키오스크 밖 링크(NCR·상세)로 나가면 끊긴다, 로그아웃에 id_token_hint 없음(Keycloak 확인 화면에서 멈출 수 있음), 사원증 프롬프트의 사용자명 노출(세션 바인딩일 뿐 인증 아님, DEC-028 유지), iframe sandbox 없음, `workCenter` 쿼리 DTO 검증·로트 목록 페이지 한도.
- 정리: 모듈 범위는 DEC-QMS-WEB-027로 결정. GitHub push는 사용자가 철회(2026-12-01). 로컬 클론에 문서·앱 소스 커밋 3건이 push 안 된 채 남아 있다.

## P4b 설비·지그·치공구 — 완료 (2026-12-01)
- Backend. Equipment에 `equipmentCategory`(GAUGE 기본)·`maintenanceIntervalDays`·`maintenanceResult`·`maintenanceDueAt`(캐시)·`usageLimit`·`usageCount`, 새 `MaintenanceRecord`(append-only·정정 계보). `POST equipment/{id}/maintenances`(qms:engineer), 목록 `category` 필터(교정 도래 필터는 GAUGE만). `unusableReason`이 교정은 GAUGE만, 보전은 보전 주기를 둔 설비만, 수명은 한도를 둔 설비만 본다. 측정 시 `recordUsage`가 조건부 UPDATE 한 번으로 한도 확인과 증가를 하고, `assertUsable` 잠금을 FOR UPDATE로 바꿔 교착 방지(DEC-QMS-WEB-029). 계약 `0.9.0-p4b`.
- Web. 설비 목록에 구분 필터·배지와 교정·보전·수명 열, 등록 폼은 구분에 따라 교정 필드 표시(등록 후 개체별 값 초기화), 상세에 보전 만료·수명 배지, 예방보전 이력·정정 모달, 수정 모달에 보전 주기·사용 한도.
- 리뷰 반영(reviewer·security-reviewer). gaugeRequired 특성은 GAUGE만(지그로 교정 게이트 우회 차단), 보전 정정에 순서 앞지르기 검사(뒤의 FAIL을 덮는 경로 차단), 명시 보전 만료일 상한 = 점검일 + 주기 + 1일, 비계측기 교정 등록·교정 주기 PATCH 422, `usageLimit` < `usageCount` 422, 원측정 설비를 이어받은 측정 정정은 사용 횟수 미집계, 구분≠GAUGE + 교정 도래 필터는 빈 목록, 계약 `calibrationIntervalDays` 응답 minimum 0.
- 검증(로컬 embedded PostgreSQL 17, OIDC 모드). p4b-e2e 7/7, 회귀 metrology 8·kiosk 2·api 12·spc 11·sampling 7·document 11·defect 8 모두 통과. 단위 72/72, Web 단위 11/11·typecheck·프로덕션 빌드.
- 결정 필요(보안 검토, 정책 변경이라 미반영). (1) FAIL 직후 같은 사람이 이후 날짜의 새 PASS를 기록하면 정정·4-eyes 없이 복구된다. 교정은 재교정 절차로 보고 영향 범위가 남지만 보전은 영향 추적이 없다. 안: 직전 유효가 FAIL이면 새 PASS도 다른 엔지니어·사유 필수. (2) FAIL→FAIL 정정 체인으로 4-eyes 비교 대상이 바뀐다. 안: 체인의 모든 FAIL 작성자 제외. (3) `usageLimit` 상향·OUT_OF_SERVICE→ACTIVE 복귀에 사유·승인 없음. 안: 사유 필수, 감사 액션 분리.
- 미반영(근거). 보전 주기·사용 한도 해제(ponytail), 사용 한도 없는 설비도 FOR UPDATE로 직렬화(인기 계측기 처리량, O4 부하 테스트에서 FOR SHARE 분기 검토), 교정일 null 우선 정렬로 비계측기가 목록 앞에 옴, 키오스크 BOOLEAN·TEXT 특성은 설비 선택 없음.

## P6 고객 불만·8D·SCAR·협력사 평가 — 완료 (2026-12-01 착수, 2026-12-02 완료, 아래 완료 절 참조)
- 작성 완료(컴파일 미확인). `apps/qms/prisma/schema.prisma`에 `Complaint`(complaintNo 회사 내 유일, 8D `stages` Json, `parentComplaintId` 다건 묶기, 문자열 상태 OPEN·IN_PROGRESS·CLOSED)·`Scar`(ISSUED→RESPONDED→CLOSED, 반려 시 ISSUED, `responses`·`reviews` 추가만, `firstRespondedAt`)·`InspectionLot.supplierCode`(+인덱스). `quality.dto.ts`·`quality.service.ts` createLot에 `supplierCode`. `src/complaint/complaint.policy.ts`(8D 기한 D0~D3 1일·D4 10·D5 15·D6 30·D7 45·D8 60일, 순서 검사, 평가표 PPM·기한 내 응답률·종결율·A/B/C 등급, 기간 기본 90일·최대 366일), `complaint.dto.ts`, `complaint.service.ts`(접수·단계 완료·D8=종결 시 자식 동시 종결·묶기·SCAR 발행·대리 응답·검토 직무분리 403(발행자·응답 입력자 불가)·평가표 집계).
- 남은 일(순서). 1) `src/complaint/complaint.controller.ts` 작성(11 Operation: GET·POST complaints, GET complaints/:id, POST complaints/:id/stages/:stage, POST complaints/:id/group, GET·POST scars, GET scars/:id, POST scars/:id/response(engineer), POST scars/:id/review(reviewer), GET supplier-scorecard)과 `app.module.ts` 등록. 2) 로컬 바이너리로 `prisma generate`·tsc·nest build, `db push`. 3) DEC-QMS-WEB-030(P6 해석: 고정 8D 기한, 협력사 응답 대리 입력, 등급 임계값) 기록과 OpenAPI 계약 갱신(0.10.0-p6). 4) 단위 테스트(policy)와 `tests/e2e/p6-e2e.mjs`(단계 순서 422·기한 초과·묶기 규칙·SCAR 자기 검토 403(qms.allrounder)·반려 후 재응답·평가표 PPM). 5) Web: 불만 목록·상세(8D 타임라인)·SCAR 목록·상세·협력사 평가표, 메뉴. 6) reviewer·security-reviewer, checklist·진척 리포트 새 버전(v1.2).
- 결정 대기. P4b 절의 4-eyes 복구 정책 3건, 로드맵 외 격차 2건(변경관리 4M·ECN, 품질비용 COPQ), 경쟁 4종 수준 웹 재확인.
- 환경. 로컬 embedded PostgreSQL 17(55432, qms/<로컬 임시 비밀번호>, scratchpad `pg/start.mjs`), Mock Keycloak 8081, QMS API 4070(P6 이전 빌드)을 백그라운드로 띄워 둠. scratchpad가 정리되면 `embedded-postgres@17.6.0-beta.15` 재설치 후 다시 띄운다. API 실행 시 DATABASE_URL은 `127.0.0.1`(localhost는 연결 실패 사례 있음). GitHub push는 사용자 철회 상태 유지.
- 진척 리포트 artifact: https://claude.ai/artifact/5H8my1rydrEjCywRXvdpWm (기준 버전 v1.0·v1.1은 페이지에 고정, 이후 버전은 페이지의 "새 버전 기록"으로 저장소에 추가).


## 2026-12-02 Phase 1·2 실 Keycloak 검증 — 유보(회사 네트워크 정책)
- 시도. 사용자 승인(JDK+Keycloak zip)으로 scratchpad `kc/`에 Temurin JDK 21.0.13과 Keycloak 26.0.8(zip SHA-1 공식값 일치)을 받아 `start-dev --import-realm --http-port=8081`로 기동, ax-enterprise realm 200 확인. 사내망 TLS 폐기 확인 실패(CRYPT_E_NO_REVOCATION_CHECK)로 다운로드는 `curl --ssl-no-revoke` 사용.
- 중지 지점. 시드 3종 첫 실행에서 관리자 API가 401(seed-web-sso-clients 401, seed-portal-rbac 역할 400, seed-qms-actors 전 단계 401). 원인 미확인(추정: 26.0 관리자 토큰 수명·bootstrap 관리자 계정 전달 방식). 사용자 지시("회사 네트워크 정책상 작업 중지, 기록 후 유보")로 시드·Keycloak을 중지했다. 저장소 파일 변경 없음.
- 재개 시. 회사 정책상 외부 바이너리 다운로드·실행 허용 여부부터 확인한다. 허용되면 scratchpad `kc/`가 남아 있는지 보고 Keycloak 기동 → 관리자 401 원인 확인 → 시드 3종 → `AX_SSO_CLIENT=ax-qms-web check-sso-login.sh` → QMS API(OIDC 실 Keycloak)·Web 5-actor로 checklist Phase 1·2 미완 2항목을 닫는다. Mock Keycloak(`tests/e2e/mock-keycloak.mjs`)와 실 Keycloak은 같은 8081을 쓰므로 하나만 띄운다.
- P6 진척. API·계약 0.10.0-p6·DEC-030·단위 78/78·`db push`·P6 E2E 9/9 완료, 기존 E2E 회귀 전부 통과(document·defect는 `DOCUMENT_STORAGE_DIR` 미지정으로 변조 단계 1개씩 생략). 남은 일은 위 P6 절의 5) Web, 6) 리뷰·문서.

## 2026-12-02 P6 완료
- 구현. API 11 Operation(`complaint.controller.ts`, app.module 등록), Web 불만 목록·상세(8D 타임라인·묶기)·SCAR 목록·상세·협력사 평가표와 메뉴 "고객·협력사 품질". 계약 0.10.0-p6, DEC-QMS-WEB-030.
- 리뷰 반영. (1) D8 종결·묶기 시 자식 불만마다 감사로그(CLOSE·GROUP_INTO, DB에서 부모 1+자식 2 확인). (2) 기한 내 응답률 분모 `scarsDue`=응답했거나 기한 지난 SCAR(미도래 1건으로 C 등급 되던 문제). (3) 평가표 [from, to) 명시, 종료일 포함 366일 선택 허용(폭 367일). (4) `supplierCode`는 INCOMING Lot만(그 외 422). (5) SCAR 반려 최대 10회(11번째 422).
- 검증. tsc·nest build·web typecheck·build, API 단위 78/78, Web 11/11, 계약 4/4, P6 E2E 10/10, api 12·p4b 7 재회귀(그 외 스위트는 리뷰 반영 전 빌드로 통과).
- 미반영(결정 필요, 모듈 공통). 조회 응답의 사용자 sub(createdBy·issuedBy·enteredBy 등) 노출과 읽기 엔드포인트의 역할 미지정은 기존 모듈 관례와 같아 P6 단독 변경하지 않았다(열람 범위·표시명 정책을 DEC로 정할 것). Idempotency scope에 sub 미포함(기존 보고 건). `productId`는 QMS에 제품 마스터가 없어(PLM 소유) 존재·회사 검증 불가. Web의 SCAR 검토·재응답 버튼을 직무분리 대상자에게 숨기는 UX, 묶기 후보 500건 상한, 평가표 NCR 상태·PENDING Lot 포함 정책, SCAR의 complaintId가 자식·종결 불만이어도 허용.
- 미검증. P6 화면 브라우저 확인(`.claude/launch.json` 생성 승인 필요), 실 Keycloak(위 유보 절).
- 다음. 로드맵 P7.

## 2026-12-03 DEC-QMS-WEB-031·032 완료(열람 범위·사용자명, PLM 제품 마스터 연계)
- 031. P6 조회(complaints·scars·supplier-scorecard) 역할 제한(engineer·reviewer·approver·effectiveness-reviewer·viewer, 검사원 403). `actor_directory`(쓰기 시점 preferred_username 기록, audit에서 upsert)와 `GET actors?ids=`. API는 sub 유지, Web `ActorName`이 이름 표시(11개 화면). SCAR 상세 직무분리 버튼 숨김·안내.
- 032. `PlmProductClient`(client_credentials, 3초 타임아웃, 5분 캐시): 검사기준·Lot·불만 생성 시 제품·리비전 검증(쓰기 fail-closed 422/503), 표시 fail-open. `GET plm/products?q`·`plm/products/:id` 프록시, Web `ProductPicker`·`ProductName`. 계약 0.11.0-ref.
- 검증. tsc·nest build·web typecheck, 단위 78/78, 계약 4/4, reference E2E 5/5(Mock PLM 4041·API 4071), 전 E2E 회귀 통과, 브라우저(SCAR 이름 표시, PLM 꺼짐 시 UUID 입력).
- 남은 것. 실 PLM Keycloak에 `svc-qms-plm`(plm:viewer, company_code 매퍼) 미시드 → PLM 측 요청(`plm-master-data-request.md` R1). 운영에서 PLM_* 필수화(미설정 시 기동 실패)는 O1(운영 준비)로 유보. 기존 actor 이름은 다음 쓰기부터 채워진다(백필 없음).
- PLM 기준정보 요청서 초안 `plm-master-data-request.md`(R1~R8, 통일 기준정보 표, 관통 테스트). Claude·Codex 협업 폴더(`AX-Portal/collab/qms-plm/`) 승인 후 이관.

## 2026-12-03 P7 내부감사·통합 조치 — 구현 완료(계약·리뷰 남음)
- 구현. 모델 InternalAudit·AuditFinding·QualityAction(db push), `src/audit/*`(policy 템플릿·규칙, 16 Operation), `GET actors?q=` 담당자 검색. Web `/internal-audits`·`/internal-audits/[id]`·`/actions`·`/actions/[id]`, `ActionPanel`(NCR 조치 탭·불만·SCAR·지적), 메뉴, 내 작업 Queue(내 조치·조치 검증·지적 종결). DEC-QMS-WEB-033.
- 검증. API tsc·nest build, web tsc·next build, 단위 81/81(audit 3 추가), P7 E2E 7/7, P6 10/10·api 12 재회귀.
- 남은 것. openapi.yaml P7 경로 반영, reviewer·security-reviewer, 브라우저 확인. 기존 문제(미수정, 별도 보고): CAPA `completeAction`이 actionId를 capaId·회사로 거르지 않고 `update({ where: { id } })` 한다(타 CAPA 조치 완료 가능성).
- 협업. PLM 실제 계약(`/parts`·`site_id`·Revision state InWork/Review/Released/Superseded/Obsolete)과 QMS 클라이언트(`/products`·`companyCode`) 불일치 확인 → `AX-EP/collab/qms-plm/decisions/DEC-QP-001` 결정.


## 2026-12-03 B-01 QMS PLM 어댑터 → PLM 실제 계약(DEC-QP-001) — 완료
- 구현. `PlmProductClient`: `/parts/{id}`·`/parts/{id}/revisions`·`/revisions/{id}`·`/search?object_type=PartMaster`, `PLM_SITE_IDS`(`회사=site,site;…`)로 회사-사업장 격리(site_id 없는 part 참조 불가). 단종=리비전 전부 Obsolete(422), 지정 리비전 Obsolete 422·Superseded 허용·리비전 없는 신규 허용. 표시 status RELEASED/최신 state/NO_REVISION/UNKNOWN. 검색 최소 2자. Mock PLM을 실제 계약 모양으로 교체. Web 검색 결과에서 상태 제거·2자 안내. 계약 0.11.1-plm.
- 검증. API tsc·nest build, web tsc, 단위 83/83(plm-adapter 2 추가)·web 11/11, reference E2E 5/5(4071, Mock PLM), 전 E2E 회귀 10 스위트 통과(4070).
- 환경. 폴더 이름 변경 후 pnpm node_modules 정션 822개가 옛 경로를 가리켜 빌드 불가 → 정션 대상만 AX-EP로 재연결(패키지 설치 없음).
- 남은 것. B-03 실 PLM API 관통(로컬 PLM API 기동 + svc 토큰; 실 Keycloak은 H-01/H-08 보류). reference E2E 첫 실행 1회 첫 단계 실패 후 재실행 2회 통과(재기동 직후 일시 현상 추정, 재발 시 조사).

## 2026-12-03 B-03 실 PLM API 관통 — 완료
- 시험. `AX-EP/collab/qms-plm/tests/b03-e2e.mjs`: 실 AX-PLM(uvicorn, 개발 모드로 시드 후 OIDC 모드 재기동, 임시 SQLite)·스크립트 내 시험용 IdP(8082 realm axplm, client_credentials·site_ids)·PLM 연계 QMS(4072). 7/7(상세·사업장 격리·검색·쓰기 검증·리비전 규칙·토큰 재사용·PLM 중단 503).
- 발견 F-01. PLM `GET /search` DB 모드가 `project_ids` 없는 주체에게 project part를 반환(상세는 404) → REQ-QP-001 R9로 PLM에 요청. QMS는 검색 후보에서 project part 제외(AX-Platform `2a2b372`).
- 재발 확인(미수정, 별도). reference E2E 첫 단계 500은 API 재기동 직후 `GET supplier-scorecard`의 Prisma 풀 대기 초과(`Timed out fetching a new connection`, pool timeout 10s)로 2회 재현. 병렬 쿼리 + 로컬 내장 PG 콜드스타트 의심. O3 관측/O1 하드닝에서 pool_timeout·쿼리 직렬화 검토.
- 주의. Windows venv `python.exe`는 런처라 실제 서버가 자식 프로세스 → 시험 종료 시 `taskkill /T`.

## 2026-12-15 인계 (●●○ 내부감사 DEC-052 1~4단계 완료·푸시 → 설비 보전 DEC-053 완료, PFMEA 고도화 DEC-054 완료, 신뢰성 DEC-055 완료·푸시, 알림 DEC-056 완료·푸시, BI DEC-057 완료·푸시, 연계 DEC-058 1단계 완료(푸시 대기), 2~4단계 대기)
1. 완료
- 연계 1단계(DEC-058-1): 새 모듈 `src/integration/`(policy·dto·service·controller) — `integrations/inbound` 4 ops(수신·목록·상세·재처리), 새 테이블 `integration_inbound_events`(마이그레이션 31), 이벤트 LOT_RECEIVED(검사원)·DEFECT_REPORTED(엔지니어)를 `QualityService.createLot/createNcr`로 처리. externalId 멱등·FAILED 보관·수동 재처리. 계약 0.63.0-integration-inbound(339 ops), 단위 223/223·integration-inbound E2E 3/3·회귀 통과. 주의: 수신 계정은 새 역할 없이 기존 `qms:inspector`·`qms:engineer`를 쓴다(전용 서비스 역할이 필요하면 Keycloak 역할 추가 필요, 미결정).
- BI 4단계(DEC-057-4): 저장 리포트(`kpi_reports`·`kpi_report_runs`, 마이그레이션 30) — `kpi/reports` 6 ops, 수동 실행·정기 발행(`KpiReportService.tick`, main.ts 폴링, 예약일 unique), 알림 `kpi.report.published`(옵트인). 계약 0.62.0-bi-reports(335 ops), 단위 219/219·kpi-report E2E 4/4·회귀 통과. 검사기준 선택 동률 보조 정렬(`createdAt desc`) 수정. E2E 주의: 정기 발행 E2E는 NOTIFY_DIGEST_HOUR=0 환경 필요.
- BI 3단계(DEC-057-3): `GET kpi/export?report=DASHBOARD|TREND` — UTF-8 BOM·CRLF CSV 첨부(수식 주입 방지 `csvCell`, `flatten` 평탄화, 추이는 구간+CURRENT·PREVIOUS 행). 열람 역할·검사원 403. xlsx는 의존성 추가 필요라 제외(ponytail 주석). 계약 0.61.0-bi-export(329 ops), 스키마 변경 없음, 단위 217/217·kpi-export E2E 3/3·회귀 통과. E2E 주의: fetch `text()`는 BOM을 떼므로 `arrayBuffer`+`ignoreBOM`으로 확인.
- BI 2단계(DEC-057-2): `GET kpi/trend` — 주(월요일 시작 UTC)·월 구간 시계열(검사 FPY·부적합·CAPA, 월 구간은 품질비용)과 직전 같은 길이 기간 대비 증감. 행을 한 번 읽어 JS로 구간 분배(`trendBuckets`, 2만 건 초과 422). 계약 0.60.0-bi-trend(328 ops), 스키마 변경 없음, 단위 214/214·kpi-trend E2E 3/3·회귀 통과. CAPA는 필터 무관 회사 전체 값(E2E는 합계 일치로 검증).
- BI 1단계(DEC-057-1): 새 모듈 `src/kpi/`(policy·dto·service·controller, AppModule 등록) — `GET kpi/dashboard`(열람 역할·검사원 403): 검사 FPY·불합격률, 부적합, CAPA, 품질비용(CopqService.summary 재사용), 교육(countTrainingIssues), 설비(MaintenanceService.kpi 재사용). 기간 기본 30일·최대 366일(UTC 날짜, to 포함), 제품·작업장 필터는 검사 Lot과 연결 부적합에만. 계약 0.59.0-bi-dashboard(327 ops), 스키마 변경 없음, 단위 212/212·kpi-dashboard E2E 3/3(검사 단계는 PLM 사업장 매핑 때문에 회사 1000+고유 작업장 코드)·회귀 통과. ponytail: Lot 완료 시각은 updatedAt 대용, 필터 시 Lot 5,000건 상한.
- 알림 고도화 4단계(DEC-056-4): 발송 목록 필터(eventType·from·to·limit ≤500)와 `GET notifications/deliveries/summary`(기간 기본 7일·최대 90일, 상태·채널·이벤트별 건수·재시도 후 성공·재시도 대기·성공률). 스키마 변경 없음, 계약 0.58.0-notify-history(326 ops), 단위 208/208·notification-history E2E 2/2·회귀 통과. 재시도 집계는 코드 경로만 확인. 일일 요약은 그날 집계가 0건이면 건너뛰고 '처리됨'으로 표시한다(그날 이후 생긴 항목은 다음 날 요약) — E2E는 기한 초과 조치를 먼저 만든 뒤 NCR 알림으로 회사를 나타나게 해 이를 피한다.
- 알림 고도화 3단계(DEC-056-3): 신규 Outbox 이벤트 3종(`maintenance-breakdown.reported`·`pfmea-action.created`·`internal-audit.closed`, 서비스 트랜잭션 발행)과 협력사 인증서 만료·임박(릴레이 `scanCertExpiry`, 키 `certexp:<id>:SOON|EXPIRED`). 신규는 모두 옵트인(`OPT_IN_EVENTS`: 구독 없는 회사는 SKIPPED, 기존 6종은 그대로). 기본 이벤트 6→9. 계약 0.57.0-notify-events(325 ops), 단위 208/208·notification-events E2E 2/2·p10(기대값 9)·회귀 통과. PFMEA 조치·내부감사 종결 알림은 단위·코드 경로만 검증. 구독 가능 이벤트는 9+digest+escalation+cert = 12.
- 알림 고도화 2단계(DEC-056-2): 릴레이 `scanEscalation` — 이벤트 `escalation.overdue`를 구독(옵트인)한 회사의 구독 채널로, 기한 지난 CAPA 조치·품질 조치(OPEN)를 초과 1·7·14일(env `NOTIFY_ESCALATION_DAYS`) 단계별 1회 통지(키 `escalation:<종류>:<id>:L<n>`, 최대 200건/종류). API·스키마 변경 없음, 계약 0.56.0-notify-escalation(325 ops), 단위 207/207·notification-escalation E2E 2/2·회귀 통과. 품질 조치(감사 지적)는 코드 경로·단위만 검증, E2E는 CAPA 조치. 구독·에스컬레이션 E2E는 회사를 분리(구독 E2E는 실행마다 새 회사). 수신자 상위 역할 개별 지정은 하지 않음(채널 공유 웹훅).
- 알림 고도화 1단계(DEC-056-1): 구독 API 3(`notifications/subscriptions/me` GET·PUT, `subscriptions/summary` approver), 새 테이블 `notification_subscriptions`(마이그레이션 `29`, qms·qms_o2 적용), 릴레이·일일 요약에 구독 필터(구독 행 없는 회사=기존 전체 전송, 있으면 활성 구독 이벤트×채널만, 나머지 SKIPPED). 계약 0.55.0-notify-subscription(325 ops), 단위 206/206·notification-subscription E2E 2/2·p10 10/10(`events.length` 기대 5→6 정정). 구독은 사용자별이지만 Slack·Telegram이 공유 채널이라 채널 단위 수신 여부를 정하는 의미(사용자별 개별 발송은 아님) — 개별 발송이 필요하면 EMAIL 채널 추가 검토.
- 신뢰성 고도화 4단계(DEC-055-4, DEC-055 완료): PFMEA 피드백 행에 현장 고장·신뢰성 시험 고장 수 추가(`fieldFailureCount`·`reliabilityFailureCount`·`evidenceCount`), 계약 0.54.0-reliability-pfmea(322 ops), pfmea-feedback E2E 4/4·단위 205/205.
- 신뢰성 고도화 3단계(DEC-055-3): 와이블 분석 API 1(`GET reliability/field-failures/weibull`: β·η·R²·B10·phase, 순위 중앙값 회귀, 완전 자료만), 계약 0.53.0-reliability-weibull(322 ops), 새 테이블 없음, 단위 205/205·reliability-field E2E 4/4·p12 11/11.
- 신뢰성 고도화 2단계(DEC-055-2): 현장 고장 통계 API 1(`GET reliability/field-failures/stats`: MTBF·고장률·FIT·MTTR·코드별, 총 가동시간은 호출자 입력, 지수분포 점추정), 계약 0.52.0-reliability-stats(321 ops), 새 테이블 없음, 단위 203/203·reliability-field E2E 3/3·p12 11/11.
- 신뢰성 고도화 1단계(DEC-055-1): 현장 고장 기록 API 2(`reliability/field-failures` GET·POST, 기존 `src/reliability/`에 추가), 계약 0.51.0-reliability-field(320 ops), 마이그레이션 `28_field_failures`(qms·qms_o2 적용), 단위 202/202·reliability-field E2E 2/2·p12 11/11. 범위 확정은 g2-web-approval.md DEC-055~058.
- PFMEA 고도화 3단계(DEC-054-3, DEC-054 완료): 불량·NCR 피드백 API 3(`pfmeas/:id/row-links` GET·POST, `pfmeas/:id/feedback` GET, `src/pfmea-risk/`에 추가), 계약 0.50.0-pfmea-feedback(318 ops), 마이그레이션 `27_pfmea_row_links`(qms·qms_o2 적용), 단위 201/201·pfmea-feedback E2E 3/3. NCR 단위 중복 제거 집계, 자동 PFMEA 변경 없음.
- PFMEA 고도화 2단계(DEC-054-2): 조치 추적 API 4(`pfmeas/:id/actions` GET·POST, `pfmea-actions/:id/complete`·`cancel`, `src/pfmea-risk/`에 추가), 계약 0.49.0-pfmea-action(315 ops), 마이그레이션 `26_pfmea_actions`(qms·qms_o2 적용), 단위 200/200·pfmea-action E2E 3/3. 완료 시 재평가 S/O/D로 잔여 RPN·AP 저장, 위험 조회가 행별로 반영. ACTIVE PFMEA 문서는 불변.
- PFMEA 고도화 1단계(DEC-054-1): 위험 조회 API 1(`GET pfmeas/:id/risk`, 새 모듈 `src/pfmea-risk/`, 읽기 전용), 계약 0.48.0-pfmea-risk(311 ops), 단위 199/199·pfmea-risk E2E 3/3. 기존 P8 PFMEA(문서·AP)·관리계획 연계는 재사용, RPN은 별도 판정(심각도≥9 우선, 임계값 요청 파라미터). 다음: 2단계 조치 추적(새 모델 `PfmeaAction`, 담당·기한·완료·재평가 S/O/D), 3단계 불량·NCR 피드백(행 참조 연결·발생도 근거 집계).
- 설비 보전 4단계(DEC-053-4): KPI 조회 API 1(`GET maintenance-kpi`, 읽기 전용·새 테이블 없음), 계약 0.47.0-maint-kpi(310 ops), 단위 197/197·maintenance-kpi E2E 3/3. 집계=`groupBy`(검증 완료 고장), 한계(ponytail): 기간에 걸친 다운타임은 발생 시각 쪽에 귀속. 설비 보전 DEC-053 전체 완료.
- 설비 보전 3단계(DEC-053-3): 고장 보전 API 7(`maintenance-breakdowns`, 기존 `MaintenanceService`/Controller에 추가), 계약 0.46.0-maint-breakdown(309 ops), 마이그레이션 `25_maintenance_breakdowns`(qms·qms_o2 적용), 단위 196/196·maintenance-breakdown E2E 4/4. 접수 시 설비 정지·검증 시 복귀, 다운타임=발생~검증(분), NCR/CAPA는 FK 없는 참조 ID. 검증은 reviewer/approver만, 수리자 본인 불가.
- 설비 보전 2단계(DEC-053-2): 예방보전 계획·작업지시 API 9(`maintenance-plans`·`maintenance-orders`, 기존 `MaintenanceService`/Controller에 추가), 계약 0.45.0-maint-plan(302 ops), 마이그레이션 `24_maintenance_pm`(qms·qms_o2 적용), 단위 195/195·maintenance-plan E2E 5/5. 발행 동시성은 계획 version, 설비 폐기 시 계획·지시 연쇄 정리.
- 설비 보전 1단계(DEC-053-1): 설비 마스터·이력 API 5, 계약 0.44.0-maint-asset(293 ops), 마이그레이션 `23_maintenance_assets`(qms·qms_o2 적용), 단위 194/194·maintenance-asset E2E 4/4. 기존 계측기 `Equipment`·`MaintenanceRecord`(P4)와 이름 충돌을 피해 `MaintenanceAsset`/`MaintenanceAssetEvent`(src/maintenance/). 이력 kind는 후속 단계(PM·고장)에서 확장. 다음: 2단계 예방보전 계획(주기 일수)·작업지시·실행, 3단계 고장 접수→수리→검증(설비 STOPPED↔RUNNING 연동, 다운타임, NCR/CAPA 참조 ID), 4단계 KPI.
- 내부감사 4단계(DEC-052-4): 보고서·종결 API 2(`PUT report`·`POST close`), 계약 0.43.0-audit-close(288 ops), 마이그레이션 없음, audit-close E2E 4/4(CAPA를 종결까지 실제 진행). 내부감사 DEC-052 전체 완료. 원격 브랜치 스택: `qms/internal-audit-plan`·`-conduct`·`-capa`·`-close`(training-alerts 위).
- 내부감사 3단계(DEC-052-3): 지적→기존 CAPA API 1(`findings/:no/capa`), 계약 0.42.0-audit-capa(286 ops), 마이그레이션 없음, audit-capa E2E 4/4. CAPA 생성은 prisma.capa.create 직접(quality.service와 같은 필드), 감사로그 CREATE Capa. 다음: 4단계 보고서·검토(모든 MAJOR·MINOR의 CAPA가 CLOSED여야 종결, 종결자는 수행에 참여하지 않은 승인자 — answerers·raisedBy·startedBy·completedBy·CAPA createdBy 제외).
- 내부감사 2단계(DEC-052-2): 점검표·수행 API 4(start·checklist/:code·findings·complete), 계약 0.41.0-audit-conduct(285 ops), 마이그레이션 없음, 단위 190/190·conduct E2E 4/4. 수행은 CONDUCT 역할(engineer·reviewer·approver)+배정된 감사원 확인(서비스), 시작·완료는 팀장만. E2E 호출자는 토큰 사용자(qms.reviewer)이고 감사원 ID는 sub-qms.reviewer(다름). 다음: 3단계 지적→기존 CAPA 생성(지적 findings[].capaId 컬럼은 정책 타입에 이미 있음), 4단계 보고서·검토(수행자 아닌 승인자, 모든 CAPA 종결 후).
- 내부감사 1단계(DEC-052-1): 새 모델은 기존 `InternalAudit`(audits, P7)과 충돌해 `InternalAuditPlan`/`internal_audit_plans`/라우트 `audit-plans`로 분리. 마이그레이션 `22_internal_audit_plans`(qms·qms_o2 적용), 계약 0.40.0-audit-plan(281 ops, 5 op), 단위 187/187·audit-plan E2E 4/4. 점검표·findings·report 컬럼은 2~4단계용으로 이미 있음(checklist `[]`). 다음: 2단계 점검표·수행(sqa.service 패턴).
- 교육 4단계(DEC-051-4): 원격 브랜치 `qms/training-alerts`(기준 `qms/training-matrix`, feat·test 2커밋, 브랜치 tsc 확인), 마이그레이션 `21_training_alerts`(개발 DB qms·qms_o2 적용), 계약 0.39.0-training-alert(276 ops, 3 op). `TrainingAlertService`(스캔·수신함·dedupeKey), main.ts에 60초 tick(스캔 간격 `TRAINING_ALERT_SCAN_MS` 기본 1h). 단위 183/183, training-alert E2E 4/4(전제 sub-qms.inspector·approver·reviewer), 회귀 matrix 4·exam 6·session 6·p13 8. 교육 DEC-051 전체 완료.
- 교육 3단계(DEC-051-3): 원격 브랜치 `qms/training-matrix`(기준 `qms/training-exams`, feat·test 2커밋, 이식 후 브랜치에서 tsc 확인), 마이그레이션 없음, 계약 0.38.0-training-matrix(273 ops, 신규 op 없음 — `GET training/matrix` 확장: 배정자 포함·nextSession·awaitingExam·summary·state 필터). 단위 181/181, training-matrix E2E 4/4(전제 sub-qms.inspector·approver·reviewer), 회귀 exam 6·session 6·p13 8.
- 교육 2단계(DEC-051-2): 원격 브랜치 `qms/training-exams`(기준 `qms/training-sessions`, feat·test 2커밋), 마이그레이션 `20_training_exams`(개발 DB qms·qms_o2 적용), 계약 0.37.0-training-exam(273 ops, 4 op). `TrainingExamService`(시험 행 FOR UPDATE로 동시 응시 직렬화, `recordInTx` 공유)·정책(`scoreExam`·`examEligibility`)·출석 분기(시험 있는 과정은 PASS 미생성). 단위 179/179, training-exam E2E 6/6(시험 4071 `training-exam-e2e.mjs`, 전제 sub-qms.inspector·approver), 회귀 session 6·p13 8·sla 6 통과. 상태 코드는 기록 없음 MISSING.
- 교육 1단계(DEC-051-1): 원격 브랜치 `qms/training-sessions`(기준 `qms/customer-complaint-steps-5-6`, 커밋 `646551f` 기능·`a40d465` 테스트), 마이그레이션 `19_training_sessions`(개발 DB qms·qms_o2 적용), 계약 0.36.0-training-session(269 ops, 7 op), Web 변경 없음. 회차·배정(회차 행 FOR UPDATE로 정원·이중 출석 직렬화)·출석(=이수 기록 PASS, `TrainingService.recordInTx` 공유)·취소·내 회차. 단위 175/175, training-session E2E 6/6, p13 8·customer-sla 6/6 회귀 통과. 시험은 4071 `training-session-e2e.mjs`(전제: sub-qms.inspector·approver·reviewer가 사용자 디렉터리에 있음).
- 고객 불만 6단계(DEC-050-6): API는 원격 브랜치 `qms/customer-complaint-steps-5-6`(origin/main `0796844` 기준 체리픽 4커밋 `a265683`·`9661d14`·`1ca47c5`·`ed39e4c`, 충돌은 app.module·dto·policy·main·test·README 양쪽 보존으로 해소, tsc 통과·단위 172/176=나머지 4건은 임시 워크트리 경로에서 AX-QMS 계약 파일을 못 찾는 환경 실패)에 푸시(`18_complaint_sla_alerts` 개발 DB 적용), 계약 0.35.0-customer-sla(262 ops), Web 변경 없음. SlaAlertService(스캔·수신함·메일 대기열), `slaMilestones` 정책, 라우트 `GET complaint-sla-alerts`·`POST .../scan`·`POST .../:id/read`, env `COMPLAINT_SLA_SCAN_MS`. 단위 170/170·customer-sla E2E 6/6·회귀 통과.
- P1~P13, O1~O3, 변경관리(DEC-044), COPQ(DEC-045), APQP·PPAP·AS9102(DEC-046), AI 지원(DEC-047). API origin/mkharry `888276e`(정책·mock·스키마 `4_assistant_ai` 개발 DB `qms`·`qms_o2` 적용 / 서비스·컨트롤러 / E2E 3커밋). 단위 146/146, E2E assistant-ai 10·p9 8. 계약 0.21.0-ai(191 Operation). Web 로컬 `e2dbb21`(총 로컬 웹 28커밋, H-10 갱신·번들 재생성): AI-assistant 질의·초안·해석 탭, 복사·사용 표시 분리(클립보드 차단 환경 대비). 4070을 임시 mock으로 띄워 브라우저 확인 후 원복.
- AI 저장 형식: AssistantExchange.kind(QA|초안 kind|해석 kind), usedAt. NCR_CODE는 citations에 추천 코드, 해석은 droppedCitations에 unverifiedNumbers.
- 고객 불만 5단계(DEC-050-5): API origin/mkharry `c3de7db`(`17_complaint_closure_confirmation`: complaints.confirmations·confirmed_at·reopen_count), 계약 0.34.0-customer-closure(259 ops), Web 변경 없음. 확인은 CLOSED·confirmedAt 없음일 때 한 번(updateMany 조건), 재오픈 시 D4~D8 삭제·IN_PROGRESS·closedAt 비움·confirmedAt 비움. 6단계는 SLA 임박·초과(접수+심각도별 일수, 서버 계산)를 사내 알림함·고객 메일(포털 링크만, 내용 없음)로 알림하며 SupplierMessage/relay 패턴을 재사용. AX-Platform `sync/main-into-mkharry`(4d0613b, origin/main 병합)는 로컬에만 있고 푸시 보류 중. 시험 환경은 mock·API 재기동 필요 시 start-one.sh 4071/4070.
- 고객 불만 4단계(DEC-050-4): API origin/mkharry `4503d82`(`16_complaint_inquiries`: complaint_inquiries), 계약 0.33.0-customer-inquiry(258 ops), Web 변경 없음. 질의 행 자체가 OPEN→ANSWERED, 새 불만 상태 없음, SLA 시계 정지 안 함. 5단계는 고객 종결 확인(승인/거부+만족도), 거부·낮은 만족도 시 재조사 재오픈+사내 알림+횟수 기록. 시험 4071 customer-inquiry-e2e 4단계.
- 고객 불만 3단계(DEC-050-3): API origin/mkharry `1d48086`(`15_customer_disclosure` 적용: complaints.customer_summary·disclosed_at·disclosed_by), 계약 0.32.0-customer-disclosure(254 ops), Web 변경 없음. 포털 가시성 = channel PORTAL 또는 disclosedAt 있음. 첨부는 PORTAL 채널 불만만(공개된 사내 불만은 읽기 전용). 4단계는 불만에 질의(사내 작성 → 고객 포털 회신) 스레드를 추가하고 상태 PENDING_CUSTOMER 같은 새 상태는 만들지 말고 질의 행 자체의 OPEN/ANSWERED로 관리(SLA 시계 일시정지 여부는 DEC-050 범위에 없음 → 정지 안 함). 시험 4071 customer-portal-e2e 11단계.
- 고객 불만 2단계(DEC-050-2): API origin/mkharry `99e4043`(`14_customer_portal` 적용, src/customer/customer-portal.*), 계약 0.31.0-customer-portal(252 ops), Web 변경 없음. 고객 realm은 협력사와 같은 포털 issuer·`customer_code` 클레임(Mock `/__portal-token?customer=`). 포털은 channel=PORTAL 불만만 보임 — 3단계에서 '고객 공개' 처리한 사내 불만·8D 요약을 추가로 노출해야 함(공개 플래그·작성자≠승인자). 포털 응답에 sla 포함(내부 목표라면 재검토). 시험 4071 customer-portal-e2e.
- 고객 불만 1단계(DEC-050-1): API origin/mkharry `76dca8c`(`13_customers` 적용, src/customer/*), 계약 0.30.0-customer(244 ops), Web 로컬 36커밋(/customers). SLA는 Customer.sla JSON(심각도별 respondDays·containDays·reportDays), 기한 계산 helper `slaDue`는 단계 3 이후 사용. 불만의 문자열 customerCode와 마스터는 아직 연결 안 함(2단계에서 포털 접수 시 마스터 코드 필수). 고객 realm은 협력사 portal 구조를 재사용(별도 issuer env 필요).
- 협력사 8단계(DEC-049-8): API origin/mkharry `f74094c`(`12_supplier_ppap` 적용, SupplierPpapService·ppap-submission.policy, 포털 7+사내 4 Operation), 계약 0.29.0-ppap(240 ops), Web 로컬 35커밋(/supplier-ppap 목록·상세, 메뉴). 제출서·검토 이력은 행+JSON(version 확인), 반려는 DRAFT 복귀(같은 건 재제출), 결과는 PPAP_DECIDED 수신함 알림. 시험 4071 portal-ppap-e2e. 포털 UI 미구현(API만).
- 협력사 7단계(DEC-049-7): API origin/mkharry `c4278d0`(`10_supplier_audits`·`11_supplier_audit_actors` 적용, SupplierAuditService·sqa.policy), 계약 0.28.0-sqa(229 ops), Web 로컬 34커밋(/supplier-audits 목록·상세, 메뉴). 점검표·지적은 감사 행 JSON(version 확인), 점검표는 코드 상수 1종(ponytail). 지적→SCAR 번호 `S-<감사번호>-Fnn`(감사번호 40자 이내). 포털에는 SQA 노출 없음(사내 전용). 시험 4071 sqa-e2e.
- 협력사 6단계(DEC-049-6): API origin/mkharry `1b13f84`(`9_supplier_messages` 적용, SupplierMessageService·Relay·mailer(표준 net/tls SMTP)), 계약 0.27.0-portal-message(220 ops), Web 로컬 33커밋(/suppliers/[id] 알림 패널). env `SMTP_HOST`·`SMTP_FROM`(둘 다 있어야 메일 켜짐)·`SMTP_PORT`·`SMTP_SECURE`(none|tls|starttls, 그 외 값은 메일 끔)·`SMTP_USER/PASSWORD`(TLS에서만 AUTH)·`PORTAL_BASE_URL`·`PORTAL_MAIL_POLL_MS`·`PORTAL_MAIL_BACKOFF_MS`·`PORTAL_CERT_SCAN_MS`. 시험은 `tests/e2e/mock-smtp.mjs`(SMTP 4025·로그 4026). 실 STARTTLS/TLS/AUTH·실 메일 서버는 미검증 → O4/O5·B-PC.
- 협력사 5단계(DEC-049-5): API origin/mkharry `7d3476a`(`8_supplier_notices` 적용, scorecard에 only 협력사 필터·금액 미조회, NoticeService), 계약 0.26.0-portal-notice(216 ops), Web 로컬 32커밋(/suppliers 공지 패널). 포털 평가표에 납기 지표 없음(입고 납기 데이터 필요 → ERP/MES Mock 소비자 단계에서).
- 협력사 4단계(DEC-049-4): API origin/mkharry `857f274`(`7_scar_attachments` 적용, ScarEvidenceService·portal 컨트롤러·사내 증빙 라우트), 계약 0.25.0-portal-scar(211 ops), Web 로컬 31커밋(SCAR 상세 증빙). 포털 multipart는 멱등 재생 제외(업로드가 내용 해시로 멱등). 업로드는 SCAR 행 잠금(updateMany) 안에서 ISSUED·20개 재확인.
- 협력사 3단계(DEC-049-3 포털 기반): env `OIDC_PORTAL_ISSUER`(없으면 포털 503)·`OIDC_PORTAL_AUDIENCE`(운영 필수)·`OIDC_PORTAL_ALLOWED_AZP`(기본 ax-qms-portal). Mock Keycloak `/__portal-token?supplier=&customer=&company=&user=`. start-one.sh에 포털 발급기관 export 추가. Web 포털 화면은 아직 없음(API만). 협력사 2단계(DEC-049-2 인증서): `supplier_certificates`(`6_supplier_certificates` 적용), 상태는 만료일로 서버 계산, 알림은 6단계에서. 협력사 1단계(DEC-049-1): API origin/mkharry `18eb0b0`(src/supplier·`5_supplier` 적용·lot 게이트 supplierStatusAcknowledged), 계약 0.22.0-supplier(198 ops), Web 로컬 29커밋(/suppliers). DEC-048·049 합의는 g2-web-approval.md.
2. 남은 일(순서)
1) 연계 DEC-058 2 PLM 변경·제품 동기화 보강 → 3 아웃바운드 웹훅(서명) → 4 연계 모니터링·실패 큐(수신 이벤트 FAILED 자동 재시도 포함)(범위는 g2-web-approval.md 확정, 별도 grill-me 불필요). 단계마다 단위+E2E+계약+푸시(`qms/integration-inbound` 위에 쌓기, 워크트리 `ax-platform-tr-29`~). 현재 계약 0.63.0-integration-inbound(339 ops), 마이그레이션 31까지, 단위 223.
2) (결정 완료) 신뢰성은 완료, 알림·BI·연계 범위는 DEC-056~058로 확정됨.
3) O4 검증(docker 빌드·compose·migrate·실 pg_dump 복구 리허설), O5 전환. B-PC: H-10 번들 push, H-09·H-04·H-05·H-06.
3. 결정 대기: PR 5+4+4개 — 원격 스택 브랜치를 이 순서로 열어야 함(앞 브랜치 위): `qms/customer-complaint-steps-5-6` → `qms/training-sessions` → `-exams` → `-matrix` → `-alerts` → `qms/internal-audit-plan` → `-conduct` → `-capa` → `-close` → `qms/maintenance-assets` → `-plans` → `-breakdowns` → `-kpi` → `qms/pfmea-risk` → `-actions` → `-row-links` → `qms/reliability-field` → `-stats` → `-weibull` → `qms/reliability-pfmea` → `qms/notify-subscription` → `qms/notify-escalation` → `qms/notify-events` → `qms/notify-history` → `qms/bi-dashboard` → `qms/bi-trend`. 사용자가 말할 때까지 PR 열지 않음. 임시 워크트리 `ax-platform-tr`~`-tr-25`(`%LOCALAPPDATA%\Temp`) 정리도 지시 대기. AX-Platform `sync/main-into-mkharry`(4d0613b, origin/main 5커밋 병합·충돌 1건 `qms-events.controller.ts`는 main 버전 채택, 임시 워크트리 `%LOCALAPPDATA%\Temp\ax-platform-merge`)는 사용자가 푸시 보류 → 푸시·정리(`git worktree remove`) 지시를 기다린다. 기존 로컬 `mkharry`는 원격과 갈라져(36/2) 있고 미커밋 변경 265건이 있어 건드리지 않음. AX-QMS는 PR #6으로 main에 병합 완료, mkharry=origin/mkharry.  임시 워크트리 `%LOCALAPPDATA%\Temp\ax-platform-cp56`(브랜치 `qms/customer-complaint-steps-5-6`, 푸시 완료) 정리 여부(`git worktree remove`). DEC-QP-003(R4), 진척 보고서 artifact 재게시 시점(로컬 v1.5, 변경관리·COPQ 미반영).
4. 환경
- 백그라운드: PG 55432, Mock Keycloak 8081, Mock PLM 4041, mock-notify 4051, mock-smtp 4025·4026, API 4070·4071(재기동 중이면 포트 확인: PowerShell TcpClient로 점검, netstat·ls는 느려 멈출 수 있음). 세션 종료 시 mock·PG는 중지되므로 재기동은 PowerShell `Start-Process node tests/e2e/mock-*.mjs`, PG는 `bash $LOCALAPPDATA/ax-qms-pg/start.sh`, API는 Bash 도구에서 `nohup bash start-one.sh <port>`. 도구 원본 `%LOCALAPPDATA%\ax-qms-tools\`. API 종료는 `netstat -ano` 확인 후 taskkill(TaskStop만으론 node 잔존). qms-web preview 3004 → API 4070(PLM 미연계라 제품명 대신 ID 앞자리 표시). 비밀값은 노트에 쓰지 않는다.
5. 주의
- **푸시 절차(2026-12-14)**: 개발·시험은 원 AX-Platform 트리(로컬 mkharry, 변경 265건·건드리지 않음)에서 하고, 올릴 때는 `git worktree add -b <브랜치> <경로> <기준 브랜치>`로 새 워크트리를 만들어 파일을 옮긴 뒤 논리 단위 커밋→`git push -u origin <브랜치>`. 공유 파일(schema·app.module·README)은 통째 복사하지 말고 python 앵커 패치로 적용하고(`tr_patch.py` 참고), 통째 복사는 main과 blob 해시가 같은 파일만. 새 워크트리는 `apps/qms/node_modules`를 원 경로 정션으로 연결해 tsc 검증 후 정션만 `rmdir`로 제거(내용 삭제 금지). 대기 중인 브랜치: `qms/customer-complaint-steps-5-6`(ed39e4c), `qms/training-sessions`(a40d465, 앞 브랜치 위), `qms/training-exams`, `qms/training-matrix`, `qms/training-alerts`(각각 앞 브랜치 위) — PR 순서대로 병합. 임시 워크트리 `ax-platform-tr`·`-tr-2`·`-tr-3`·`-tr-4` 정리 여부. 2단계 브랜치는 첫 푸시에서 schema·app.module이 빠져 후속 커밋 `3bbf49d`로 보강(이후 브랜치 tsc 확인 절차 추가).
- **원격 상태(2026-12-14)**: AX-Platform 원격에 `mkharry`가 없고 `main`이 PR #11까지 앞서 있다(4단계 `4503d82`까지는 main에 병합됨). `split-push.sh`는 `refs/heads/mkharry`로 푸시하므로 fast-forward 거부로 실패한다 — 로그의 `api <hash>` 줄은 푸시 전 출력이라 성공 증거가 아니다(`hint: fast-forwards`·`git ls-remote`로 확인). 다음 API 변경은 최신 `origin/main` 기준 새 브랜치로 올린다. 보류 병합 브랜치 `sync/main-into-mkharry`(4d0613b)는 main이 45커밋 앞서 낡았다.
- **마이그레이션 함정**: split-push는 로컬 `origin/mkharry` ref를 갱신하지 않아 stale. 이 ref로 `migrate diff`하면 이미 푸시된 컬럼이 SQL에 섞인다(18번에서 발생) → 먼저 `git fetch origin`하거나 SQL을 새 테이블/컬럼만 남기게 손으로 다듬고, deploy 전 눈으로 확인. 실패 시 `prisma migrate resolve --rolled-back <이름>` 후 재배포.
- AX-Platform blobless → `git status`·`diff --stat` 금지. split-push(느림, 백그라운드)·web-commit 동시 실행 금지. A-PC에 docker·pg_dump 없음.
- 마이그레이션 생성: `git show HEAD:platform/apps/qms/prisma/schema.prisma`를 임시 파일로 두고 `prisma migrate diff --from-schema-datamodel <옛> --to-schema-datamodel prisma/schema.prisma --script`. `prisma generate`는 API 중지 후(엔진 DLL 잠금). DB URL은 start-one.sh에서 읽되 출력하지 않는다(bash `${U/..}` 치환 금지 — `?`가 글롭, sed 사용).
- COPQ 월 마감은 해제 불가 → E2E는 과거 임의 월(1000~1999년) 사용. 마감 월 기록의 역분개는 현재 월에 쌓인다(개발 DB 2026-12에 E2E 역분개 잔존).
- openapi 추가 시 description은 JSON 문자열로 넣는다(`: ` 포함 평문은 YAML 오류). js-yaml은 `AX-Platform/platform/node_modules/.pnpm/js-yaml@4.3.0/node_modules/js-yaml`.
- Windows curl 본문 한글 깨짐 → node. bash heredoc에 복잡한 Python 금지 → 스크래치 파일로. `.env*` 읽지 않는다.
- `/tmp`는 Windows python에서 안 보인다 → 스크래치패드 경로(`cygpath -m`) 사용. Python 문자열 안에 넣은 정규식 백슬래시가 깨지므로 TS 편집은 Edit 도구로. stdin 없는 `cat > 파일`은 멈춘다. migrate deploy용 DB URL은 `sed -n "s/.*DATABASE_URL='\([^']*\)'.*/\1/p"`로 읽고 `55432/qms?`만 치환(출력 금지).
