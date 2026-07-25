# AX-QMS G0 Gate 결정

## 판정

User-Authorized Pass.

사용자 승인 범위에서 G0 업무·도메인·계약 설계와 정적 검증을 완료했다. Claude 주 책임자와 EA Board 추인은 후속 Governance Debt로 이월하며 G1 제품 코드 착수 권한과 혼동하지 않는다.

## 완료 증적

- DEC-QMS-001~013 사용자 승인.
- Context Map, Aggregate 4종, 상태전이, 역할, 직무분리와 정책 결정표.
- OpenAPI 3.1 Operation 32개와 RFC 9457, Idempotency-Key, If-Match-Version 계약.
- QMS 발행 Event 8종, 소비 Event 11종, 실행 완료 회신 Event 3종 제안.
- E2E-QMS-001~010과 계약 정적 검증 증적.
- 외부 FK, 직접 JOIN, Dual Write, 중앙 Package 직접 변경이 없는 비간섭 검수.

## 이월 항목

- Claude 주 책임자와 EA Board의 사후 추인 및 중앙 QMS ADR 편입.
- Platform Team의 Event Catalog 등록과 실브로커 ADR.
- 특채 권한 한도, 규제 전자서명, 보존기간과 Containment SLA의 업무 파라미터 확정.
- G1 `apps/qms`와 `apps/qms-web` 착수 승인.

## 다음 Gate

G1 착수 전 `g0-user-authorization-note.md`, `g0-ratification-request.md`, 중앙 ADR 상태와 Platform Team 회신을 대조한다. 충돌이 없고 사용자가 G1 착수를 승인하면 공통 골격부터 구현한다.
