# AX-QMS G1·G2 사용자 착수 승인 및 Claude 추인 요청 노트

## 승인 근거

사용자는 2026-07-18 Claude 주 책임자의 토큰 갱신 대기 중에도 AX-QMS 진행을 유지하도록 G0 사용자 승인 기준선을 전제로 G1과 G2 개발 착수를 승인했다.

## 승인 범위

- `AX-Platform/platform/apps/qms` NestJS·Prisma 6·PostgreSQL `qms` 모듈러 모놀리스.
- OIDC, 회사 경계, QMS 역할, RFC 9457, DB 멱등성, 낙관적 버전, AuditLog, Outbox, Inbox와 Health.
- 검사기준·검사 Lot·측정·판정, NCR·Containment·Disposition, CAPA·Action·효과성 검토와 Traceability.
- 승인된 OpenAPI 32개 Operation과 QMS Event Proposal 경계.

## 비간섭과 사후 추인

- Claude 소유 파일, 중앙 ADR, `packages/event-schema`와 다른 도메인 앱은 수정하지 않는다.
- 브로커는 Log Adapter 경계까지만 구현하며 제품 선택이나 발행 성공 처리를 임의로 고정하지 않는다.
- Claude 복귀 후 설계 차이를 검토하고 충돌이 있으면 신규 기능을 중단한 뒤 사용자 조정 결정을 받는다.
- QMS Web과 실인프라 Gate 6은 Backend 계약·정책 검증 후 별도 수직 단계로 진행한다.

## 완료 판정

- G1은 Prisma Generate·Validate, TypeScript strict, 인증·오류·멱등성·인프라 경계 테스트와 빌드 통과로 판정한다.
- G2는 정책 상태전이, 직무분리, 측정 정정, 자동 판정, NCR·CAPA 불변식과 API 계약 테스트 통과로 판정한다.
