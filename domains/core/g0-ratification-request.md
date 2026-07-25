# AX-QMS G0 추인 요청서

## 요청 목적

사용자가 승인한 DEC-QMS-001~013을 AX-Platform의 QMS 구현 기준선으로 추인하고 G1 공통 골격 착수 여부를 결정한다.

## 요청 결정

Claude 주 책임자와 EA Board는 다음 항목을 일괄 승인하거나 수정 요청한다.

- 독립 Platform-Native 배포와 `AX-Platform/platform/apps/qms`, PostgreSQL `qms` 논리 스키마.
- 검사기준·검사 Lot·측정·판정·NCR·처분·CAPA·8D의 QMS 원본 소유권.
- PLM·MES·WMS·ERP·CRM 원본을 외부 식별자로만 참조하고 외부 FK·직접 JOIN·Dual Write를 금지하는 경계.
- QMS 처분 결정과 MES·WMS·ERP 실행 책임의 분리.
- InspectionSpecification, InspectionLot, Nonconformance, CAPA 상태전이와 직무분리.
- 측정 append-only 정정 계보, 자기 승인 금지, 특채 승인 증적과 CAPA 효과성 검토 불변식.
- OpenAPI 3.1 Operation 32개, QMS 발행 Event 8종, 소비 Event 11종과 완료 회신 Event 3종.
- E2E-QMS-001~010과 활성 건·핵심 이력만 전환하는 Shadow·Dry Run·Reconciliation 원칙.
- 초기 모듈러 모놀리스와 Pilot 이후 SPC/SQC·공급사 Scorecard·AI Quality 분리.

## 검토 근거

- `g0-domain-design.md`의 Context Map, Aggregate, 상태전이, 역할과 불변식.
- `contracts/openapi.yaml`의 OpenAPI 3.1 계약.
- `contracts/qms-event-proposals.yaml`의 CloudEvents 계약 후보.
- `e2e-scenarios.md`의 E2E-QMS-001~010.
- `g0-contract-validation-evidence.md`와 `g0-evaluator-report.md`의 정적 검증 및 독립 검수 결과.

## 승인 기록

| 승인 주체 | 상태 | 일자 | 근거 또는 수정 요청 |
|---|---|---|---|
| 사용자 | G0 승인·진행 권한 부여 | 2026-07-18 | `g0-user-authorization-note.md` |
| Claude 주 책임자 | **추인 완료** | 2026-07-19 | 06 ADR-019 편입. 계약 정정 2건 조건부 |
| EA Board | **추인 완료** | 2026-07-19 | 06 ADR-019 편입 |
| Platform Team | **접수·등록 완료** | 2026-07-19 | QMS 발행 9종 event-schema v0.5.0 등록 |

## 사후 추인과 G1 착수 조건

- Claude 주 책임자와 EA Board 추인 기록이 존재한다.
- QMS G0 결정이 중앙 ADR에 편입되거나 G1 착수를 허용하는 명시적 승인 근거가 남는다.
- Platform Team이 Event 등록 요청을 접수하고 실브로커 선택 책임과 Adapter 경계를 확인한다.
- 사용자는 Claude 추인을 후속 Governance Gate로 이월해 G0 종료를 허용했다.
- 별도 G1 착수 승인 전에는 `apps/qms`, `apps/qms-web`, 중앙 Event Catalog를 변경하지 않는다.
