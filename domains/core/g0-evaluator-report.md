# AX-QMS G0 독립 검수 보고서

## 판정

Conditional Pass.

도메인 경계, API·Event 계약, E2E와 구현 차단은 G0 승인 검토에 제출 가능한 수준이다. 제품 구현은 DEC-QMS-001~013과 업무 역할 승인 전까지 차단한다.

## 검수 범위

- 05 통합개발계획과 06 Approved ADR 정합성.
- QMS·PLM·MES·WMS·ERP·CRM 데이터 소유권과 비간섭.
- Aggregate 상태전이의 API 도달 가능성.
- QMS 실행 요청과 실행 시스템 완료 회신의 상관관계.
- OpenAPI 3.1, JSON Schema, Event 신뢰성, E2E와 승인 Gate.
- 과잉 구현과 초기 분산 구조 여부.

## 발견·조치

| ID | 발견 | 조치 | 결과 |
|---|---|---|---|
| EVAL-QMS-001 | CAPA 생성이 DRAFT인데 원인·효과성 기준을 생성 시 강제하고 수정 API가 없음 | Create는 출처·기한만 강제하고 Draft PATCH 추가. Submit 전 원인·기준·Action 검증으로 이동 | 해소 |
| EVAL-QMS-002 | APPROVED CAPA가 IN_PROGRESS로 전이할 API가 없음 | `startCapa` 추가 | 해소 |
| EVAL-QMS-003 | 측정 정정 ID와 사유가 한쪽만 입력될 수 있음 | JSON Schema `dependentRequired` 양방향 적용 | 해소 |
| EVAL-QMS-004 | Containment·Disposition 실행 대상 Reference가 선택값임 | targetSystem·targetReference 필수화 | 해소 |
| EVAL-QMS-005 | QMS 요청 이후 WMS·MES·ERP 실행 완료 회신 계약이 없음 | 완료 Event 3종을 Platform Team Proposal Required로 추가하고 requestId 상관키·최소 Payload 정의 | 해소. 중앙 등록은 미완료 |
| EVAL-QMS-006 | PLANNED→READY 검사 Lot 전이 API가 없음 | 참조 해석 Projection의 내부 전이로 명시하고 사용자 임의 전이 API는 추가하지 않음 | 해소 |
| EVAL-QMS-007 | 공통 Fields 분리 후 응답 업무 필드의 required가 누락됨 | Specification·Lot·NCR·CAPA·Action 응답에 생성 시점 필수 필드 복원 | 해소 |

## 검증 결과

- Ajv 2020 Component Schema 32개 컴파일 통과.
- OpenAPI 32개 Operation, 쓰기 23개, 내부 Reference 40개 검증 통과.
- 모든 쓰기 Idempotency-Key, 리소스 상태변경 If-Match-Version 적용.
- QMS 발행 Event 8종, 소비 Event 11종, 실행 완료 필수 회신 3종 검증 통과.
- Ajv 계약 예제와 부정 입력 9종 검증 통과.
- E2E-QMS-001~010과 DEC-QMS-001~013 연속성 검증 대상 확정.
- `AX-Platform/platform/apps/qms` 미생성, 중앙 packages·타 시스템 무변경.

## 잔여 승인 Gate

1. DEC-QMS-001~013과 상태전이·역할·직무분리·특채 권한 승인.
2. WMS·MES·ERP 실행 완료 Event 3종의 Platform Team 계약 승인과 중앙 Catalog 등록.
3. 현행 ERP·MES 품질 데이터의 Shadow·Reconciliation 전환 원칙 승인.
4. 사용자·Claude·EA의 G0 최종 승인과 G1 골격 착수 승인.

## 과잉 구현 검수

Lean already. Ship.

초기 Microservice, Workflow Engine, Repository 추상화, SPC·AI, 중앙 Package 직접 변경은 포함하지 않았다.
