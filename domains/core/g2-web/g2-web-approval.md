# AX-QMS G2 Web 확장 승인 기록

사용자는 2026-09-11 DEC-QMS-WEB-001~006 권고안을 일괄 승인하고, 동시에 신규 구축 계획(포탈 연동 Mode A + 단독실행 Mode B, 오픈소스 기반 자체 QMS 확장)을 승인했다. 확장 범위의 신규 결정은 DEC-QMS-WEB-007~013으로 기록한다. Claude 주 책임자 사후 추인은 기존 g1-g2 노트 방식을 따른다.

## 기존 결정 (01-srs.md §7 + 06-development-plan.md §6)

| Decision ID | 승인 항목 | 권고안 | 상태 |
|---|---|---|---|
| DEC-QMS-WEB-001 | 측정 등록 채널 | MES·WMS UI 연동 전까지 QMS Web을 유일한 측정 입력 화면으로 운용 | 사용자 승인 |
| DEC-QMS-WEB-002 | Queue 산출 방식 | 별도 BFF 없이 기존 목록 API 필터 조합으로 1차 구현, 성능 문제 시 BFF 후속 | 사용자 승인 |
| DEC-QMS-WEB-003 | Board 데이터 | 기존 조회 API 집계로 파생 표출, 신규 통계 API·EIS 선행 의존 없음 | 사용자 승인 |
| DEC-QMS-WEB-004 | Audit 증빙 출력 | 1차는 브라우저 인쇄(print CSS), PDF 서버 생성은 후속 | 사용자 승인 |
| DEC-QMS-WEB-005 | 실행 회신 표시 | Mock 회신을 "개발 데이터" 배지와 함께 표시, 실 Adapter 전환 시 배지 제거 | 사용자 승인 |
| DEC-QMS-WEB-006 | 시드 확장 | `seed-qms-actors.sh`에 inspector·effectiveness-reviewer 사용자 추가(개발 realm 한정) | 사용자 승인 |

## 신규 확장 결정 (2026-09-11 구축 계획)

| Decision ID | 승인 항목 | 권고안 | 상태 |
|---|---|---|---|
| DEC-QMS-WEB-007 | 신규 런타임 의존성 | Web `bwip-js`(라벨 생성)·`jsqr`(스캔) 2건, Backend 0건, 인프라 Metabase(OSS) 컨테이너 1건 | 사용자 승인(계획 승인에 포함) |
| DEC-QMS-WEB-008 | 시리얼 계보 | `SerialUnit`·`SerialConsumption` append-only + 재귀 CTE 추적 API + 바코드 resolve API. 라벨 페이로드 `QMS1\|LOT\|{lotNo}` / `QMS1\|SER\|{serialNo}` | 사용자 승인(계획 승인에 포함) |
| DEC-QMS-WEB-009 | 문서관리(Document Control) | `src/document` 신규 모듈. SOP·검사표준 버전관리 + InspectionSpecification 상태머신·SoD 패턴 이식 + 전자서명 레코드. 파일은 로컬 볼륨+sha256 메타, 인증 API 경유 다운로드 | 사용자 승인(계획 승인에 포함) |
| DEC-QMS-WEB-010 | 교정 관리 | `src/calibration` 신규 모듈. Equipment·CalibrationRecord(정정 계보 패턴), InspectionLot 선택 참조, 만기 감지는 기존 Outbox 폴러 인터벌 재사용 | 사용자 승인(계획 승인에 포함) |
| DEC-QMS-WEB-011 | 무료 알림 | `src/notification` 신규 모듈. Slack Webhook·Telegram Bot API, Outbox 구독 발송 + 전송 이력·재시도. 외부 이벤트 버스 도입 없음 | 사용자 승인(계획 승인에 포함) |
| DEC-QMS-WEB-012 | 단독실행(Mode B) | docker-compose `standalone` 프로파일(postgres+keycloak `--import-realm` qms-demo realm+qms-api+qms-web+metabase). `QMS_RUN_MODE=portal\|standalone`·`QMS_DEMO_SEED` 플래그, mock 인증 불채택(자체 인증 구축 금지 유지) | 사용자 승인(계획 승인에 포함) |
| DEC-QMS-WEB-013 | 포탈 SSO(Mode A) | 전용 public 클라이언트 `ax-qms-web`(PKCE S256) 신설, check-sso 세션 인수, 프록시에서 `@ax/auth` 검증 + entitled-systems qms 확인. `ax-platform-web` 재사용 반대 | 사용자 승인(계획 승인에 포함) |

## 유보·경계 사항

- 워크플로 엔진(Camunda·Form.io) 도입하지 않음(YAGNI). 가변 결재선 요구 발생 시 정책 계층 교체로 재평가.
- 신규 CloudEvents(`qms.serial.registered`·`qms.document.effective` 후보)는 중앙 event-schema 카탈로그 확장 승인 전까지 발행 보류. 기능은 이벤트 없이 완결되게 설계.
- 중앙 `packages/*`·타 도메인 앱·Event Catalog 무수정 원칙 유지. 인바운드 실행 완료 이벤트 4종은 Mock 유지(DEC-QMS-WEB-005 배지).
- BI는 읽기전용 뷰(`v_*`) + `qms_readonly` 롤로만 접속. 원본 테이블 직접 접근 금지.

## 개발계획 v2 결정 (2026-11-05, `08-roadmap-v2.md`)

사용자는 2026-11-05 목표 지시("AI Agent가 탑재된 AX-QMS를 최신화된 개발계획과 문서에 따라 완전하게 구축하고 안정적인 운영 전환까지 진행, 기능개발은 보완 제안 우선순위 순")로 Opcenter 비교 보완 제안 P1~P8과 AI Agent·운영 전환 착수를 지시했다. 아래 권고안은 그 지시 범위 안의 설계 선택이며 사용자 사후 확인 대상이다.

| Decision ID | 항목 | 권고안 | 상태 |
|---|---|---|---|
| DEC-QMS-WEB-014 | 남은 단계 순서 | 기존 Phase 5~9를 `08-roadmap-v2.md` P1~P11·O1~O5로 대체. 교정(Phase 5)은 P4, BI(Phase 7)는 P2 실시간 SPC + P11 사후 분석, 패키징·드릴은 O2·O4 | 사용자 지시 |
| DEC-QMS-WEB-015 | 불량 코드 카탈로그 | `DefectCode`(유형)·`DefectLocation`(위치) 회사별 마스터, 폐기는 비활성화(삭제 금지). NCR에 `defectCodes`·`defectLocation` 선택 필드, 기존 `description` 유지 | 사후 확인 |
| DEC-QMS-WEB-016 | NCR 첨부 | 문서관리 저장소(content-addressed, SHA-256)를 재사용한 `NcrAttachment`. 허용 형식 PDF·PNG·JPEG·CSV·TXT, 내려받기 때 해시 재검증 | 사후 확인 |
| DEC-QMS-WEB-017 | 통계 구현 | SPC·MSA·AQL은 외부 라이브러리 없이 순수 함수. 관리도 상수(A2·D3·D4·d2)와 ISO 2859-1 표는 코드 상수로 고정하고 기준값 테스트로 검증 | 사후 확인 |
| DEC-QMS-WEB-018 | SPC 위반 처리 | 위반은 `SpcSignal` 기록 + 경고. 특성별 `spcAction=WARN\|NCR\|GATE` 선택, NCR은 `sourceType=TREND` 자동 생성(동일 특성·Lot 1건 멱등), GATE는 미해결 신호가 있으면 Lot 완료 409 | 사후 확인 |
| DEC-QMS-WEB-019 | 계측기 차단 | 측정에 `equipmentId` 선택 기록, 검사기준 특성 `gaugeRequired=true`면 필수. 교정 만기·불합격 계측기는 422 | 사후 확인 |
| DEC-QMS-WEB-020 | 현장 화면 진입 | 별도 인증 없이 포탈 SSO 세션 + 사원증 스캔은 작업장 선택·본인 확인 표시용(인증 대체 아님) | 사후 확인 |
| DEC-QMS-WEB-021 | 협력사 입력 | 협력사 포털은 별도 Keycloak 역할 `qms:supplier` + `partnerId` 클레임 범위 제한. 1차는 SCAR 응답만 허용 | 사후 확인 |
| DEC-QMS-WEB-022 | AI Agent 공급자 | `AI_PROVIDER=none\|ollama\|anthropic`. 기본 `none`(기능 비활성), 구독료 0 원칙상 권장은 사내 Ollama(OSS), 외부 API는 운영자 선택. 키는 서버 환경변수만, 브라우저 노출 금지 | 사후 확인 |
| DEC-QMS-WEB-023 | AI Agent 권한 | 사용자 토큰 권한을 그대로 상속하는 읽기 도구만 제공. 쓰기는 초안 반환까지이며 저장·서명은 사용자가 기존 API로 수행. 모든 질의·도구 호출·응답을 `AgentInteraction`에 append-only 기록. 응답 근거는 레코드 ID 인용 필수 | 사후 확인 |
| DEC-QMS-WEB-024 | 운영 전환 하드닝 | 상태전이 불일치 409 정정, 주요 상태전이 AuditLog 보완, Idempotency 범위 actor 포함(중앙 패키지 무수정, QMS 앱 범위), `prisma migrate` 기준선 도입, 시드 기본 비밀번호를 환경변수 필수로 전환 | 사후 확인 |
| DEC-QMS-WEB-025 | 샘플링 해석 | KS Q ISO 2859-1 1회 샘플링, 검사 수준 S1~S4·I~III, AQL 0.010~10(부적합수 해석). 표 밖으로 화살표가 나가면 반대 방향 첫 계획. Lot 생성 시 당시 엄격도로 계획 고정, 엄격도가 바뀐 뒤 완료된 Lot은 전환에 미반영. 보통→까다로운·까다로운→보통·중지는 자동, 보통→수월한(전환 점수 30 이상)·수월한→보통·중지→까다로운은 qms:engineer 수동 + 사유 감사. 중지 상태는 Lot 생성 409. 검사 주기 생산 수량은 MES 소유라 호출자 입력. 까다로운·수월한 표 값은 운영 전 KS 원문 대조(O4) | 사후 확인 |
| DEC-QMS-WEB-026 | 교정·MSA 해석 | 교정 기록은 추가만 하고 정정은 원기록당 1건의 계보 기록. 유효 교정은 정정되지 않은 최신 기록(교정일→등록 순). 불합격은 만료일 없음·즉시 사용 불가, 영향 범위는 불합격 기록별로 직전 유효 합격(PASS·ADJUSTED)부터 다음 유효 합격 전까지 측정 시각 또는 기록 시각 기준이며 재교정 뒤에도 보존(ISO 9001 7.1.5.2). ADJUSTED는 조정 후 합격이므로 as-found 이탈은 FAIL로 먼저 기록한다. 새 기록은 현재 유효 교정보다 이른 날짜 불가, 정정은 원기록 순서를 바꾸지 못하고 FAIL→합격 정정은 다른 엔지니어(4-eyes). 명시 만료일은 교정일 + 주기(+1일) 이내. 사용 판정은 측정 시각과 기록 시각 중 늦은 쪽 기준. 상태 변경은 사유 필수, RETIRED는 종단. MSA는 AIAG 4판: Type 1 n ≥ 25, Cg=0.2T/6s·Cgk=(0.1T−\|bias\|)/3s ≥ 1.33, 분해능 ≤ 5% T(편의 t검정 생략). Gage R&R은 균형 교차 설계 ANOVA, 상호작용 p > 0.25면 오차에 합침, 판정은 %Study Var·%Tolerance 중 나쁜 쪽 10%·30%와 ndc ≥ 5. 계측기 마스터·교정·MSA는 qms:engineer | 사후 확인 |
| DEC-QMS-WEB-027 | 20개 업무 모듈 범위 | 포탈 20개 모듈 중 12 설비·지그·치공구는 P4 계측기 마스터를 확장(P4b, P5 직후), 16 제품 신뢰성 보증은 P12, 19 교육체계는 P13으로 추가. 01 경영책임·02 생산계획·자재관리는 QMS 범위 밖(ERP·MES·경영 시스템 소관, QMS는 외부 참조만 보관) | 사용자 결정 2026-11-05 |
| DEC-QMS-WEB-028 | 현장 작업자 화면 사원증 해석 | 사원증 스캔은 인증 수단이 아니라 세션 바인딩: 스캔 값이 로그인 토큰 preferred_username과 같아야 검사 화면을 연다(다르면 다른 사용자로 재로그인 안내). 공용 단말 보호로 10분 무입력 시 SSO 세션까지 종료. 작업장은 단말 localStorage에 기억, 입력 중 규격 색상은 서버 판정과 같은 규칙의 표시용이며 최종 판정은 서버. 업그레이드 경로는 Keycloak 사원증 Authenticator(스캔 자체로 로그인) | 사후 확인 |
| DEC-QMS-WEB-029 | 설비·지그·치공구 해석 | Equipment에 구분(GAUGE·PRODUCTION·JIG·FIXTURE, 기본 GAUGE, 변경 불가). 교정 게이트는 GAUGE만(기존 계측기 동작 유지). 예방보전은 보전 주기를 둔 설비만 게이트 대상이며 교정과 같은 append-only·원기록당 1건 정정·불량→양호 정정 4-eyes. 사용 수명은 측정 1건 = 사용 1회, 한도 확인과 증가를 하나의 조건부 UPDATE로 처리해 동시 측정으로 초과하지 않게 하고, 측정 게이트 잠금을 FOR UPDATE로 바꿔 설비별 측정을 직렬화(FOR SHARE 후 UPDATE의 교착 방지). 차단된 측정은 횟수에 포함하지 않음. 한도 상향은 PATCH(감사로그). 보전 주기·한도 해제와 명시 보전 만료일 상한은 생략(ponytail) | 사후 확인 |
| DEC-QMS-WEB-030 | 고객 불만·8D·SCAR·협력사 평가 해석 | 8D 단계 기한은 고객 공통 고정값으로 접수일 기준 D0~D3 1일·D4 10일·D5 15일·D6 30일·D7 45일·D8 60일. 단계는 순서대로 한 번만 완료(앞지르기·재완료 422), D8 완료가 종결이며 묶인 자식 불만도 같이 종결. 다건 묶기는 8D를 시작하지 않은 OPEN 불만만, 한 단계 깊이(부모의 부모 불가). SCAR는 ISSUED→RESPONDED→CLOSED, 반려 시 ISSUED로 돌아가 재응답(응답·검토 이력은 추가만). 협력사 포털이 없어 협력사 응답은 사내 qms:engineer가 대리 입력하고, 검토는 qms:reviewer 중 발행자도 아니고 응답을 한 번도 입력하지 않은 사람, 검토한 적 있는 사람은 재응답 입력 불가(직무분리 403). 평가표 PPM = 기간 내 수입검사 Lot에 연결된 NCR 수량 / 수입 수량 × 10⁶, 기한 내 응답률은 첫 응답 시각 ≤ 기한, 종결율은 기간 내 발행 SCAR 기준. 등급 A(≤ 500ppm, 종결율 ≥ 90%)·C(> 5000ppm 또는 기한 내 응답 < 50%)·그 외 B, 수입 수량 없으면 등급 없음. 기간 기본 90일·최대 366일([from, to), 종료일 포함 선택은 폭 367일 허용). 2026-12-02 리뷰 보강: 기한 내 응답률 분모는 응답했거나 기한이 지난 SCAR(미도래 미응답 건 제외), SCAR 반려 최대 10회(초과 422, 새 SCAR로 에스컬레이션), `supplierCode`는 INCOMING Lot만(그 외 422), D8 종결·묶기 시 자식 불만마다 감사로그(CLOSE·GROUP_INTO). 고객별 SLA·품목군별 목표 PPM은 생략(ponytail) | 사후 확인 |
| DEC-QMS-WEB-031 | 고객·협력사 열람 범위와 행위자 표시 | 고객 불만·SCAR·협력사 평가표 조회는 qms:engineer·reviewer·approver·effectiveness-reviewer·viewer만(현장 qms:inspector 403). 화면은 행위자 ID(sub) 대신 사용자명을 표시: 모든 쓰기(audit)에서 토큰 preferred_username을 회사별 `actor_directory`에 남기고, `GET /actors?ids=`로 한 화면의 ID를 묶어 조회한다(없으면 ID 앞 8자리, 툴팁에 전체 ID). API 응답의 행위자 ID는 직무분리 판정·감사 추적에 필요해 유지한다(불투명 식별자, 개인정보 아님). SCAR 상세는 직무분리 대상자에게 응답·검토 버튼 대신 안내를 보인다(서버 403 유지). 기존 모듈 화면 전체에 같은 표시 방식 적용 | 2026-12-03 사용자 지시("권장 열람범위와 표시 방식") |
| DEC-QMS-WEB-032 | PLM 제품 마스터 연계 | 제품 원천은 PLM(QMS는 UUID 참조만, 외부 FK·JOIN 없음). QMS가 전용 서비스 계정(client_credentials, `PLM_CLIENT_ID`, plm:viewer 권장)으로 PLM `GET /products/:id`·`/revisions/:id`·`/products?q`를 동기 호출한다. 검사기준·검사 Lot·고객 불만 생성 시 productId(·productRevisionId)를 확인: 없음·타사(company_code 불일치)·OBSOLETE 제품, 다른 제품의 리비전은 422. 쓰기는 fail-closed(PLM 장애 503), 표시·검색은 fail-open(ID 표시·직접 입력). 조회는 프로세스 내 5분 TTL 캐시(1000건). `PLM_*` 미설정이면 검증 생략(개발·회귀용, 운영 필수화는 O1에서). PLM에 필요한 기준정보는 QMS→PLM 요청서로 별도 제안(REQ). 제품 상태 변경 이벤트가 생기면 캐시 무효화로 교체(ponytail) | 2026-12-03 사용자 지시("PLM 제품 마스터 연계") |
| DEC-QMS-WEB-033 | 내부감사 프로그램·통합 조치 해석 | 내부감사는 PLANNED→IN_PROGRESS→COMPLETED(보고)→CLOSED. 점검표는 생성 시 규격 템플릿(ISO 9001 15·IATF 16949 12·VDA 6.3 12문항, 조항 번호+자체 요약 질문, 규격 원문 미수록)에서 복사해 감사별 고정. 판정 적합·부적합·관찰·해당 없음, 부적합·관찰은 메모 필수. 완료 조건은 전 문항 판정 + 부적합 문항마다 MAJOR·MINOR 지적. 지적 등급 MAJOR·MINOR·OBSERVATION, 번호 `{감사번호}-F01`. 지적 종결은 감사 완료 후 승인자 중 지적자가 아닌 사람이, 미결(OPEN·COMPLETED) 조치 없음 + MAJOR·MINOR는 검증 조치 1건 이상. 감사 종결은 승인자 중 감사 책임자가 아닌 사람이 모든 지적 종결 후. 감사 계획·실시는 qms:reviewer(감사원 역할 대용, 별도 qms:auditor 역할은 Keycloak 변경이 필요해 보류). 통합 조치 QualityAction은 출처 NCR·AUDIT_FINDING·COMPLAINT·SCAR(같은 회사·미종결), 담당자는 actor_directory에 있는 사용자, OPEN→COMPLETED(담당자 본인)→VERIFIED(qms:reviewer 중 담당자·완료자 아님) 또는 반려 시 OPEN, 취소는 qms:approver. 이력은 추가만. CAPA 조치는 기존 CapaAction을 조회에서만 합침(읽기 전용). 내 작업 Queue에 "내 조치"(역할 무관 담당자 기준)·조치 검증(검토)·지적 종결(승인) 추가. 생략(ponytail): 회사별 점검표 편집, VDA 6.3 점수·등급, 감사원 자격·독립성 검사, NCR·불만·SCAR 종결 시 미결 조치 차단 | 사후 확인 |
| DEC-QMS-WEB-034 | 양산 전 품질계획 경량판(P8) 해석 | 사용자 결정 2026-12-04(grill-me): ① PFMEA 위험 평가는 AIAG-VDA FMEA 핸드북(2019) 조치우선순위(AP H·M·L)를 S·O·D(1~10)로 서버가 산정, RPN 미사용. AP=H 행은 권고조치가 있어야 승인 ② 관리계획 승인 시 각 특성 코드가 같은 회사·같은 제품의 ACTIVE 검사기준 특성에 있어야 함(없으면 422, 누락 코드 나열), 검사기준 구조는 변경하지 않음 ③ PFMEA·관리계획은 검사기준과 같은 흐름 DRAFT→IN_REVIEW→ACTIVE(검토·승인은 작성자 아닌 사람), 번호+리비전 단위, 새 리비전 승인 시 이전 ACTIVE는 SUPERSEDED, 낙관적 잠금 ④ 초도품 검사(FAI)는 ACTIVE 관리계획을 골라 특성 목록과 검사기준 한계값을 스냅샷, 측정값을 넣으면 서버가 기존 판정 규칙으로 합부 판정, DRAFT→SUBMITTED→APPROVED/REJECTED, 승인은 작성자 아닌 승인자가 전 특성 측정·전부 합격일 때만, 불합격은 NCR 연결(같은 회사). 관리계획은 PFMEA(ACTIVE·같은 제품)와 행 단위로 선택 연결. 역할은 작성 qms:engineer, 검토 qms:reviewer, 승인 qms:approver, 조회는 QMS 열람 역할. 생략(ponytail): DFMEA, 구조·기능 분석 트리, AP 표 회사별 편집, 관리계획→검사기준 초안 자동 생성, PPAP 제출 패키지, FAI 양식(AS9102) 출력 | 사용자 승인 |
| DEC-QMS-WEB-035 | AI-assistant(P9) 1차 해석 | 사용자 결정 2026-12-04(grill-me): ① 명칭은 "Copilot" 대신 "AI-assistant"(화면·문서·코드 모듈명 assistant) ② 공급자는 Codex SDK 연결. 공급자 인터페이스(질문+근거 기록 → 답변)로 분리하고 1차 어댑터는 Codex CLI(`codex exec --json --sandbox read-only --skip-git-repo-check --ephemeral --ignore-user-config`, 빈 임시 작업 폴더, 프롬프트는 stdin)를 호출(Codex SDK와 같은 실행 방식, npm 패키지 설치는 별도 승인 시 교체). 환경변수 미설정 시 기능 비활성(상태 API enabled=false, 질의 503). E2E용 mock 공급자 ③ 1차 기능은 기록 질의응답·인용만: 서버가 사용자 역할로 읽을 수 있는 NCR·CAPA·내부감사·지적·불만·통합 조치(검사원은 본인 조치만 등 기존 열람 규칙 그대로)를 키워드로 최대 20건 골라 허용 필드 발췌만 공급자에 전달, 답변의 인용은 전달한 기록 ID만 인정(그 외 제거·표시). 공급자에 쓰기 도구·셸 권한 없음, QMS 데이터 변경 0건 ④ 감사로그는 질문·답변·인용·공급자·모델·소요시간을 추가 전용 저장, 본인 대화만 조회. 외부 공급자로 기록 발췌가 전송됨을 화면에 고지. 생략(ponytail): 초안 생성(NCR 코드·8D·CAPA·SPC 해석), 스트리밍, 다회차 문맥, 벡터 검색, 대화 삭제 | 사용자 승인 |
| DEC-QMS-WEB-036 | 알림(P10) 1차 해석 | 사용자 결정 2026-12-04(grill-me, 전부 권장안): ① 대상: 기존 Outbox 이벤트 5종(NCR 발행·처분 결정·검사 완료·검사기준 활성화·CAPA 완료) + 하루 1회 요약(통합 조치·CAPA 조치 기한 초과, 계측기 교정 만료 임박). P6~P9 이벤트 신설 없음 ② 수신 설정은 환경변수 고정: Slack Webhook 1개·Telegram Bot 토큰+채팅 1개, 알림 이벤트 종류 env 목록. 미설정 채널은 비활성, 비밀값은 DB·화면·로그에 남기지 않음 ③ 재시도: 지수 백오프 1·2·4·8·16분 최대 5회 후 FAILED 확정. 이벤트(또는 요약 키)×채널 유일키로 발송 기록 1건 → 중복 발송 0. 승인자가 이력 화면에서 FAILED 건 수동 재발송(감사 기록) ④ 메시지는 최소 정보 + QMS 화면 링크(사건 종류·기록 번호·상태). 설명·사람 ID 미전송. 모듈 `src/notification`(DEC-011), 기존 ArchiveRelay와 독립(outbox.publishedAt·archivedAt 미사용). A-PC는 외부 발송 차단(H-05) → Mock 수신기로 검증, 실채널은 B-PC | 사용자 승인(grill-me) |
| DEC-QMS-WEB-037 | BI(P11) 1차 해석 | 사용자 결정 2026-12-04(grill-me, 전부 권장안): ① 별도 스키마 `qms_bi`에 읽기 전용 뷰 6종(`v_inspection_results` 검사 합부, `v_nonconformances` 불량 코드·처분, `v_capas` 기한·완료, `v_complaints` 고객 불만, `v_supplier_quality` SCAR·평가, `v_quality_actions` 통합 조치 기한). 집계 축은 회사·월·제품(PLM id·code 스냅샷)·협력사 코드·불량 코드·상태·일자·수량만 ② 회사 격리는 행 단위: 뷰가 `session_user`→회사 매핑표(`qms_bi.role_company`, BI 롤은 조회 불가)로 거른다. 세션 변수(SET)로 우회할 수 없게 한다. 회사별 로그인 롤 `qms_ro_<회사>`(NOLOGIN 그룹 `qms_readonly` 상속, SELECT는 `qms_bi` 뷰만, `qms` 원본 테이블·매핑표 권한 없음) ③ 사람 ID·자유 서술(설명·원인·조치 내용 등) 미포함 ④ A-PC 산출물: 뷰·롤 SQL(멱등, 비밀번호는 env 주입·저장소 미기록), 권한 시험(원본 테이블 거부·타사 행 0·매핑 없는 롤 0행), 대시보드 정의 문서(질의 SQL·차트·필터). Metabase 설치·로드는 B-PC(H-06) | 사용자 승인(grill-me) |
| DEC-QMS-WEB-038 | 제품 신뢰성 보증(P12) 1차 해석 | 사용자 결정 2026-12-04(grill-me, 전부 권장안): ① 시험 계획은 PLM 제품별 1개(개정식, DRAFT→승인 대기→ACTIVE→SUPERSEDED). 항목: 시험 종류(ORT·ENVIRONMENTAL·LIFE)·시험명·조건·주기(일)·시료 수·허용 고장 수. qms:engineer 작성, 작성자가 아닌 qms:approver 승인(검사기준과 같은 흐름) ② 시험 결과는 ACTIVE 계획 항목 기준으로 시료 수·고장 수(고장 모드 코드별)를 입력, 고장 수 > 허용이면 서버가 불합격 판정하고 같은 트랜잭션에서 NCR을 발행·연결(기존 NCR 발행 이벤트·P10 알림 경로) ③ 고장 모드는 기존 불량 코드 카탈로그(활성 코드만) 사용 ④ 주기 도래: 항목별 다음 예정일 = 마지막 시험일 + 주기(시험 이력 없으면 계획 승인일 기준), 목록·내 작업에 도래(7일 이내)·초과 표시, P10 일일 요약에 '신뢰성 시험 초과 N건' 추가. 고장 모드 Pareto는 결과의 고장 코드 집계 | 사용자 승인(grill-me) |
