# AX-QMS G0 도메인 상세설계 기준선

이 문서는 2026-07-18 사용자 승인으로 G0 기준선화했다. Claude 주 책임자와 EA Board 추인 전 변경이 필요한 경우 차이를 기록하고 제품 코드 착수 전에 조정한다.

## 1. Business Outcome

- 검사기준부터 품질 판정, 부적합, 처분, CAPA 효과성 검증까지 하나의 Quality-to-Resolution 흐름으로 추적한다.
- 품질 판정의 Owner와 생산·물류·회계 실행의 Owner를 분리해 중복 원본과 Dual Write를 제거한다.
- Product Revision, Work Order, Partner, PO·SO, Lot·Serial, 고객 Claim을 품질 Case에 상관키로 연결한다.
- 모든 승인·정정·처분에 근거와 감사 증적을 남긴다.

## 2. Ubiquitous Language

| 용어 | 정의 |
|---|---|
| Inspection Specification | 적용 대상·특성·규격·샘플링·판정규칙을 버전으로 관리하는 검사기준 |
| Inspection Lot | 한 검사 실행 단위와 적용 기준 Snapshot, 시료, 측정, 판정을 묶는 Aggregate |
| Measurement | 특성별 실제 측정값 또는 정성 판정의 append-only 증적 |
| Quality Decision | 적용 기준에 따라 내린 PASS·FAIL·CONDITIONAL_ACCEPT 판정 |
| Nonconformance | 요구사항 불충족의 원본 기록과 Containment·원인·처분 이력 |
| Containment | 원인 확정 전 확산을 막기 위한 임시 통제 결정 |
| Disposition | USE_AS_IS·REWORK·REPAIR·RETURN_TO_VENDOR·SCRAP·SORT 중 승인된 처리 결정 |
| CAPA | 원인 제거와 재발 방지를 위한 시정·예방조치 및 효과성 검증 |
| Quality Case | 검사·NCR·CAPA·Claim·외부 실행 결과를 연결하는 조회 상관관계 |
| Execution Request | QMS 처분을 MES·WMS·ERP가 각자 소유 업무로 실행하도록 요청하는 Event |

## 3. Context Map

| Context | 관계 | QMS가 소비 | QMS가 제공 | 금지사항 |
|---|---|---|---|---|
| PLM | Upstream Supplier | Released Product·Revision·ECO Baseline | 품질 Feedback와 NCR 영향 참조 | Product·EBOM·ECO 변경 |
| MES | Partnership | Work Order·Operation·생산실적·재작업 완료 | 공정검사 기준·판정·재작업 요청 | 생산·재작업 실행 원본 변경 |
| WMS | Partnership | 입출고·Lot·Serial·Hold·이동 실행 결과 | 수입·출하 판정·Hold·Release·폐기 요청 | 실물재고 직접 변경 |
| ERP | Customer/Supplier | Company·Site·Partner·PO·SO·원가 참조 | 검사·NCR·공급사 품질 결과 | 거래·원가·회계 변경 |
| CRM | Partnership | 고객 Claim·접점 식별자 | 품질 조사·8D·CAPA 상태 | Claim 접수 원본 변경 |
| SCM | Downstream Consumer | 공급 위험 참조 | 공급 품질 Event | 공급계획 변경 |
| EIS/Data Platform | Downstream Consumer | KPI 정의 | 품질 Fact·Event | 전사 KPI 정의 변경 |
| IAM | Generic Upstream | JWT·역할·회사 Claim | 권한결정 감사 | 자체 사용자 원본 생성 |
| Platform Event Bus | Generic Upstream | 전달·재시도·DLQ | CloudEvents Outbox | 중앙 Catalog 직접 변경 |

## 4. Aggregate

### 4.1 InspectionSpecification

검사 유형, 적용 Product·Revision·공정·공급사 범위, 유효기간, 샘플링 방식과 검사 특성을 버전으로 관리한다.

핵심 불변식.

- ACTIVE 기준은 직접 수정하지 않고 새 Revision으로 대체한다.
- 같은 회사·적용범위·검사유형에서 유효기간이 겹치는 ACTIVE Revision을 금지한다.
- 정량 특성은 단위와 LSL·USL 중 필요한 규격을 가져야 하며 LSL은 USL보다 작아야 한다.
- 정성 특성은 허용값 집합 또는 명시적 판정규칙을 가져야 한다.
- 작성자와 활성 승인자는 승인된 직무분리를 따라야 한다.

상태 후보.

`DRAFT → IN_REVIEW → ACTIVE → SUPERSEDED | OBSOLETE`

### 4.2 InspectionLot

검사 촉발 원본, 대상 Product·Revision·Lot·Serial, 검사기준 Snapshot, 시료와 측정·판정을 묶는다.

핵심 불변식.

- 검사를 시작할 때 적용 InspectionSpecification Revision과 특성 Snapshot을 고정한다.
- Measurement는 삭제·덮어쓰기하지 않는다. 정정은 원 Measurement ID와 사유를 가진 새 기록으로 남긴다.
- 필수 시료·특성의 측정이 없으면 완료할 수 없다.
- 기준 Snapshot과 실제 측정에서 결정 가능한 판정을 사용자가 임의로 바꿀 수 없다.
- FAIL 또는 조건부 승인에는 Nonconformance 또는 승인된 예외 근거가 필요하다.

상태 후보.

`PLANNED → READY → IN_PROGRESS → COMPLETED | CANCELLED`

외부 Event로 생성된 Lot은 적용 기준·참조가 모두 해석되면 READY로 생성한다. 참조가 아직 도착하지 않은 경우 PLANNED로 보존하고 멱등 Projection 해석이 완료되면 내부 전이로 READY가 된다. 사용자가 임의로 READY 전이를 호출하는 API는 두지 않는다.

판정 후보.

`PENDING | PASS | FAIL | CONDITIONAL_ACCEPT`

### 4.3 Nonconformance

부적합, 영향 대상, Containment, 원인분석, 처분과 실행 결과를 관리한다.

핵심 불변식.

- OPEN 시 발생원·대상·심각도·증적이 필요하다.
- 중대 부적합은 Containment 결정 전 처분 단계로 갈 수 없다.
- 처분 승인과 MES·WMS·ERP 실행 완료를 별도 상태·증적으로 보존한다.
- USE_AS_IS와 규격 이탈 특채는 승인된 특채 권한과 사유가 필요하다.
- 연결된 실행 요청이 실패 또는 미완료이면 종결할 수 없다.

상태 후보.

`OPEN → CONTAINED → UNDER_ANALYSIS → DISPOSITIONED → CLOSED`

### 4.4 CAPA

원인, 시정·예방조치, 담당자·기한, 실행 증적과 효과성 검토를 관리한다.

핵심 불변식.

- CAPA는 최소 하나의 NCR·Claim·감사 Finding 또는 품질 Trend를 출처로 가진다.
- DRAFT 생성 시 출처·담당기한을 고정하고 원인분석·효과성 기준·Action을 보완한다.
- 원인분석·효과성 기준 없이 검토 제출할 수 없고 승인된 Action 없이 실행 단계로 갈 수 없다.
- Action 완료자와 효과성 검토자는 승인된 직무분리를 따라야 한다.
- 효과성 기준·관찰기간·검증 결과가 없으면 종료할 수 없다.
- 효과성 실패는 CAPA를 재개하거나 후속 CAPA를 연결해야 한다.

상태 후보.

`DRAFT → IN_REVIEW → APPROVED → IN_PROGRESS → EFFECTIVENESS_REVIEW → CLOSED`

APPROVED 상태는 승인 증적을 보존하며 `startCapa`가 실행 책임자와 기한을 확인한 뒤 IN_PROGRESS로 전이한다.

## 5. 역할 후보

| 역할 | 허용 책임 |
|---|---|
| `qms:inspector` | 검사 Lot 시작, 측정 등록, 완료 요청 |
| `qms:engineer` | 검사기준·NCR·원인분석·CAPA 작성 |
| `qms:reviewer` | 검사기준 검토, NCR·CAPA 검토 |
| `qms:approver` | 검사기준 활성, 처분·CAPA 승인 |
| `qms:effectiveness-reviewer` | CAPA 효과성 검토 |
| `qms:viewer` | 회사 경계 내 조회 |

정확한 역할 매핑과 자기 승인 금지 조합은 사용자·Claude 승인 대상이다. `@ax/auth`의 Claim을 사용하고 자체 사용자·역할 테이블은 만들지 않는다.

## 6. 결정표 후보

### 6.1 검사 완료

| 조건 | 결과 |
|---|---|
| 필수 측정 누락 | 완료 거부 |
| 모든 결과 규격 충족 | PASS |
| 하나 이상 규격 이탈 | FAIL과 NCR 필요 |
| 승인된 예외와 특채 근거 존재 | CONDITIONAL_ACCEPT |

### 6.2 처분 실행 Owner

| 처분 | 결정 Owner | 실행 Owner |
|---|---|---|
| HOLD·RELEASE·SORT·RETURN_TO_VENDOR·SCRAP 재고 이동 | QMS | WMS |
| REWORK·REPAIR 생산 실행 | QMS | MES |
| 공급사 반품·Debit·회계 반영 | QMS 품질 근거, ERP 상업 결정 | ERP |
| 고객 커뮤니케이션·Claim 종결 | QMS 품질 조사 결과 | CRM |

## 7. 데이터 규칙

- QMS 내부 ID는 UUID를 사용한다.
- `companyCode`는 JWT Claim 경계이며 모든 Aggregate·감사·Event에 보존한다.
- 외부 ID는 `sourceSystem`, `referenceType`, `referenceId` 값으로 저장하고 외부 FK를 금지한다.
- 수량·측정값은 Decimal 문자열로 API·Event 정밀도를 보존한다.
- 상태 변경은 낙관적 Version과 Idempotency-Key로 중복·동시 실행을 차단한다.
- 업무 변경, AuditLog, Outbox는 한 DB 트랜잭션으로 기록한다.
- Company 간 직접 조회는 존재 여부를 노출하지 않도록 404로 처리한다.

## 8. 이월 항목

- AQL·ANSI/ASQ Z1.4 등 구체 샘플링 표준과 전자업종별 검사 특성 템플릿.
- 중대도별 Containment SLA와 특채 승인 금액·위험 한도.
- 규제 전자서명, 보존기간, Legal Hold 정책.
- SPC 관리도·Cp/Cpk·공급사 Scorecard의 G2 이후 범위.
- ERP·MES 현행 품질 데이터 Mapping과 Cutover Reconciliation Rule.
