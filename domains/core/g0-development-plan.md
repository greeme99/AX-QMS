# AX-QMS G0 개발계획

## 1. 목적

AX-Platform 설계 기준에 따라 AX-QMS를 독립 Platform-Native 품질 Core Domain으로 구축한다. 이번 G0는 코드를 만드는 단계가 아니라 Quality-to-Resolution의 업무 소유권, 경계, 상태, 계약과 승인 조건을 확정하는 단계다.

## 2. 기준선

- `Project_document/05_통합개발계획서_Enterprise_Digital_Platform_v1.md`의 P3, S3, 데이터 소유권과 시나리오 B.
- `Project_document/06_Platform_Standard_ADR_v1.md`의 ADR-001~007, ADR-014~017.
- `Project_document/04_Enterprise Digital Platform 구축방법론.md`의 Quality-to-Resolution, Gate 4, Gate 6, 품질관리 기준.
- `AX-PLM/domains/core/g0-domain-design.md`의 PLM→QMS Product·Revision Baseline 경계.
- ERP·MES의 기존 품질 기능은 목표 기준선이 아니라 전환 대상 현행 자산으로 취급한다.

## 3. 설계 순서

Business → Process → Domain → Data → Event → API → UI → Code 순서를 유지한다.

## 4. 목표 프로세스

1. 품질 담당자가 적용 대상과 유효기간을 가진 검사기준 Revision을 작성·검토·승인한다.
2. 구매입고, 생산공정, 생산완료, 출하 또는 고객 Claim이 검사·품질 Case를 촉발한다.
3. QMS가 검사 Lot을 만들고 시료·측정결과·검사 증적을 기록한다.
4. 승인된 기준으로 품질 판정을 내리고 필요 시 NCR과 Containment를 연다.
5. 품질 담당자가 원인분석과 처분을 승인한다. MES·WMS·ERP는 각자 소유 실행을 수행하고 결과를 회신한다.
6. 중대·반복 이슈는 CAPA와 8D로 승격한다.
7. 조치 완료 후 효과성을 검증하고 재발 위험이 해소된 경우 Case를 종결한다.
8. 품질 이력과 Event를 EIS/Data Platform에 제공하고 운영 KPI는 QMS에서 파생 조회한다.

## 5. Bounded Context 후보

| Context | 책임 | 주요 Aggregate |
|---|---|---|
| Quality Specification | 검사기준·샘플링·판정규칙 Revision | InspectionSpecification |
| Inspection Execution | 검사 Lot·시료·측정·판정 증적 | InspectionLot |
| Nonconformance | NCR·Containment·원인·처분 | Nonconformance |
| Corrective Action | CAPA·8D·조치·효과성 검증 | CAPA |
| Quality Integration | 외부 Event Inbox·Projection·Outbox | ProcessedEvent, IntegrationProjection |

G1에서 다섯 서비스를 분리하지 않는다. 하나의 `apps/qms` 모듈러 모놀리스와 `qms` 스키마 안에서 모듈 경계만 유지한다.

## 6. 상태전이 후보

업무 워크숍 승인 전 코드에 고정하지 않는다.

| Aggregate | 상태전이 후보 |
|---|---|
| InspectionSpecification | DRAFT → IN_REVIEW → ACTIVE → SUPERSEDED 또는 OBSOLETE |
| InspectionLot | PLANNED → READY → IN_PROGRESS → COMPLETED 또는 CANCELLED |
| Nonconformance | OPEN → CONTAINED → UNDER_ANALYSIS → DISPOSITIONED → CLOSED |
| CAPA | DRAFT → IN_REVIEW → APPROVED → IN_PROGRESS → EFFECTIVENESS_REVIEW → CLOSED |

## 7. 통합 경계 후보

| 시스템 | QMS가 소비 | QMS가 제공 | 금지사항 |
|---|---|---|---|
| PLM | Released Product·Revision·ECO Baseline | 품질 Feedback·NCR 영향 참조 | Product·EBOM·ECO 변경 |
| MES | Work Order·Operation·생산실적·재작업 결과 | 공정 검사기준·품질 판정·재작업 요청 | 생산실적·Routing·재작업 실행 변경 |
| WMS | 입고·출고·Lot·Serial·Hold 실행 결과 | 수입·출하 판정·Hold 또는 Release 요청 | 실물재고·Location 직접 변경 |
| ERP | Partner·PO·SO·회사·사업장·원가 참조 | 검사·NCR·공급사 품질 결과 | 발주·회계·원가 직접 변경 |
| CRM | 고객 Claim과 고객 접점 식별자 | 품질 조사·8D·CAPA 상태 | Claim 접수 원본 변경 |
| SCM | 공급계획·공급사 위험 참조 | 공급 품질 Event | 공급계획 변경 |
| EIS/Data Platform | KPI 정의 | 품질 Event·Fact | 전사 KPI 원본 정의 |

## 8. Event 후보

중앙 `event-schema`에는 Platform Team 승인 후 등록한다.

- `com.ax.qms.inspection-specification.activated.v1`
- `com.ax.qms.inspection.completed.v1`
- `com.ax.qms.nonconformance.raised.v1`
- `com.ax.qms.disposition.decided.v1`
- `com.ax.qms.quality-hold.requested.v1`
- `com.ax.qms.quality-release.requested.v1`
- `com.ax.qms.capa.opened.v1`
- `com.ax.qms.capa.completed.v1`

모든 Event는 CloudEvents 1.0, 회사 경계, correlation/causation, schemaVersion, 발생 주체, 대상 외부 식별자를 포함한다. Hold·Release Event는 실행 완료가 아니라 요청임을 이름과 Payload에서 구분한다.

## 9. API 후보

- `/api/v1/inspection-specifications`
- `/api/v1/inspection-lots`
- `/api/v1/nonconformances`
- `/api/v1/nonconformances/{id}/disposition`
- `/api/v1/capas`
- `/api/v1/capas/{id}/effectiveness-review`
- `/api/v1/quality-cases/{id}/traceability`

쓰기는 Idempotency-Key를 요구하고 상태변경 충돌은 낙관적 Version으로 차단한다. 실패 응답은 RFC 9457을 사용한다. UI 전용 집계는 Domain API와 분리된 BFF 후보로 후속 설계한다.

## 10. 단계별 산출물과 Gate

### G0 업무·도메인·계약 설계

- 소유권·Context Map·Aggregate·상태전이·역할·불변식.
- OpenAPI 3.1, Event Proposal, E2E 시나리오, 기존 데이터 전환안.
- 사용자·Claude·EA 승인과 필요 시 ADR 편입.

### G1 공통 골격

- `AX-Platform/platform/apps/qms`, NestJS, Prisma 6, PostgreSQL `qms` 스키마.
- OIDC/RBAC, RFC 9457, DB 멱등성, 감사로그, Transactional Outbox, Inbox, Health.
- 업무 Aggregate는 G2 전 승인된 범위만 추가한다.

### G2 수직기능

- G2-1 검사기준·검사·판정.
- G2-2 NCR·Containment·Disposition과 실행 연계.
- G2-3 CAPA·8D·효과성 검증.

### G3 전환

- ERP·MES 현행 품질 데이터 Mapping, Shadow 적재, Dry Run, Reconciliation, Cutover, Rollback.
- Cutover 전 운영 Dual Write를 금지한다.

### G4 Gate 6

- Quality-to-Resolution E2E, 계약 테스트, 보안·직무분리, 감사·추적성, 성능·복구, 운영 Runbook.

## 11. E2E 검증 후보

1. 구매입고 → 수입검사 → 불합격 → WMS Hold → 공급사 NCR → CAPA → 효과성 검증.
2. 생산공정 → 측정 이상 → NCR → MES 재작업 → 재검사 → 종결.
3. 출하검사 → 불합격 → 출하 차단 요청 → 재판정 → Release 요청.
4. CRM 고객 Claim → QMS 품질 Case → 8D·CAPA → CRM 상태 회신.
5. PLM Revision 변경 → 새 검사기준 Revision 적용 → 이전 Lot의 기준·판정 재현.

## 12. G0 결정 요청

| ID | 결정 | 권고안 |
|---|---|---|
| DEC-QMS-001 | 배포 위치와 스키마 | `AX-Platform/platform/apps/qms`, `qms` |
| DEC-QMS-002 | 검사 원본 소유권 | 검사기준·Lot·측정·판정은 QMS 원본. MES·WMS UI는 QMS API 입력 채널 |
| DEC-QMS-003 | 처분과 실행 경계 | QMS가 품질 처분 결정. MES·WMS·ERP가 소유 업무를 실행하고 결과 Event 회신 |
| DEC-QMS-004 | CRM Claim 경계 | CRM이 접수·고객접점 원본, QMS가 품질 조사·NCR·CAPA 원본 |
| DEC-QMS-005 | 1차 MVP | 검사기준·검사·NCR·처분·CAPA·8D. SPC/SQC·공급사 평가 고도화는 후속 |
| DEC-QMS-006 | 구조 | 단일 배포 모듈러 모놀리스. 초기 Microservice 분리 금지 |

## 13. 구현 차단 조건

DEC-QMS-001~006, 상태전이, 역할·직무분리, E2E 후보가 승인되고 OpenAPI·Event 계약의 정적 검증이 끝나기 전에는 G1 제품 코드를 만들지 않는다.

