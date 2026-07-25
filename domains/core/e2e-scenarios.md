# AX-QMS G0 End-to-End 시나리오 기준선

## E2E-QMS-001. 수입검사 불합격과 공급사 CAPA

- 시작 조건. ERP PO와 Partner, WMS 입고 Lot, ACTIVE 수입검사 기준이 존재한다.
- 흐름. WMS 입고 Event → 검사 Lot 생성 → 측정 → FAIL → NCR·Hold 요청 → WMS Hold 완료 → 공급사 CAPA → 효과성 검토.
- 기대결과. QMS 판정과 WMS 실행 이력이 분리되고 PO·Partner·Lot·NCR·CAPA가 하나의 Traceability로 연결된다.

## E2E-QMS-002. 공정검사와 MES 재작업

- 시작 조건. MES Work Order·Operation과 ACTIVE 공정검사 기준이 존재한다.
- 흐름. 공정검사 측정 이상 → FAIL → NCR → REWORK 처분 → MES 재작업 완료 → 재검사 PASS.
- 기대결과. QMS는 재작업 실행 원본을 변경하지 않고 MES 결과 Event를 소비하며 NCR 종결 전 실행 완료를 검증한다.

## E2E-QMS-003. 출하검사 차단과 Release

- 시작 조건. ERP 출하지시와 WMS 출하 대상 Lot·Serial, ACTIVE 출하검사 기준이 존재한다.
- 흐름. 출하검사 FAIL → Hold 요청 → WMS 출하 차단 → 원인 제거와 재검사 PASS → Release 요청 → WMS Release 완료.
- 기대결과. QMS 판정 전 출하되지 않고 Hold·Release 요청과 WMS 실행 Event가 같은 품질 Case에 연결된다.

## E2E-QMS-004. 고객 Claim과 8D

- 시작 조건. CRM Claim과 출하 Product·Revision·Lot 상관키가 존재한다.
- 흐름. CRM Claim Event → QMS NCR → 원인분석 → 8D·CAPA → 효과성 검토 → CRM에 품질 조사 완료 Event 제공.
- 기대결과. CRM은 고객 접점 원본을 유지하고 QMS는 조사·NCR·CAPA 원본을 소유한다.

## E2E-QMS-005. PLM Revision별 검사기준

- 시작 조건. PLM에서 새 Product Revision이 Release되고 이전 Revision 생산 Lot이 남아 있다.
- 흐름. 새 검사기준 Revision 활성 → 구·신 Product Revision의 검사 Lot 생성.
- 기대결과. 각 Lot은 시작 시점의 정확한 기준 Snapshot을 사용하고 과거 판정을 재현할 수 있다.

## E2E-QMS-006. 측정 정정과 감사 추적

- 시작 조건. IN_PROGRESS 검사 Lot에 Measurement가 존재한다.
- 흐름. 원 Measurement 정정 요청 → 사유와 원기록 참조를 가진 정정 Measurement 생성.
- 기대결과. 원기록은 보존되고 최종 판정 계산과 감사로그가 정정 계보를 표시한다.

## E2E-QMS-007. 직무분리와 회사 경계

- 시작 조건. 작성자·검토자·승인자와 다른 회사 사용자가 존재한다.
- 흐름. 자기 승인, 권한 없는 처분 승인, 타 회사 품질 Case 조회를 시도한다.
- 기대결과. 자기 승인과 권한 부족은 403, 타 회사 직접 접근은 404이며 업무 Side Effect가 없다.

## E2E-QMS-008. 요청 멱등성과 동시 승인

- 시작 조건. 승인 대기 검사기준 또는 처분이 존재한다.
- 흐름. 같은 Idempotency-Key를 재전송하고 다른 Key로 동시 승인을 시도한다.
- 기대결과. 같은 요청은 동일 응답을 재생하고 동시 승인은 한 건만 성공하며 중복 Audit·Outbox가 없다.

## E2E-QMS-009. Outbox 장애복구

- 시작 조건. 품질 판정과 Outbox Event가 같은 트랜잭션으로 기록된다.
- 흐름. Mock Broker가 최초 실패 후 성공을 반환한다.
- 기대결과. 같은 Event ID로 재시도되고 품질 판정은 유지되며 성공 후 발행 완료가 기록된다.

## E2E-QMS-010. 현행 품질 데이터 Shadow 대사

- 시작 조건. 고정된 ERP·MES 품질 Snapshot과 Mapping 규칙이 존재한다.
- 흐름. QMS Shadow 적재를 두 번 실행하고 검사·NCR·CAPA 건수, 식별자, 상태, 연결 대사를 수행한다.
- 기대결과. 두 실행 결과가 같고 현행 원본은 변경되지 않으며 불일치가 Cutover 차단 항목으로 기록된다.
