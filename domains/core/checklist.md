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

## 2026-09-10 G2 Web 확장 기획 (domains/core/g2-web)

- [x] 01 SRS. 이해관계자·REQ-W-001~011·NFR·범위 제외 정의.
- [x] 02 PRD/FS. F1~F8 기능 상세·예외·역할 매트릭스 정의.
- [x] 03 IA. 포탈 메뉴 체계·화면 경로·URL 규약 정의.
- [x] 04 와이어프레임. 핵심 7화면 레이아웃과 인터랙션 규칙.
- [x] 05 UI 디자인 가이드. MES 룩앤필 기반 색상·타이포·컴포넌트 규칙.
- [x] 06 개발 계획. W1~W7 수직 슬라이스·리스크·DoD.
- [x] 07 테스트 계획. 수준별 케이스·결함 관리·판정 기준.
- [x] 문서 상호 참조 정적 검증.
- [x] 사용자 DEC-QMS-WEB-001~006 승인. 2026-09-11, `g2-web/g2-web-approval.md`.
- [x] 승인 후 W1~W7 구현 착수.

## 2026-09-11 신규 구축 계획 (포탈 연동 + 단독실행, DEC-QMS-WEB-007~013)

- [x] Phase 0. `seed-qms-actors.sh` 5-actor 확장(DEC-QMS-WEB-006)과 승인 기록.
- [x] Phase 1 구현. W1~W7 화면 18개 경로, typecheck·build 통과, Mock API 경유 화면 동작 확인.
- [ ] Phase 1 실 백엔드 검증. Postgres·Keycloak 기동 환경에서 5-actor 시드 후 07-test-plan·E2E-QMS-001~006 Web 경로 재현. (2026-12-02 실 Keycloak 부분 유보, context-notes 참조)
- [x] Phase 2 구현. `ax-qms-web` PKCE 클라이언트 시드·3-티어 SSO 인수·개별 재인증·Refresh·로그아웃·API azp 검증, Mock IdP로 6개 시나리오 통과.
- [ ] Phase 2 실 Keycloak 검증. 시드 3종 실행 후 `AX_SSO_CLIENT=ax-qms-web check-sso-login.sh`, 포탈(:3010) 로그인 → QMS 무입력 진입, QMS API `OIDC_ALLOWED_AZP` 적용 확인. (2026-12-02 회사 네트워크 정책으로 유보, context-notes 참조)
- [x] Phase 3. 바코드/QR + 제품 이력. TraceLink(외부 식별자 연결, append-only)·재귀 CTE 추적 API 3종·라벨 인쇄·스캔·Genealogy 화면, 실 PostgreSQL API E2E 12/12.
- [ ] Phase 3 후속. 기존 상태전이 감사로그 공백 보완(별도 결정), 실 Keycloak·실 태블릿 카메라·라벨 프린터 실물 확인.
- [x] Phase 4. 문서관리. ControlledDocument·DocumentVersion·DocumentSignature, 11 Operation, 3자 서명·SHA-256 결속·변조 감지·발효본 한정 노출, Web 목록·상세·Queue 연동, 실 PostgreSQL 문서 E2E 11/11, 보안 검토 반영.
- [ ] Phase 5. 교정 관리 모듈(Equipment·CalibrationRecord·만기 감지).
- [ ] Phase 6. 알림 디스패처(Slack·Telegram, Outbox 구독).
- [ ] Phase 7. BI/SPC. 읽기전용 뷰 + `qms_readonly` 롤 + Metabase 구성.
- [ ] Phase 8. 단독실행/데모 패키징(Mode B, docker-compose standalone 프로파일).
- [ ] Phase 9. 모의감사 드릴(5분 역추적 3연속) + 독립 Evaluator 검수 의뢰.

## 2026-11-05 개발계획 v2 (Opcenter 보완 + AI Agent + 운영 전환, DEC-QMS-WEB-014~024)

- [x] `g2-web/08-roadmap-v2.md` 작성과 DEC-QMS-WEB-014~024 기록.
- [x] P1 부적합 입력 고도화(불량 코드·첨부·Pareto·일괄 NCR). 보안 검토 반영 포함.
- [x] P2 실시간 SPC(관리도·Nelson 규칙·Cpk·TREND NCR·품질 게이트).
- [x] P3 샘플링(ISO 2859-1)·검사 주기. 까다로운·수월한 표 값 KS 원문 대조는 O4.
- [x] P4 계측기·교정·MSA.
- [x] P5 현장 작업자 화면. kiosk-e2e 2/2·태블릿 키보드 흐름·Web 빌드·리뷰. 보안 후속(유휴 타이머 범위·id_token_hint)은 O1.
- [x] P4b 설비·지그·치공구(DEC-QMS-WEB-029). p4b-e2e 7/7·회귀 E2E 7종·리뷰 반영. 4-eyes 복구 정책 3건은 결정 대기(context-notes).
- [x] P6 고객 불만·8D 단계·SCAR·협력사 평가(DEC-QMS-WEB-030, 계약 0.10.0-p6). API 11 Operation·Web 5화면, 단위 78/78·P6 E2E 10/10·회귀 통과, reviewer·security-reviewer 반영(2026-12-02). 화면 브라우저 확인 완료(2026-12-03).
- [x] DEC-QMS-WEB-031 열람 범위·사용자명 표시, DEC-QMS-WEB-032 PLM 제품 마스터 연계(계약 0.11.0-ref, reference E2E 5/5, 2026-12-03). 실 PLM 서비스 계정은 PLM 요청 R1 대기.
- [x] P7 내부감사 프로그램·통합 조치(DEC-QMS-WEB-033). API 16 Operation·Web 4화면+조치 패널(NCR·불만·SCAR·지적)+Queue 3종, 단위 81/81·P7 E2E 7/7·회귀 통과(2026-12-03). 계약 0.12.1-p7 반영, reviewer·security-reviewer 반영(검사원 본인 조치만·점검표-지적 정합·증빙 http(s)), 직무분리 확대(감사 판정·지적자 종결 불가·담당/완료자 취소 불가·담당자 검색 2자), 브라우저 확인 완료(2026-12-03).
- [x] B-01 PLM 어댑터를 PLM 실제 계약으로 전환(DEC-QP-001, 계약 0.11.1-plm). 단위 83/83, reference E2E 5/5, 전 E2E 회귀 통과(2026-12-03).
- [x] B-03 실 AX-PLM API 관통 7/7(`collab/qms-plm/tests/b03-e2e.mjs`). F-01 PLM 검색 project 범위 불일치 → REQ-QP-001 R9, QMS 검색 후보 project part 제외. 실 Keycloak은 B-02(B-PC).
- [x] P8 PFMEA·관리계획·FAI 경량판(DEC-QMS-WEB-034). API 21 Operation(AIAG-VDA AP 서버 산정, 관리계획 특성⊆ACTIVE 검사기준 승인 검사, FAI 서버 판정)·Web 3화면, 단위 90/90·P8 E2E 12/12·p7·api 회귀 통과, 계약 0.13.0-p8, 브라우저 확인(2026-12-04). Web은 H-10 번들.
- [x] P9 QMS AI-assistant(구 Copilot, DEC-QMS-WEB-035) 1차. API 4 Operation(상태·질의·본인 대화 목록·상세), 공급자 Codex CLI(read-only·ephemeral·빈 임시 폴더, env 제한)·mock, 역할별 열람 범위 기록 최대 20건 발췌, 전달 ref만 인용 인정, 질문·답변·인용 추가 전용 저장, 단위 99/99·P9 E2E 8/8·p8·p7·api 회귀, 계약 0.14.0-p9, 브라우저(비활성 화면) 확인(2026-12-04). Codex 실호출 미검증. Web은 H-10 번들.
- [x] P10 알림(DEC-QMS-WEB-036) 1차. Outbox 5종 + 일일 기한 초과 요약을 Slack·Telegram(env 고정)으로, 백오프 재시도·중복 0·승인자 재발송, 최소 정보+링크. 단위 105/105·P10 E2E 10/10(Mock 4051)·회귀, 계약 0.15.0-p10, 브라우저 확인(2026-12-04). 실채널은 B-PC(H-05). Web은 H-10 번들.
- [x] P11 BI(DEC-QMS-WEB-037) 1차. `qms_bi` 뷰 6종(사람 ID·자유 서술 제외), `session_user`→회사 매핑표 행 격리, 회사별 로그인 롤 `qms_ro_<회사>`(apply-bi.mjs, 비밀번호 env). P11 E2E 9/9(원본·매핑표 거부, 우회 6종 불가, 매핑 없는 롤 0행), 대시보드 정의 `g2-web/bi-dashboards.md`(2026-12-07). Metabase 로드는 B-PC(H-06). API push `58a8b30`.
- [x] P12 제품 신뢰성 보증(DEC-QMS-WEB-038) 1차. 제품별 ORT·환경·수명 시험 계획(승인·직무분리·이전 활성 대체), 결과 서버 판정·불합격 시 NCR(RELIABILITY·MAJOR) 같은 트랜잭션 자동 발행, 주기 예정·초과 목록과 P10 일일 요약 "신뢰성 시험 초과 N건", 고장 Pareto. API 11 Operation, 단위 111/111·P12 E2E 11/11·p10 10/10(같은 날 재실행 가능)·회귀, 계약 0.16.0-p12 `366fdeb`, reviewer(important 0, nit 2건 반영), 브라우저 확인(2026-12-07). API push `df0ecbf`·`696bd61`, Web은 H-10 번들. 결과 시료 수 < 계획 시료 수는 허용(사용자 결정 2026-12-07).
- [x] P13 교육·자격(DEC-QMS-WEB-039) 1차. 역할·문서별 과정, 추가 전용 이수 기록(본인 403·미래·최근 기록 이전 422), 연결 문서 새 개정 EFFECTIVE 시 같은 트랜잭션 재교육, blockInspection 과정 미유효 검사원 측정 403, 내 현황·자격 매트릭스, P10 일일 요약 "교육 만료·재교육 N건". API 8 Operation, 단위 117/117·P13 E2E 8/8·회귀(api·document·p7·p8·p10·p12·spc·sampling·metrology), 계약 0.17.0-p13 `0c184ba`, reviewer nit 4건 반영, 브라우저 확인(과정 등록·이수 기록·매트릭스·활성 전환·검사원 내 현황·내 작업, 2026-12-07). API push `3c15735`–`4485916`, Web은 H-10 번들. 한계(사용자 수용 2026-12-07): 재활성화 시 비활성 동안 발효된 개정 재교육 미소급, 재교육 생성 오류는 문서 발효를 롤백(같은 트랜잭션).
- [x] O1 하드닝(DEC-QMS-WEB-040). CAPA 조치 완료는 경로 CAPA 소속만(404, 보안), FAI 작성자 본인 반려 403, 알림 채널 첫 기동 전 이벤트 SKIPPED, DATABASE_URL 풀 기본값(10·30초)·운영 권장 문서화, PFMEA·관리계획·신뢰성 계획 DRAFT 편집 화면. 단위 121/121·E2E api 13·p8 12·p10 10·p13 8·p7 7, 계약 0.17.1-o1 `8c0b176`, 브라우저 확인(편집 저장·버전 증가·409 표시·작성 폼 회귀, 2026-12-08). API push `d978157`–`7590278`, Web은 H-10 번들(`5e77b3c`–`a98dd85`).
- [x] O2 패키징(DEC-QMS-WEB-041). Prisma baseline 마이그레이션 0_init(새 DB 적용·drift 0, 그 DB에서 E2E p7·p10·p12·p13 통과), api·web 멀티스테이지 Dockerfile, 운영 compose(마이그레이션 1회성 profile, api 헬스 후 web), qms.env 견본·runbook `infra/qms/README.md`, health version=이미지 SHA. API `29f32b9`, Web 로컬 커밋(H-10). docker 실빌드·기동은 O4에서 docker 있는 환경으로. B-PC `bpc/qms-p10-continue`의 standalone compose(PG·Keycloak·Metabase 포함)는 Phase 8 Mode B 참고본으로 둔다(DEC-QMS-WEB-042).
- [x] O3 관측·백업(DEC-QMS-WEB-042·043). B-PC X-Request-Id 구조화 JSON 접근 로그 이식(실서버 확인: 안전한 ID 전파·위험 ID는 UUID·쿼리 미기록), `infra/qms/qms-backup.sh` compose 1회성 job(qms 스키마 dump+통제문서 tar, SHA256SUMS, 검증 모드, 복구는 `--yes`+DB 이름 일치·복구 전 스냅샷, Prisma 쿼리 제거), 관측·경보 기준 runbook. API `cb0e1be`·`80dbb64`·`3d83af9`, 단위 125/125, E2E api 13·p13 8·p8 12. 실 pg_dump 백업·복구 리허설은 O4(docker 환경).
- [x] 변경관리 4M·ECN(DEC-QMS-WEB-044). 요청 시 제품의 ACTIVE 검사기준·PFMEA·관리계획·신뢰성 계획·작업표준 EFFECTIVE 문서·연결 교육 과정 자동 영향 목록, 항목별 판정 후 승인 요청, 승인 직무분리, 고객 승인 증빙 전 시행 불가, 개정 필요 항목 새 개정(같은 번호·다른 개정·활성) 연결, 종결은 시행 이후 FAI 승인 또는 검사 Lot 합격 + 강화 검사 N Lot, PLM ECR/ECO 조회 연결(스냅샷), 협력사 4M 대리 등록. API 12 Operation·마이그레이션 `1_change_requests`(개발 DB·새 DB drift 0), 단위 129/129·change E2E 8/8·p12 11·p13 8·p8 12 회귀, 계약 0.18.0-chg, API `6698077`, Web 2화면 로컬 커밋(H-10), 브라우저 확인(목록·상세·판정 저장·승인 요청).
- [x] 품질비용 COPQ(DEC-QMS-WEB-045). PAF 4분류·고정 비용 요소 24종, 제품·공수 표준 단가(추가 전용·발효일) 서버 계산, NCR·고객 불만 수량×단가 추정 제안, 추가 전용 기록·역분개(1회, 마감 월은 현재 월에), 월 매출·마감(승인자, 그 달 입력자 제외, 해제 없음), 월별 추이·COPQ/매출 %·실패 비용 Pareto(제품·불량·협력사), 협력사 구상 청구·회수·면제(청구자 제외)와 평가표 귀책 COPQ·구상 열, qms_bi `v_copq`. 마이그레이션 `2_copq`, 계약 0.19.0-copq(14 Operation), 단위 133/133, E2E copq 9·p11 9·p6 10·change 8.
- [x] APQP 5단계 게이트·PPAP 18요소·AS9102 인쇄(DEC-QMS-WEB-046).
- [x] AI 지원 확대(DEC-QMS-WEB-047). 초안 5종(NCR 코드 추천 — 카탈로그 밖 코드 제거, CAPA·8D, 불만 회신, 감사 지적, PFMEA 위험 — S/O/D 제외)·해석 3종(SPC·COPQ·브리핑, facts 밖 숫자 표시), 질의 범위 +7유형(열람 역할 전용), 마스킹, 복사 후 사용 표시(감사 USE_DRAFT). API 3 Operation(계약 0.21.0-ai, 191), 단위 146/146, E2E assistant-ai 10·p9 8 통과, Web AI-assistant 질의·초안·해석 탭(브라우저 확인).
- [x] ●●○ 협력사(DEC-QMS-WEB-048·049, 8단계). 1~8단계 완료: 마스터·ASL 상태(후보·승인·조건부·보류·해지, 요청→다른 승인자 결정·이력), 보류·해지 협력사 수입검사 Lot 확인 게이트, 미등록 코드 점검, 인증서(ISO·IATF 등) 만료 상태 서버 계산(90일 임박)·갱신(만료일 연장만)·만료 인증서 보유 시 ASL 승인 요청 422. API 11 Operation(계약 0.23.0-supplier-cert, 202 ops)·마이그레이션 `5_supplier`·`6_supplier_certificates`·단위 149/149·E2E 12단계(supplier-e2e)·회귀(api·p9·apqp)·Web `/suppliers` 목록·상세(인증서 패널·만료 점검). 3단계 포털 기반: 별도 realm(ax-partners, 서명 키 분리) 토큰만 `@PortalOnly` 라우트 허용·내부 라우트는 포털 토큰 401, supplier_code 클레임에서만 협력사 결정(미등록·타사 404, 해지 403), 포털 Operation 2(계약 0.24.0-portal, 204 ops)·단위 151/151·포털 E2E 5단계·보안 검토 4건 반영(azp 빈 값 기본값, 발급기관 동일 금지, 운영 audience 필수, 응답 허용 목록). 알림 발송은 6단계. 4단계 SCAR 응답·증빙: 협력사가 포털에서 자기 SCAR에 직접 응답(channel=PORTAL, ISSUED만, 버전 충돌 409)·증빙 업로드(pdf·png·jpg·jpeg·xlsx, 10MB, SCAR당 20개, 확장자+시그니처 검사, SHA-256 내용 주소 저장·같은 내용 재업로드 멱등, 응답 대기 중에만), 협력사는 목록만·내려받기는 사내 4개 역할(viewer 제외)+해시 재검증+DOWNLOAD 감사, 타사 SCAR 404·응답 허용 목록(발행·검토자 ID 숨김, 반려 사유는 표시). 포털 Operation 5·사내 Operation 2(계약 0.25.0-portal-scar, 211 ops)·마이그레이션 `7_scar_attachments`·단위 154/154·portal-scar E2E 8단계·회귀(supplier·portal·api·p6·p9·apqp) 통과·보안 검토 반영(포털 multipart 멱등 재생 제외, SCAR 행 잠금으로 ISSUED 재확인·20개 상한 직렬화)·Web SCAR 상세 증빙 목록·다운로드·PORTAL 표시(로컬 31커밋). 잔여 위험: xlsx는 시그니처 4바이트만 확인(백신 스캔·보호 보기는 O4/O5), 포털 요청 속도 제한은 게이트웨이. 5단계 평가표·공지: 포털 `scorecard`(본인 최근 90일 PPM·SCAR 기한 내 응답률·종결률·등급·수량 + 6개월 추이, 서버가 본인 코드로만 계산하고 COPQ·구상 금액은 조회하지 않음, 납기 준수율은 ERP/MES 연계 전까지 미제공)·`notices`(전체+본인 대상, 철회·만료 제외, 작성자 숨김), 사내 공지 등록·철회(engineer, 상태는 시각으로 계산, 수정 없이 철회 후 재게시, 감사). Operation 5(계약 0.26.0-portal-notice, 216 ops)·마이그레이션 `8_supplier_notices`·단위 155/155·portal-notice E2E 5단계·회귀(p6·supplier·portal·portal-scar) 통과·Web `/suppliers` 공지 패널(로컬 32커밋). 6단계 알림(DEC-049-6): 포털 수신함(SCAR 발행·반려·종결, 공지, 인증서 만료 임박·만료)+메일(협력사별 묶음 1통·포털 링크만, 담당 이메일 없음·해지·7일 경과는 건너뜀, 재시도 백오프), 인증서 스캔 dedupe. Operation 4(계약 0.27.0-portal-message, 220 ops)·마이그레이션 `9_supplier_messages`·단위 159/159·portal-message E2E 8/8·회귀 통과·API `1b13f84`·Web 사내 알림 발송 현황 패널(로컬 33커밋). 7단계 SQA(DEC-049-7): 감사 계획(협력사 마스터 필수·해지 불가)→점검표 10문항 판정→지적(MAJOR·MINOR·관찰)→보고→MAJOR·MINOR 지적을 협력사 SCAR로 전환(같은 트랜잭션, 협력사 수신함 알림, 동시 전환 1건만)→모든 SCAR 종결 후 승인자 종결. 직무분리: 책임자·시작·완료·판정·지적·SCAR 발행자는 종결 불가(재판정으로 지워지지 않음). Operation 9(계약 0.28.0-sqa, 229 ops)·마이그레이션 `10_supplier_audits`·`11_supplier_audit_actors`·단위 162/162·sqa E2E 7/7·회귀(p6·p7·portal-scar) 통과·security-reviewer 4건 반영·API `c4278d0`·Web `/supplier-audits` 2화면(로컬 34커밋). 8단계 PPAP 제출(DEC-049-8): 협력사가 포털에서 제출서 작성(레벨 1~5, 18요소 요구 수준 생성 시 고정)→요소별 증빙 파일(요소당 5·제출서당 60, 확장자+시그니처, SHA-256 내용 주소)·해당 없음(사유 5자↑)→제출(제출 요소 누락 422)→사내 승인자가 승인·조건부 승인·반려(반려는 DRAFT로 되돌려 같은 건 재제출, 조건부·반려는 사유 필수, 결과를 PPAP_DECIDED 알림으로 수신함에 적재). 파일 내려받기는 사내 4개 역할+해시 재검증+감사, 타사 제출 404·응답 허용 목록. Operation 11(계약 0.29.0-ppap, 240 ops)·마이그레이션 `12_supplier_ppap`·단위 166/166·portal-ppap E2E 6/6·reviewer·security 3건 반영(행 잠금 후 상한 재확인·업로드 전 상한 사전 확인·제출 시 상태 전이 후 파일 수 확인)·API `f74094c`·Web `/supplier-ppap` 2화면(로컬 35커밋)·브라우저 승인 흐름 확인. 잔여: 목록 200건 고정(페이징 없음), 포털 화면(협력사 로그인·제출 UI)은 미구현(API만), SMTP STARTTLS/TLS/AUTH 실서버 미검증.
- [x] ●●○ 고객 불만(DEC-QMS-WEB-050, 6단계). 1단계 완료(고객 마스터·SLA): 고객 코드·이름·담당 이메일·포털 사용·활성, 심각도별 SLA(응답≤봉쇄≤보고, 1~365일 정수, 기본값 제공), 포털은 이메일 필요·비활성 불가, 낙관적 잠금(동시 수정 1건만)·변경 전후 감사. Operation 4(계약 0.30.0-customer, 244 ops)·마이그레이션 `13_customers`·단위 169/169·customer E2E 4/4·API `76dca8c`·Web `/customers` 1화면(로컬 36커밋, 브라우저 등록 확인). 2단계 완료(고객 포털 접수·첨부): 별도 realm 토큰의 customer_code 클레임으로 고객 결정(미등록 404·포털 미사용/비활성 403·협력사/내부 토큰 거부), 고객이 불만 접수(번호 PC-yymmdd-8자리·시각·고객 코드는 서버가 정함, 본문 주입 400, 심각도는 고객 제안값, 열린 포털 불만 100건 상한을 고객 행 잠금으로 직렬화)·증빙 업로드(pdf·png·jpg·jpeg·xlsx, 10MB, 불만당 10개, 확장자+시그니처, SHA-256 내용 주소·멱등, 종결 불만 409), 포털은 포털 접수 불만(channel=PORTAL)만 조회(타 고객·사내 등록 불만 404). 사내는 증빙 목록·내려받기(4개 역할, 해시 재검증·감사). Operation 8(계약 0.31.0-customer-portal, 252 ops)·마이그레이션 `14_customer_portal`(complaints.channel, complaint_attachments)·단위 169/169·customer-portal E2E 8/8·회귀(p6·portal-scar) 통과·security-reviewer 3건 반영(포털 채널 한정·열린 상한 직렬화·실패 업로드 파일 정리)·API `99e4043`. 3단계 완료(상태·8D 공개 조회): 사내 engineer가 고객용 8D 요약(문제·봉쇄·근본원인·대책 4필드만, 내부 비용·귀책 필드 없음)을 저장하고 다른 approver가 '고객 공개'(작성자 본인 403, 요약 없음 422, 재공개·공개 후 수정 409, 동시 공개 1건만). 공개 후 포털에서 요약 조회, 사내 등록 불만은 공개 후에만 포털에 보임(설명은 요약의 problem). 포털 불만 보기에 진행 단계 수(내용 비노출)·SLA 기한(접수+심각도별 일수) 추가. Operation 2(계약 0.32.0-customer-disclosure, 254 ops)·마이그레이션 `15_customer_disclosure`·단위 170/170·customer-portal E2E 11/11·회귀(p6·customer) 통과·API `1d48086`. 잔여: 고객 포털 UI 미구현(API만), 목록 200건 고정, 3단계는 별도 보안 검토 생략(직무분리·IDOR는 E2E로 확인). 4단계 완료(추가 정보 요청·회신): 사내 engineer가 고객에게 보이는 불만(포털 접수·고객 공개)에 질의 작성(비공개 422, 종결 409, 총 20건·미답변 5건 상한 422, 불만 행 잠금으로 직렬화), 고객이 포털에서 OPEN 질의에 한 번만 회신(재회신 409, 동시 회신 1건만, 타 고객 404, 포털 보기에 사내 작성자·회신자 비노출). 사내 열람은 viewer 이상. Operation 4(계약 0.33.0-customer-inquiry, 258 ops)·마이그레이션 `16_complaint_inquiries`·단위 170/170·customer-inquiry E2E 4/4·customer-portal E2E 11/11 회귀 통과·API `4503d82`. 잔여: 종결 불만 409 경로는 E2E 미포함, 질의 취소·수정 없음, 사내 질의 UI 미구현. 5단계 완료(종결 확인·재오픈): 사내가 D8로 종결한 불만을 고객이 포털에서 한 번 확인(승인/거부+만족도 1~5). 거부 또는 만족도 2 이하는 재오픈(IN_PROGRESS, D4~D8 완료 기록 삭제, 재오픈 횟수·확인 이력 기록, 사유 필수 422)하고 사내 알림 이벤트 `com.ax.qms.complaint.reopened.v1`을 알림 기본 이벤트에 추가. 종결 전·재확인 409(동시 확인 1건만), 타 고객·비공개 사내 불만 404. Operation 1(계약 0.34.0-customer-closure, 259 ops)·마이그레이션 `17_complaint_closure_confirmation`·단위 171 중 169 통과(2 skip)·customer-closure E2E 6/6·회귀(portal 11·inquiry 4·customer 4·p6 10) 통과·API `c3de7db`. 잔여: 묶인 자식 불만·공개 요약은 재오픈 때 그대로 둠(재공개 후속), 재오픈 알림은 사내 채널(Slack 등) 이벤트만(고객 메일 없음), 사내 UI 미구현. 6단계 완료(SLA 알림): 서버가 최근 90일 미종결 불만의 기한(응답=D0·봉쇄=D3·보고=종결 기준, 접수+심각도별 일수)을 계산해 24시간 이내 임박(DUE_SOON)·초과(OVERDUE)를 사내 수신함에 적재(불만·마일스톤·상태당 1건, 동시 스캔도 중복 없음, 완료된 마일스톤·종결 불만은 알리지 않음), 고객 메일은 고객별 묶음 1통에 건수와 포털 링크만(사내 등록 비공개 불만·메일 주소 없음·포털 미사용은 SKIPPED, 7일 경과 PENDING은 SKIPPED, 재시도 백오프). 주기 스캔 env `COMPLAINT_SLA_SCAN_MS`(기본 10분). Operation 3(계약 0.35.0-customer-sla, 262 ops)·마이그레이션 `18_complaint_sla_alerts`·단위 170/170·customer-sla E2E 6/6·회귀(portal 11·inquiry 4·closure 6·p6 10) 통과. 잔여: 사내 알림 UI 미구현(API만), 고객 포털 UI 미구현, 수신함 200건 고정, 실 SMTP 미검증(O4/O5).
- [x] ●●○ 교육(DEC-QMS-WEB-051, 4단계, P13 확장). 1~4단계 완료. 1단계(교육 계획·일정): 과정별 회차(일시·장소·강사·정원 1~500, 시작은 과거 30일~미래 400일) 등록, 대상자 배정(이미 배정된 사람은 건너뛰어 멱등, 정원 초과·취소된 회차·비활성 과정 409, 모르는 사용자 422, 회차 행 잠금으로 동시 신청도 정원 이내), 출석 처리(시작된 PLANNED 회차의 배정자만, 출석=이수 기록 PASS를 같은 트랜잭션에서 생성·결석=ABSENT, 본인 항목 403, 이미 처리됨 409로 동시 처리도 1건만, 일부 실패 시 전부 롤백), 취소(출석 기록이 있으면 409), 내 회차 조회. Operation 7(계약 0.36.0-training-session, 269 ops)·마이그레이션 `19_training_sessions`·단위 175/175·training-session E2E 6/6·회차 동시성(배정·출석)·회귀(p13 8·customer-sla 6) 통과. 잔여: 회차 수정은 취소 후 재등록, 사내 Web 화면 없음(API만), 시험이 붙은 과정의 출석 판정은 2단계. **2단계 완료(평가·시험)**: 과정당 시험 1개(PUT 전체 교체, 객관식 단일 정답·문항 2~50·보기 2~6·합격선 1~100%·재응시 상한 1~10), 정답은 응시 화면·채점 응답에 미포함(정답 포함 조회는 engineer/reviewer/approver), 서버 채점·같은 트랜잭션에서 이수 기록(PASS/FAIL), 시험이 있는 과정은 출석만 기록(이수 판정은 시험), 응시 자격=출석 처리 후·그 뒤 합격 전(응시 수는 마지막 출석 이후만 계산), 시험 행 잠금으로 동시 제출도 상한 이내, 형식 오류 400은 횟수 미차감. Operation 4(계약 0.37.0-training-exam, 273 ops)·마이그레이션 `20_training_exams`·단위 179/179·training-exam E2E 6/6·회귀(training-session 6·p13 8·customer-sla 6) 통과. 브랜치 `qms/training-exams`(`qms/training-sessions` 위). **3단계 완료(역량 매트릭스)**: 기존 `GET training/matrix`를 확장(신규 Operation 없음) — 대상자에 회차 배정자(ENROLLED·ATTENDED, 이수 기록 없어도 MISSING; 결석 배정 제외) 포함, 사람별 `nextSession`(가장 이른 PLANNED 회차)·`awaitingExam`(시험 과정에서 출석 후 미합격), 과정별 `summary`(상태별 인원, 필터와 무관), `state` 필터(잘못된 값 400). 본인 현황은 기존 `training/me`·`training/my-sessions`. 계약 0.38.0-training-matrix(273 ops)·단위 181/181·training-matrix E2E 4/4·회귀(exam 6·session 6·p13 8) 통과. 브랜치 `qms/training-matrix`(`qms/training-exams` 위, 브랜치 tsc 확인). **4단계 완료(만료·미이수 알림)**: `TrainingAlertService` — 유효 이수 만료 30일 이내 EXPIRING·만료 EXPIRED·재교육 과제 30일 초과 RETRAINING_OVERDUE를 서버가 계산해 이수자 본인 수신함에 남김(열린 재교육 과제가 있으면 만료 알림 대신 재교육 알림), dedupeKey(과정·이수자·종류·만료일/과제)로 중복 방지(임박→만료·새 이수로 만료일 변경은 새 알림), 주기 스캔 `TRAINING_ALERT_SCAN_MS`(기본 1시간, main.ts tick)·수동 `POST training-alerts/scan`(engineer), `GET training-alerts`(내 알림, all=true는 engineer·reviewer·approver만)·`POST .../:id/read`(본인만 404). 메일·Slack 제외. Operation 3(계약 0.39.0-training-alert, 276 ops)·마이그레이션 `21_training_alerts`·단위 183/183·training-alert E2E 4/4·회귀(matrix 4·exam 6·session 6·p13 8) 통과(RETRAINING_OVERDUE는 30일 경과가 필요해 단위 테스트로 검증). 브랜치 `qms/training-alerts`(`qms/training-matrix` 위, 브랜치 tsc 확인). **교육 4단계 전부 완료 → 아래 항목 `[x]`**. 잔여: 사내 Web 화면 없음(API만), 알림 채널 확장은 NotificationRelay 연계.
- [x] ●●○ 내부감사(DEC-QMS-WEB-052, 4단계, API 우선·Web 없음). 1~4단계 완료. 범위: 계획·일정 / 점검표·수행 / 지적→기존 CAPA / 보고서·검토, 자기 부서 감사 금지. 기존 `audits`(표준 기반 감사, P7)와 별개 `audit-plans`. **1단계 완료(계획·일정)**: `InternalAuditPlanService` — 연도별 목록·등록·상세·감사원 교체·취소, 감사원은 알려진 사용자·팀장은 감사원 중 1명·대상 부서 소속이면 422, 예정일 과거 1년~미래 3년, 감사번호 중복 409, version·감사로그. Operation 5(계약 0.40.0-audit-plan, 281 ops)·마이그레이션 `22_internal_audit_plans`·단위 187/187·audit-plan E2E 4/4·회귀(alert 4·exam 6·session 6·p13 8) 통과. **2단계 완료(점검표·수행)**: 시작(팀장만)에서 점검표 10문항(Q01~Q10, 코드 상수 1종) 생성, 판정(배정된 감사원만, NONCONFORM·OBSERVATION은 note 필수, MAJOR·MINOR 지적이 걸린 문항은 NONCONFORM 유지, 판정자 이력 answerers), 지적(`<감사번호>-Fnn`, 판정 선행·등급 규칙, 최대 100건), 완료(팀장만, 전 문항 판정+부적합 문항마다 MAJOR·MINOR 지적). Operation 4(계약 0.41.0-audit-conduct, 285 ops)·마이그레이션 없음·단위 190/190·audit-plan 4/4·conduct E2E 4/4·회귀(alert 4·exam 6·session 6·p13 8) 통과. **3단계 완료(지적→CAPA)**: `POST audit-plans/:id/findings/:no/capa`(배정된 감사원, IN_PROGRESS·COMPLETED) — MAJOR·MINOR 지적을 기존 CAPA(DRAFT, sourceReference {QMS, INTERNAL_AUDIT_FINDING, 지적번호})로 한 번만 전환(finding.capaId, 중복 409·동시 전환 한 건), dueDate 미래·1년 이내. Operation 1(계약 0.42.0-audit-capa, 286 ops)·마이그레이션 없음·audit-capa E2E 4/4·회귀(plan 4·conduct 4·alert 4·exam 6·session 6·단위 190·p13 8) 통과. **4단계 완료(보고서·검토)**: `PUT audit-plans/:id/report`(팀장, COMPLETED, 종결 전 덮어쓰기, 결론 EFFECTIVE|NEEDS_IMPROVEMENT|INEFFECTIVE)·`POST .../close`(qms:approver) — 종결은 보고서가 있고 모든 MAJOR·MINOR의 CAPA가 CLOSED일 때, 감사원·계획 작성자·시작/완료/보고서 작성자·판정자·지적자·CAPA 생성자는 종결 불가(403), 동시 종결 한 건. Operation 2(계약 0.43.0-audit-close, 288 ops)·마이그레이션 없음·단위 191/191·audit-close E2E 4/4·회귀(plan 4·conduct 4·capa 4·alert 4·exam 6·session 6·p13 8) 통과(E2E에서 CAPA를 실제로 종결까지 진행). 브랜치 `qms/internal-audit-plan`→`-conduct`→`-capa`→`-close`(각각 앞 브랜치 위, `qms/training-alerts` 기준). **내부감사 4단계 전부 완료**. 잔여: Web 화면 없음(API만), 점검표 편집·외부 인증심사·메일 알림은 제외(ponytail).
- [x] ●●○ 설비 보전(DEC-QMS-WEB-053, 3~4단계, API 우선·Web 없음). 범위: 설비 마스터·이력 / 예방보전 계획·실행 / 고장(사후) 보전(NCR·CAPA 참조 ID만) / KPI(MTBF·MTTR·가동률). 기존 계측기 `Equipment`와 별개 `MaintenanceAsset`(maintenance-assets). **1단계 완료(설비 마스터·이력)**: `MaintenanceService` — 등록(assetNo 중복 409, 계측기 참조 존재 확인, 설치일 검증)·목록(status·line)·상세(이력 200건)·수정(null로 비우기, 폐기 후 409)·상태 변경(RUNNING↔STOPPED, RETIRED 불변, 정지·폐기 사유), append-only 이력·감사로그·version. Operation 5(계약 0.44.0-maint-asset, 293 ops)·마이그레이션 `23_maintenance_assets`·단위 194/194·maintenance-asset E2E 4/4·회귀(audit-close 4·alert 4·exam 6·session 6·p13 8) 통과. **2단계 완료(예방보전 계획·실행)**: 계획 등록(주기 1~3650일·첫 예정일 검증)·목록·비활성, 작업지시 발행(활성 계획·열린 지시 없음·계획 version으로 동시 발행 1건, orderNo `<설비번호>-PMnn`)·목록(overdue 필터)·상세·시작·완료(OK/NG, NG는 메모 필수, 실시일 검증, 계획 lastDoneOn·nextDueOn=실시일+주기 갱신, 설비 이력 PM_DONE)·취소, 설비 폐기 시 활성 계획 비활성·열린 지시 취소 연쇄. Operation 9(계약 0.45.0-maint-plan, 302 ops)·마이그레이션 `24_maintenance_pm`·단위 195/195·maintenance-plan E2E 5/5·회귀(asset 4·audit-close 4·alert 4·exam 6·session 6·p13 8) 통과. **3단계 완료(고장 보전)**: 접수(stopsAsset이면 설비 RUNNING→STOPPED, 이미 정지면 409, breakdownNo `<설비번호>-BDnn`)·목록·상세·수리 시작·수리 완료(원인·조치, NCR/CAPA 참조 ID 실재 확인만·자동 생성 없음)·검증(reviewer/approver, 수리자 본인 403, 설비 복귀·다운타임 분 확정, 이력 BREAKDOWN·BREAKDOWN_FIXED)·취소(정지 설비 복구). Operation 7(계약 0.46.0-maint-breakdown, 309 ops)·마이그레이션 `25_maintenance_breakdowns`·단위 196/196·maintenance-breakdown E2E 4/4·회귀(plan 5·asset 4·audit-close 4·alert 4·exam 6·session 6·p13 8) 통과. **4단계 완료(KPI)**: `GET maintenance-kpi`(assetId·from·to) — 설비별·합계 가동률·MTBF·MTTR·다운타임(검증 완료 정지 고장 기준, 기간 검증 422, 미등록 설비 404). Operation 1(계약 0.47.0-maint-kpi, 310 ops)·새 테이블 없음·단위 197/197·maintenance-kpi E2E 3/3·회귀(breakdown 4·plan 5·asset 4·audit-close 4·alert 4·exam 6·session 6·p13 8) 통과. **설비 보전 DEC-053 완료.**
- [x] ●●○ PFMEA 고도화(DEC-QMS-WEB-054, 3~4단계, API 우선·Web 없음). 기존 PFMEA 문서·AP·관리계획 `pfmeaRowId` 연계(P8)는 그대로 두고 위에 더한다: 1 RPN·심각도 우선 위험 조회 / 2 조치 추적(재평가) / 3 불량·NCR 피드백. **1단계 완료(위험 조회)**: `GET pfmeas/:id/risk` — 행별 RPN·AP·조치 필요(심각도≥9 우선, RPN≥threshold)·권고조치 유무·ACTIVE 관리계획 연결 수, 요약. Operation 1(계약 0.48.0-pfmea-risk, 311 ops)·새 테이블 없음(`src/pfmea-risk/`)·단위 199/199·pfmea-risk E2E 3/3·회귀(p8 12·maint-kpi 3·maint-bd 4·audit-close 4·alert 4·exam 6·session 6·p13 8) 통과. **2단계 완료(조치 추적)**: `PfmeaAction`(pfmea_actions, FK 없음) — 조치 등록(ACTIVE PFMEA만, 행·기한 검증)·목록·완료(증빙 URL·재평가 S/O/D → 잔여 RPN·AP, 동시 완료 1건)·취소(사유), 위험 조회에 행별 열린/완료 조치 수·잔여 RPN·AP·잔여 조치 필요·`withoutAnyAction` 반영, PFMEA 문서 불변. Operation 4(계약 0.49.0-pfmea-action, 315 ops)·마이그레이션 `26_pfmea_actions`·단위 200/200·pfmea-action E2E 3/3·회귀(pfmea-risk 3·p8 12·maint 3·4·audit-close 4·alert 4·exam 6·session 6·p13 8) 통과. **3단계 완료(불량·NCR 피드백)**: `PfmeaRowLink`(pfmea_row_links, FK 없음, 추가 전용) — 행에 불량 코드(활성 DEFECT 카탈로그)·NCR 참조 연결(ACTIVE PFMEA만, 행·참조 검증, 중복 409), 최근 N일(기본 90) NCR을 NCR 단위로 중복 없이 집계해 건수≥minCount(기본 3)이면 발생도 재검토 제안(자동 변경 없음). Operation 3(계약 0.50.0-pfmea-feedback, 318 ops)·마이그레이션 `27_pfmea_row_links`·단위 201/201·pfmea-feedback E2E 3/3·회귀(pfmea-action 3·pfmea-risk 3·p8 12·maint 3·4·audit-close 4·alert 4·exam 6·session 6·p13 8) 통과. DEC-054 전 단계 완료.
- [x] ●●○ 신뢰성 고도화(DEC-QMS-WEB-055, API 우선·Web 없음). 1 현장 고장 기록 / 2 MTBF·MTTR·고장률 / 3 와이블·B10 / 4 시험 불합격→PFMEA 발생도 연계. 기존 P12 재사용. **1단계 완료(현장 고장 기록)**: `FieldFailure`(field_failures, FK 없음, 추가 전용) — 제품(PLM 활성)·시리얼·고장 시각(미래 422)·누적 가동시간·수리시간·불량 코드(활성 DEFECT)·NCR·불만 참조 검증 후 등록(engineer)·목록(제품·시리얼·기간 필터, 최신순). Operation 2(계약 0.51.0-reliability-field, 320 ops)·마이그레이션 `28_field_failures`·단위 202/202·reliability-field E2E 2/2·회귀(p12 11·pfmea 3·3·3·p8 12·maint 3·4·audit-close 4·alert 4·exam 6·session 6·p13 8) 통과. **2단계 완료(MTBF·MTTR·고장률)**: `GET reliability/field-failures/stats` — 제품·기간 현장 고장과 호출자 입력 총 가동시간으로 MTBF·고장률·FIT·MTTR·코드별 건수(지수분포 점추정, 읽기 전용, 새 테이블 없음). Operation 1(계약 0.52.0-reliability-stats, 321 ops)·단위 203/203·reliability-field E2E 3/3·회귀 통과. **3단계 완료(와이블·B10)**: `GET reliability/field-failures/weibull` — 고장 시점 가동시간으로 순위 중앙값 회귀 β·η·R²·B10·고장 국면(EARLY/RANDOM/WEAROUT), 가동시간 0 제외, 3건 미만·동일 시간 422(완전 자료만, 새 테이블 없음). Operation 1(계약 0.53.0-reliability-weibull, 322 ops)·단위 205/205·reliability-field E2E 4/4·회귀 통과. **4단계 완료(PFMEA 발생도 연계)**: PFMEA 피드백(`getPfmeaFeedback`) 행에 같은 제품의 최근 현장 고장 수·신뢰성 시험 고장 수(행에 연결된 불량 코드만)를 더해 `evidenceCount`로 정렬·재검토 제안(자동 변경 없음, 불합격 NCR은 불량 코드가 없어 이중 집계 없음). 계약 0.54.0-reliability-pfmea(322 ops, Operation 추가 없음)·pfmea-feedback E2E 4/4·단위 205/205·회귀 통과. DEC-055 전 단계 완료.
- [x] ●●○ 알림 고도화(DEC-QMS-WEB-056, 4단계). 구독·수신 설정 / 에스컬레이션 / 신규 이벤트 / 다이제스트·재시도 이력. **1단계 완료(구독·수신 설정)**: `NotificationSubscription`(notification_subscriptions) — 본인 구독 조회·저장(이벤트×채널 on/off, 1~50건·중복 422·감사)·회사 현황(approver). Slack·Telegram이 공유 채널이라 구독은 채널의 이벤트 수신 여부를 정한다: 구독 행이 없는 회사는 기존대로 전부 전송(LEGACY_BROADCAST), 있으면 활성 구독이 있는 이벤트×채널만 전송·나머지 SKIPPED(릴레이·일일 요약 적용). Operation 3(계약 0.55.0-notify-subscription, 325 ops)·마이그레이션 `29_notification_subscriptions`·단위 206/206·notification-subscription E2E 2/2·p10 10/10(기대값 5→6 정정)·회귀 통과. **2단계 완료(에스컬레이션)**: 이벤트 `escalation.overdue` 구독(옵트인)한 회사·채널만, 기한 지난 CAPA 조치·품질 조치(OPEN)를 기한 초과 1·7·14일(env `NOTIFY_ESCALATION_DAYS`, 오름차순 최대 5개) 단계로 1회씩 통지(단계별 `escalation:<종류>:<id>:L<n>` 키로 중복 0, 단계 상승 시 새 통지). API 변경 없음(계약 0.56.0-notify-escalation, 325 ops)·단위 207/207·notification-escalation E2E 2/2(CAPA 조치 L3·L2·미도래·중복 0·구독 없는 회사 0)·구독 E2E는 실행마다 새 회사로 재실행 가능화·회귀 통과. **3단계 완료(신규 이벤트 확장)**: Outbox 이벤트 3종(설비 고장 접수·PFMEA 개선 조치 등록·내부감사 종결)을 서비스 트랜잭션에서 발행하고 기본 이벤트에 추가, 협력사 인증서 만료(30일 임박·만료 단계별 1회)는 릴레이 스캔. 모두 옵트인(구독을 켠 회사만, 구독 없는 회사는 SKIPPED — 기존 6종은 그대로 전체 전송). API 변경 없음(계약 0.57.0-notify-events, 325 ops)·단위 208/208·notification-events E2E 2/2(고장·인증서 임박/만료/먼 만료·중복 0·구독 없는 회사 SKIPPED)·p10 기대값 6→9·회귀 통과. PFMEA 조치·내부감사 종결은 단위·코드 경로만 검증. **4단계 완료(다이제스트·재시도 이력 조회)**: 발송 목록에 이벤트(일일 요약=digest.daily)·기간·건수(최대 500) 필터 추가, `GET notifications/deliveries/summary`(기본 최근 7일·최대 90일, 상태·채널·이벤트별 건수·재시도 후 성공·재시도 대기·가장 오래된 대기·성공률). Operation +1(계약 0.58.0-notify-history, 326 ops)·단위 208/208·notification-history E2E 2/2(일일 요약 필터·검증·격리·요약·권한)·회귀 통과. 재시도(실패 후 성공·대기) 집계는 E2E에서 실패를 만들 수 없어 코드 경로만 확인(p10 E2E가 백오프·재발송 자체는 검증). 알림 4단계 모두 완료.
- [x] ●●○ BI 고도화(DEC-QMS-WEB-057). 통합 KPI / 시계열 / 내보내기 / 저장 리포트·정기 발행. **1단계 완료(통합 KPI 대시보드 API)**: `GET kpi/dashboard`(열람 역할·검사원 403, 기간 기본 30일·최대 366일, 제품·작업장 필터는 검사·부적합에만) — 검사(완료 Lot 판정·FPY·불합격률), 부적합(발행·심각도별·미종결), CAPA(신규·종결·진행 중·기한 초과 조치), 품질비용(걸친 달 4분류 합계), 교육 재교육 필요 건수, 설비(가동률·고장·다운타임·MTBF·MTTR). 기존 COPQ·설비 서비스 재사용, 스키마 변경 없음. Operation +1(계약 0.59.0-bi-dashboard, 327 ops)·단위 212/212·kpi-dashboard E2E 3/3(검증·권한·빈 회사·FPY 0.667·작업장/제품/기간 필터·회사 격리·CAPA 집계)·회귀 통과. 품질비용·교육·설비 구간은 E2E에서 값 0 기본값만 확인(각 도메인 E2E가 원천 검증). **2단계 완료(추이·시계열)**: `GET kpi/trend`(granularity=WEEK(월요일 시작 UTC, 기본)|MONTH, 같은 기간·필터 규칙) — 구간별 검사(FPY·불합격률)·부적합 발행·CAPA 신규/종결, 월 구간은 품질비용 합계, 직전 같은 길이 기간(`previous`)과 증감(`delta`). 구간은 빈틈·겹침 없이 기간 경계로 잘리고, 행이 2만 건을 넘으면 422. Operation +1(계약 0.60.0-bi-trend, 328 ops)·단위 214/214·kpi-trend E2E 3/3(빈 회사 구간 연속성·검증·권한·Lot 3건의 마지막 구간 집계·FPY·증감·월 구간·격리·CAPA)·회귀 통과. 주 구간 품질비용은 null(월 단위 데이터). **3단계 완료(CSV 내보내기)**: `GET kpi/export?report=DASHBOARD|TREND[&format=csv]`(열람 역할·검사원 403, 대시보드·추이와 같은 기간·필터) — UTF-8 BOM·CRLF CSV 첨부 파일(`kpi-dashboard.csv`/`kpi-trend.csv`), 수식 주입 방지(= + - @ 탭 CR로 시작하는 문자열 앞에 '), 대시보드는 `metric,value` 평탄화, 추이는 구간 행+CURRENT·PREVIOUS 행. 행 수는 기간 최대 366일·구간 수로 자연 제한(추이는 기존 2만 건 422). Operation +1(계약 0.61.0-bi-export, 329 ops)·단위 217/217·kpi-export E2E 3/3(헤더·BOM·행·열 폭·검증 400/422·권한)·회귀 통과. **.xlsx는 라이브러리 의존성 추가가 필요해 하지 않았다(승인 시 exceljs 등으로 추가, CSV는 엑셀에서 바로 열림)**. **4단계 완료(저장 리포트·정기 발행)**: 새 테이블 `kpi_reports`·`kpi_report_runs`(마이그레이션 30). `POST/GET kpi/reports`·`POST kpi/reports/:id/archive|run`·`GET kpi/reports/:id/runs`·`GET .../runs/:runId/csv`(쓰기 engineer·approver, 읽기 열람 역할, 검사원 403) — 조건(대시보드/추이·어제까지 최근 N일·제품·작업장·주기 NONE/DAILY/WEEKLY) 저장, 수동 실행 CSV 이력(리포트당 최근 30건, 활성 50개 제한), 정기 발행은 `KpiReportService.tick`(NOTIFY_DIGEST_HOUR 이후, 예약일 unique로 하루 1회, WEEKLY는 월요일)이 만들고 `kpi.report.published`(옵트인 구독) 알림을 보낸다. Operation +6(계약 0.62.0-bi-reports, 335 ops)·단위 219/219·kpi-report E2E 4/4(저장·검증·권한·수동 실행·CSV 다운로드·회사 격리·보관·정기 발행 1회·알림 채널별 1건·NONE 미발행)·회귀 통과. 함께 고침: 검사기준 선택에서 적용일이 같으면 임의로 고르던 문제(`createdAt desc` 보조 정렬, 공유 환경 E2E 간헐 409의 원인). 미검증: WEEKLY 월요일 분기는 단위 테스트만, 알림 채널이 없는 환경의 발행 알림 생략, 사용자별 발행 시각·보관 기간 설정은 없음.
- [ ] ●●○ 연계 고도화(DEC-QMS-WEB-058, API 우선·Web 없음). 1 MES·ERP 수신 표준화 / 2 PLM 변경·제품 동기화 보강 / 3 아웃바운드 웹훅 / 4 연계 모니터링·실패 큐. **1단계 완료(MES·ERP 수신 표준화)**: 새 테이블 `integration_inbound_events`(마이그레이션 31). `POST integrations/inbound`(봉투 source MES|ERP·eventType·externalId·occurredAt·payload, 수신 검사원·엔지니어) — `LOT_RECEIVED`(검사원 역할)→검사 Lot, `DEFECT_REPORTED`(엔지니어 역할)→PROCESS 부적합으로 정규화(출처 참조 자동 구성), 기존 `createLot`·`createNcr` 재사용. externalId 멱등(같은 내용 재전송 200·기존 결과, 내용 다르면 409, 발신 시스템이 다르면 별개), 형식 오류는 400/422이고 저장하지 않으며 도메인 오류(PLM 제품 없음·없는 불량 코드)는 201로 받아 FAILED로 보관, `POST integrations/inbound/:id/reprocess`(엔지니어·승인자)로 재처리(attempts 증가), `GET integrations/inbound`(상태·출처·종류 필터)·`GET :id`(원본 payload). 원본 해시는 키 순서·시각 표기와 무관. Operation +4(계약 0.63.0-integration-inbound, 339 ops)·단위 223/223·integration-inbound E2E 3/3(Lot 정규화·멱등·409·출처 분리, 검증·역할 제한·미저장, FAILED→코드 등록→재처리→PROCESSED)·회귀 통과. 미검증: 동시 수신(unique 충돌 재조회 경로)은 단위·E2E에 없음, 자동 재시도 없음(수동 재처리, 4단계 실패 큐에서 보강), 이벤트 종류는 Lot·불량 2종뿐(검사 결과·ERP 입고 취소 등은 후속).
- [ ] O4 검증, O5 전환.

