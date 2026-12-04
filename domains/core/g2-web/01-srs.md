# AX-QMS 포탈 Web (G2 Web 확장) — 요구사항 명세서 (SRS)

문서 버전 0.1.0-draft · 2026-09-10 · 승인 전 Proposal. G0 기준선(06 ADR-019)과 `g0-domain-design.md`를 상위 기준으로 하며 충돌 시 G0 기준선이 우선한다.

## 1. 목적

AX-QMS의 품질관리 전 기능을 사용자에게 제공하고 ISO 9001 등 외부 Audit의 증빙 대응을 지원하는 포탈형 Web(`apps/qms-web`)을 완성한다. Backend(G1·G2, OpenAPI 32 Operation)는 구현 완료 상태이며, 이번 범위는 Web 화면과 그 검증에 한정한다.

## 2. 배경과 현재 상태

- 완료. 검사기준 Workbench(생성·submit·review·activate, SoD 분리 안내), Inspection Lot·NCR·CAPA 읽기 전용 현황, MES 룩앤필(2단 네이비 헤더·좌측 메뉴·KPI 카드), 포트 3004, QMS API 4070 동일 출처 프록시.
- 미완. 검사실행·NCR·CAPA의 쓰기 업무 화면, 역할별 작업 Queue, 품질 현황 Board, Traceability 조회, Audit 증빙 화면.
- 차단 유지. 실행 완료 Event 3종(MES·WMS·ERP)은 Mock이며 Web은 회신 상태를 조회만 한다. Pilot Gate 6·실 Adapter는 범위 밖이다.

## 3. 이해관계자와 요구사항 출처

| 이해관계자 | 역할 | 핵심 요구 |
|---|---|---|
| 검사원 (`qms:inspector`) | 검사 Lot 실행 | 오늘 처리할 검사 대기열, 측정 등록·정정, 완료 요청 |
| 품질 엔지니어 (`qms:engineer`) | 기준·NCR·CAPA 작성 | 검사기준 작성, NCR 등록·원인분석, CAPA 작성 |
| 검토자 (`qms:reviewer`) | 검토 | 검토 대기열, 기준·NCR·CAPA 검토와 반려 |
| 승인자 (`qms:approver`) | 승인 | 기준 활성, 처분·CAPA 승인, 특채 근거 확인 |
| 효과성 검토자 (`qms:effectiveness-reviewer`) | CAPA 종결 | 효과성 검증 대기열, 검증 결과 기록 |
| 조회자 (`qms:viewer`) / 경영진 | 현황 파악 | 품질 KPI Board, Case 현황 |
| 외부 심사원 대응 담당 | Audit 증빙 | 판정·승인·정정 이력, Traceability, 증빙 출력 |
| Platform Team / Claude 주 책임자 | 거버넌스 | 비간섭 경계, 계약·SoD 준수, 승인 게이트 |

## 4. 기능 요구사항 (요약 — 상세는 02-prd-fs.md)

| ID | 요구사항 | 근거 | 우선순위 |
|---|---|---|---|
| REQ-W-001 | 검사 Lot 목록·상세와 시작·측정 등록·정정·완료 요청 화면 | E2E-QMS-001~003·006 | M |
| REQ-W-002 | 자동 판정 결과 표시와 FAIL 시 NCR 연결 표시. 판정 임의 변경 UI 금지 | 불변식(판정 임의 변경 금지) | M |
| REQ-W-003 | NCR 등록·Containment·원인분석·처분 요청·승인 화면 | E2E-QMS-001·002 | M |
| REQ-W-004 | 처분 실행 상태(요청·완료 회신) 표시. 실행 완료 전 NCR 종결 버튼 비활성 | 불변식(실행 완료 차단) | M |
| REQ-W-005 | CAPA 작성·검토제출·승인·시작·Action 완료·효과성 검토·종결 화면 | E2E-QMS-004 | M |
| REQ-W-006 | 역할별 작업 Queue(내 검토·승인·검사·효과성 검토 대기) | 포탈 요구 | M |
| REQ-W-007 | 품질 현황 Board(기준·검사·NCR·CAPA 상태 KPI와 추이) | 성공 지표 | S |
| REQ-W-008 | Quality Case Traceability 조회(PO·WO·Lot·Serial·Claim 상관 연결) | 성공 지표 | M |
| REQ-W-009 | Audit 증빙 화면. 감사로그·정정 계보·승인 근거 조회와 인쇄용 출력 | 시스템 목적(Audit 대응) | M |
| REQ-W-010 | 검사기준 Workbench 유지·보완(기존 완료분과 목록 필터) | 기존 자산 | S |
| REQ-W-011 | RFC 9457 오류의 사용자 친화 표시(SoD 403, 충돌 409, 검증 422) | API 계약 | M |

우선순위. M=이번 범위 필수, S=이번 범위 포함하되 축소 가능.

## 5. 비기능 요구사항

| ID | 요구사항 |
|---|---|
| NFR-W-001 | Next.js LTS·React 19·TypeScript strict·Tailwind. 모노레포 고정 버전 준수, 신규 의존성 최소화 |
| NFR-W-002 | 포트 3004, QMS API는 동일 출처 프록시(기본 `http://127.0.0.1:4070/api/v1`)로만 호출 |
| NFR-W-003 | 토큰은 브라우저 세션에만 보관. 서버 토큰·정적 Bearer·영속 저장 금지 |
| NFR-W-004 | 모든 쓰기에 Idempotency-Key, 상태변경에 If-Match-Version 전달. 화면은 SoD 우회 경로를 제공하지 않는다 |
| NFR-W-005 | 회사 경계는 서버 판정(타 회사 404)을 그대로 표시하고 존재 여부를 노출하지 않는다 |
| NFR-W-006 | MES 룩앤필 유지. 플랫폼 공용 패키지 수정 금지 |
| NFR-W-007 | 접근성. 키보드 조작, 상태 색상 외 텍스트 병기, 필수 입력 오류의 필드 단위 안내 |
| NFR-W-008 | 목록 기본 페이지네이션, 주요 목록 초기 로드 2초 이내(개발 환경 기준) |

## 6. 범위 제외 (비간섭 경계)

- 외부 원본 생성·변경 화면(PLM·MES·WMS·ERP·CRM 데이터 편집) 일절 금지.
- 처분 "실행" 조작 금지. Web은 QMS 결정·요청·회신 상태만 다룬다.
- 중앙 `packages/*`·Event Catalog·타 도메인 앱 변경 금지.
- SPC 관리도·공급사 Scorecard·AI 기능(후속 고도화), 실 Broker·Pilot Gate 6, 모바일 전용 UI.

## 7. 결정 요청 (Grilling 결과 — 사용자 승인 필요)

| ID | 결정 | 권고안 |
|---|---|---|
| DEC-QMS-WEB-001 | 측정 등록 채널 | MES·WMS UI 연동 전까지 QMS Web을 유일한 측정 입력 화면으로 운용 |
| DEC-QMS-WEB-002 | Queue 산출 방식 | 별도 BFF 없이 기존 목록 API의 상태·역할 필터 조합으로 1차 구현. 성능 문제 시 BFF 후속 |
| DEC-QMS-WEB-003 | Board 데이터 | 기존 조회 API 집계로 파생 표출. 신규 통계 API·EIS 선행 의존 없음 |
| DEC-QMS-WEB-004 | Audit 증빙 출력 | 1차는 브라우저 인쇄(print CSS) 기반. PDF 서버 생성은 후속 |
| DEC-QMS-WEB-005 | 실행 회신 표시 | Mock 회신 상태를 "개발 데이터" 배지와 함께 표시하고 실 Adapter 전환 시 배지 제거 |

## 8. 인수 기준

- REQ-W-001~011이 02~07 산출물에 추적되고, E2E-QMS-001~009의 Web 경로가 화면으로 재현된다.
- SoD 위반은 403 안내, 동일 Idempotency-Key 재전송은 동일 결과, 판정 임의 변경 UI 부재가 테스트로 확인된다.
- TypeScript strict·Next build·회귀 테스트 통과와 비간섭 검수(외부 원본 쓰기 0건)로 판정한다.
