# TASK PLAN (core)

상세 단계와 승인 항목은 `g0-development-plan.md`를 기준으로 한다.

## 작업 등급

T1 전략·설계. QMS와 PLM·MES·WMS·ERP·CRM 사이의 품질 원본 소유권, 품질 판정, 실행 경계를 확정한다.

## G0 계획

1. 승인 ADR과 기존 ERP·MES·PLM 설계자산을 대조해 품질 데이터의 현재·목표 Owner를 정리한다. 검증은 데이터별 Owner·Consumer·금지사항 표로 확인한다.
2. Quality-to-Resolution 프로세스와 Aggregate·상태전이·역할 후보를 정의한다. 검증은 검사부터 CAPA 효과성 검증까지 추적되는지 확인한다.
3. MES·WMS·ERP·CRM 연계 경계와 기존 중복 기능의 전환 방식을 설계한다. 검증은 다른 시스템 원본 쓰기와 Dual Write가 없는지 확인한다.
4. OpenAPI·Event·E2E 계약 후보를 작성한다. 검증은 Contract-First, RFC 9457, CloudEvents, 멱등성 기준으로 확인한다.
5. G0 승인 체크리스트를 Claude·프로젝트 책임자에게 제출한다. 검증은 승인 전 `apps/qms` 구현이 차단되어 있는지 확인한다.

## G1 이후 제안 순서

G0 승인 전에는 확정하지 않는다.

1. G1 Platform-Native 공통 골격과 인증·오류·멱등성·감사·Outbox·Health.
2. G2-1 검사기준 Revision과 검사 Lot·측정·판정.
3. G2-2 NCR·Containment·Disposition과 MES·WMS 실행 연계.
4. G2-3 CAPA·8D·효과성 검증과 CRM·ERP·SCM 연계.
5. G3 기존 ERP·MES 품질 데이터 Shadow 대사와 원본 전환.
6. G4 Quality-to-Resolution E2E, Gate 6와 운영 준비.

## 사용자 승인 후 실행계획

1. G0 추인. 사용자 승인된 DEC-QMS-001~013, 상태전이, 직무분리와 E2E-QMS-001~010을 Claude 주 책임자·EA Board에 제출한다. 검증은 중앙 ADR 편입 또는 서면 G1 착수 승인으로 확인한다.
2. 플랫폼 계약. QMS 발행 Event 8종과 실행 완료 회신 Event 3종을 Platform Team에 등록 요청한다. 검증은 중앙 Catalog ID와 호환성 검토 결과로 확인한다.
3. G1 골격. 추인 후 `apps/qms`에 인증·회사경계·오류·멱등성·감사·Outbox·Inbox·Health만 구현한다. 검증은 Prisma, 타입체크, 단위·통합 테스트와 빌드로 확인한다.
4. G2 수직기능. 검사기준·검사 실행, NCR·처분, CAPA·8D 순으로 계약의 32개 Operation을 구현한다. 검증은 정책 테스트와 E2E-QMS-001~009로 확인한다.
5. G3 전환과 Gate 6. 활성 건과 핵심 이력만 Shadow 이관하고 두 번의 Dry Run, 100% 대사, Cutover·Rollback 리허설을 수행한다. 검증은 E2E-QMS-010과 Pilot Gate 6 증적으로 확인한다.

G0는 사용자 승인 후 Claude·EA가 06 ADR-019로 비준했다. 사용자 G1·G2 착수 승인 범위의 Backend 구현은 완료됐고 Web·실 Adapter·Pilot Gate는 06 ADR-020 동결을 따른다.

2026-07-18 사용자가 `g1-g2-user-authorization-note.md` 범위로 G1·G2 착수를 승인했다. 구현은 공통 인프라, 핵심 정책, API 수직기능, 검증 순서로 진행하며 중앙 Package와 다른 앱은 변경하지 않는다.

## 현재 완료 조건

- `context.md`와 `g0-development-plan.md`에 업무·소유권·경계·단계·Gate가 기록된다.
- `checklist.md`와 `context-notes.md`가 현재 승인 상태와 일치한다.
- 문서 내부 경로와 필수 기준선 참조가 정적 검증된다.
- Claude 소유 자산, 중앙 packages, 다른 시스템과 제품 코드는 변경되지 않는다.

## G0 상세설계 진행 결과

2026-07-18 Context Map, 4개 업무 Aggregate, 상태전이·역할·결정표 후보를 `g0-domain-design.md`에 작성했다. OpenAPI 3.1 후보 32개 Operation, QMS 발행 Event 8종, 소비 Event 11종, 실행 완료 필수 회신 3종, E2E 시나리오 10종과 DEC-QMS-001~013 승인 체크리스트를 작성했다.

YAML 파싱, operationId·경로 파라미터·쓰기 멱등성·동시성 헤더·RFC 9457·내부 Reference·Event 전달정책 정적 검증이 통과했다. 제품 코드는 G0 승인 전까지 차단한다.

독립 Evaluator 검수에서 CAPA Draft 수정·실행 시작, 측정 정정 의존성, 실행 대상 Reference, 실행 시스템 완료 회신의 누락을 보강했다. 결과는 `g0-evaluator-report.md`에 Conditional Pass로 기록했다.

## 2026-07-25 C-2 이벤트 소비자 확정 계획

1. QMS 발행 9종을 처분 결정과 실행 책임 분리 원칙에 대조한다. 검증은 MES·WMS·ERP·CRM이 QMS 원본을 직접 변경하지 않는지 확인한다.
2. Wave 4에서 실소비가 필요한 이벤트와 EIS 후속 소비 또는 발행 보류 이벤트를 구분한다. 검증은 D2 5종이 소비자 없이 D1으로 승격되지 않는 것으로 한다.
3. 결과를 `AX-QMS/context-notes.md`에 회신한다. 검증은 9종 모두에 소비자와 목표 Wave 또는 보류 사유가 있는 것으로 한다.

## 2026-07-25 R-3-1 소비자 엔드포인트 계약 초안 계획

1. 소비자 확정 QMS 발행 6종의 Payload와 MES·WMS·ERP·CRM 실행 책임을 대조한다. 검증은 QMS 원본과 실행 완료를 혼동하지 않는 것으로 한다.
2. 수신 경로, CloudEvents 요청 필드, Inbox 멱등 키와 응답 상태를 초안으로 작성한다. 검증은 다중 대상 Event에서 `targetSystem`이 자기 도메인이 아닌 요청을 422로 거부하는 것으로 한다.
3. 초안과 승인 필요사항을 QMS Context Notes에 회신한다. 검증은 중앙 Catalog와 타 도메인 코드를 변경하지 않은 것으로 한다.

## 2026-07-26 R-6 Event Archive QMS 배선 계획

1. `qms.outbox`의 `archived_at`과 Prisma 모델을 정합화한다. 검증은 Prisma validate로 한다.
2. 승인 전 Broker `log` 경계와 분리된 Archive 재시도 배치를 구성한다. 검증은 Archive 실패가 업무 `published_at`·`attempts`를 변경하지 않는 것으로 한다.
3. `ARCHIVE_URL` 설정과 Readiness 적체 관측을 추가한다. 검증은 production URL 누락 거부와 회귀 테스트로 한다.
4. P-B9를 유지하고, 중앙 Event Catalog·업무 소비자 계약·타 도메인 코드는 변경하지 않는다.

## 2026-07-29 R-7 QMS OIDC SoD와 R-8 포트 정정 계획

1. Keycloak 개발 realm에 `qms:engineer`·`qms:reviewer`·`qms:approver` 역할과 분리된 세 사용자를 멱등 시드한다. 검증은 세 토큰의 `sub`·`company_code`·업무 역할을 확인하는 것으로 한다.
2. 검사기준 `submit → review → activate`를 세 OIDC 사용자로 실행한다. 검증은 `com.ax.qms.inspection-specification.activated.v1`이 QMS Outbox에 생성되고 Archive 원문과 event_id·type이 일치하는 것으로 한다.
3. 동일 사용자의 review·activate는 403으로 거부하고, 예기치 않은 500은 예외 필터가 스택과 요청 정보를 로그에 남기게 한다. 검증은 정책·HTTP 경계 회귀 테스트와 런타임 응답으로 한다.
4. CRM·QMS의 기본 포트를 문서 20 §3.2 확정값 4060·4070으로 정정한다. 검증은 설정 단위 테스트와 두 앱의 동시 기동으로 한다.
5. Claude 소유 관측 하네스는 수정하지 않는다. 현재 하네스가 OIDC 업무 요청에 Bearer 토큰을 주입하지 않는 한계는 Context Notes에 인수 차단으로 남긴다.

## 2026-07-29 QMS Web Workbench 별도 작업 계획

1. 사용자 승인에 따라 `apps/qms-web`을 포트 3004로 신설하고 QMS API 4070을 동일 출처 프록시로만 연결한다. 검증은 Web 서버와 QMS Health 응답으로 한다.
2. 검사기준 생성과 `submit → review → activate` 업무 경로를 화면에 연결한다. 검증은 기존 QMS 역할과 If-Match-Version 헤더를 그대로 전달하는 것으로 한다.
3. 검사 Lot·NCR·CAPA는 현황 조회만 제공한다. 외부 원본 생성·처분 실행·MES·WMS 조작은 범위 밖으로 유지한다.
4. 역할별 Keycloak 토큰은 브라우저 세션에만 보관하고, 세 역할의 분리와 SoD 거부는 서버 정책에 위임한다. 검증은 무토큰 요청의 기존 401과 서로 다른 역할 토큰 전환 경로로 한다.
5. TypeScript strict·Next.js build·QMS Learning Loop 및 로컬 HTTP 상태를 확인하고, 결과를 Context Notes에 기록한다.

## 2026-07-29 MES 룩앤필 정렬 계획

1. 제공된 MES 화면을 기준으로 2단 네이비 헤더, 좌측 QMS 메뉴, 밝은 업무 캔버스와 상태 KPI 카드를 적용한다. 검증은 검사기준 SoD API 호출과 토큰 보관이 변하지 않는 것으로 한다.
2. 플랫폼 공용 패키지 없이 QMS Web 컴포넌트와 CSS만 수정한다. 검증은 TypeScript strict·Next.js build·로컬 화면 확인으로 한다.
