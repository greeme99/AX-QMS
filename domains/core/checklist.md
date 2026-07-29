# CHECKLIST (core)

- [x] 루트·AX-QMS 지침과 통합계획·ADR 재확인
- [x] 기존 ERP·MES·PLM 품질 자산과 중복 경계 조사
- [x] QMS 도메인 목표·범위·소유권 후보 작성
- [x] G0 단계별 개발계획과 검증 기준 작성
- [x] G0 결정 요청 DEC-QMS-001~006 작성
- [x] 사용자가 DEC-QMS-001~013 권고안 일괄 승인
- [x] Claude·EA가 소유권·배포·MVP·구조 추인. 06 ADR-019.
- [x] 사용자가 상태전이·역할·직무분리 기준선 승인
- [x] Context Map·Aggregate·Data Model 상세설계 후보 작성
- [x] OpenAPI·Event Proposal·E2E 계약 작성과 정적 검증
- [x] DEC-QMS-007~012 상세 승인 항목 작성
- [x] G0 계약 검증 증적 작성
- [x] G0 독립 Evaluator 검수와 계약 단절 보강
- [x] WMS·MES·ERP 실행 완료 회신 Event 최소 계약 제안
- [x] Claude·EA의 G0 최종 승인과 ADR 편입 여부 결정. 06 ADR-019 편입.
- [x] G1 `apps/qms` 공통 골격 사용자 착수 승인
- [x] 사용자가 G1·G2 임시 착수 승인
- [x] G1·G2 사용자 승인 및 Claude 사후 추인 노트 작성
- [x] G1 QMS 전용 Prisma·OIDC·오류·멱등성·감사·Outbox·Inbox·Health 구현
- [x] G2 Backend 검사기준·검사·NCR·CAPA·Traceability 구현
- [x] G1·G2 Prisma 검증·타입체크·테스트·빌드
- [ ] G2 `apps/qms-web` Workbench·Queue·Board 화면 구현
- [x] Claude·EA G0 추인 요청서 작성
- [x] Platform Team Event Catalog 등록 요청서 작성
- [x] 사용자 승인 및 Claude 사후 추인 요청 노트 작성
- [x] G0 User-Authorized Pass 판정 기록
- [x] G1·G2 Backend 구현과 관련 테스트·타입체크·빌드
- [x] G0 Evaluator 비간섭·계약·보안·과잉구현 검수
- [ ] G1 이후 코드 Evaluator 검수

## 2026-07-21 승인 후 Pending 정리

- [x] CRM 소비 Event 오기를 승인 명칭으로 정정.
- [x] G0 승인 문서의 G1 착수 상태를 실제 승인 기록과 일치시킴.
- [x] QMS 계약·Backend 회귀검증과 결과 기록.

## 2026-07-25 C-2 이벤트 소비자 확정

- [x] QMS 발행 9종과 ADR-019 실행 책임 분리 대조.
- [x] MES·WMS·ERP·CRM의 Wave 4 Consumer 후보 식별.
- [x] EIS 후속 소비와 발행 보류 항목 분리.
- [x] `AX-QMS/context-notes.md`에 9종 회신 기록.

## 2026-07-25 R-3-1 소비자 엔드포인트 계약 초안

- [x] QMS 소비자 확정 6종의 Payload와 실행 Owner 경계 대조.
- [x] 제안 수신 경로·CloudEvents Envelope·Inbox 멱등·응답 상태 작성.
- [x] P-B9 Archive 비소비자 원칙과 수신 Owner 승인 필요사항 기록.

## 2026-07-26 R-6 Event Archive QMS 배선

- [x] Outbox `archived_at` Prisma 모델 정합화.
- [x] Broker log 경계와 독립된 Archive 재시도 배치 구현.
- [x] Archive 실패가 업무 상태·attempts를 변경하지 않는 테스트.
- [x] 설정·Readiness·Prisma·타입검사·빌드 검증.
- [x] P-B9 비소비자 원칙 Context Notes 기록.

## 2026-07-29 R-7 QMS OIDC SoD와 R-8 포트 정정

- [x] QMS 3-actor Keycloak 시드와 분리 sub·회사·역할 클레임 검증.
- [x] OIDC `submit → review → activate` 업무 경로와 Outbox·Archive 원문 일치 검증.
- [x] SoD 위반 403 정정과 예기치 않은 500 예외 로그 검증.
- [x] CRM 4060·QMS 4070 기본 포트 정정과 설정 회귀 검증.
- [x] Claude 관측 하네스의 OIDC Bearer 주입 누락을 인수 차단으로 기록.

## 2026-07-29 QMS Web Workbench 별도 작업

- [x] QMS API 4070을 고정 업스트림으로 하는 포트 3004 Web 앱 구성.
- [x] 검사기준 생성과 SoD `submit → review → activate` 화면 연결.
- [x] Inspection Lot·NCR·CAPA 현황 읽기 전용 화면 연결.
- [x] 타입검사·빌드·Learning Loop·로컬 HTTP 검증과 결과 기록.

## 2026-07-29 MES 룩앤필 정렬

- [x] MES 기준 헤더·좌측 메뉴·업무 캔버스·KPI 카드 적용.
- [x] QMS 검사기준 SoD와 품질 현황 업무 흐름 유지 확인.
- [x] 타입검사·빌드·로컬 화면 확인과 결과 기록.
