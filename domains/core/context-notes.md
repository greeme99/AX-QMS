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
