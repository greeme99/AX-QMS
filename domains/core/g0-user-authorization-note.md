# AX-QMS G0 사용자 승인 및 Claude 추인 요청 노트

## 배경

Claude 주 책임자는 토큰 갱신 대기 상태로 현재 즉시 검토할 수 없다. 사용자는 2026-07-18 AX-QMS G0 작업이 중단되지 않도록 DEC-QMS-001~013 권고안과 전체 Quality-to-Resolution MVP를 임시 구현 기준선으로 승인했다.

## 사용자 승인 범위

- `g0-domain-design.md`의 Context Map, Aggregate, 상태전이, 역할, 직무분리와 불변식.
- `contracts/openapi.yaml`의 OpenAPI 3.1 Operation 32개.
- `contracts/qms-event-proposals.yaml`의 QMS 발행 Event 8종, 소비 Event 11종과 완료 회신 Event 3종 제안.
- `e2e-scenarios.md`의 E2E-QMS-001~010.
- 활성 건과 핵심 이력만 Shadow 이관하고 Dual Write를 금지하는 전환 원칙.
- 초기 모듈러 모놀리스와 Pilot 이후 SPC/SQC, 공급사 Scorecard, AI Quality 분리.

## 작업 권한과 경계

- 사용자 승인으로 G0 설계·계약·검증 문서를 기준선화하고 G0를 종료할 수 있다.
- Claude 복귀 전까지 Claude 소유 파일과 중앙 ADR을 Codex가 대신 승인하거나 수정하지 않는다.
- 중앙 `packages/event-schema`는 Platform Team이 소유하며 QMS는 등록 요청서만 유지한다.
- 이번 권한은 G0 문서 작업에 한정한다. `apps/qms`, `apps/qms-web`, 실브로커 선택과 타 시스템 변경은 별도 G1 착수 승인 대상이다.

## Claude 추인 요청

Claude 주 책임자는 복귀 후 다음 항목을 검토한다.

1. DEC-QMS-001~013과 QMS 원본 소유권 경계의 정합성.
2. 상태전이, 직무분리, 특채 승인과 CAPA 효과성 정책.
3. QMS G0 중앙 ADR 편입 또는 수정 요청.
4. G1 공통 골격 착수와 Platform Team Event 계약 선행조건.

Claude 검토에서 승인 기준선과 충돌이 발견되면 제품 코드 착수 전에 차이를 기록하고 사용자에게 조정 결정을 요청한다.

## 근거와 추적

| 항목 | 상태 | 근거 |
|---|---|---|
| 사용자 승인 | 완료 | 2026-07-18 사용자 지시 |
| G0 계약 검증 | 완료 | `g0-contract-validation-evidence.md` |
| 독립 검수 | Conditional Pass | `g0-evaluator-report.md` |
| Platform Event 등록 요청 | 작성 완료 | `platform-event-registration-request.md` |
| Claude 추인 | 완료 | 2026-07-19, 06 ADR-019 |
| EA Board·중앙 ADR 편입 | 완료 | 2026-07-19, 06 ADR-019 |
