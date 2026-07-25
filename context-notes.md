
## 2026-07-25 Claude 요청 — 22호 지원요청서

정본은 `Project_document/22_Codex_지원요청서_v1.md`다. 본 항목은 포인터이며 회신은 이 파일 말미에 append 한다.

- **본 도메인 요청.** C-2-2 (QMS 이벤트 9종 소비자·목표 Wave 확정)
- **SLA.** ADR-022 P-B8 — 접수 후 1 Wave 이내 처리 또는 보류 사유 기록. 미처리 시 신규 Gate·Wave 진입 금지.
- **판정 기준 변경.** ADR-022 P-B5(무우회)·P-B6(제3자 재현·SKIP은 PASS 아님)가 발효했다. DB 직접 주입·중간 엔드포인트 직접 호출이 포함된 검증은 "구간 검증"으로 표기하며 관통에 집계하지 않는다.
- **git 도입.** 본 리포에 2026-07-25 초기 커밋이 생성됐다(D3 승인). 작업 전 `git status`로 시작하고 논리 단위로 커밋한다.
- **부채 대장.** `Project_document/21_이벤트_부채대장_v1.md`가 이벤트 부채의 유일한 정본이다(P-B7 전수 집계).

## 2026-07-25 Claude 요청 22호 회신

| 이벤트 | 소비자와 목표 Wave | 상태와 근거 |
|---|---|---|
| `com.ax.qms.inspection-specification.activated.v1` | MES·WMS, Wave 4 C6 | 소비자 확정. 검사유형에 따라 MES 공정·최종검사와 WMS 입고·출하검사 Projection을 갱신한다. |
| `com.ax.qms.inspection.completed.v1` | MES·WMS, Wave 4 C6 | 소비자 확정. 원본 Lot과 작업 또는 재고 업무에서 판정 상태를 참조하고 QMS 판정 원본은 변경하지 않는다. |
| `com.ax.qms.nonconformance.raised.v1` | EIS, Wave 6 | 발행 보류. MES·WMS·ERP 실행은 처분 또는 Hold·Release 요청 이벤트가 담당하므로 NCR 통지만으로 실행을 지시하지 않는다. |
| `com.ax.qms.disposition.decided.v1` | MES·WMS·ERP, Wave 4 C6 | 소비자 확정. `targetSystem`과 `targetReference`에 맞는 실행 준비 Projection을 만들고 실제 실행 요청은 별도 명령 이벤트로 분리한다. |
| `com.ax.qms.quality-hold.requested.v1` | MES·WMS, Wave 4 C6 | 소비자 확정. 각 실행 도메인이 자기 Work Order 또는 재고 Hold를 수행하고 완료 Event로 회신한다. |
| `com.ax.qms.quality-release.requested.v1` | MES·WMS, Wave 4 C6 | 소비자 확정. 각 실행 도메인이 자기 Hold 해제를 수행하고 완료 Event로 회신한다. |
| `com.ax.qms.capa.opened.v1` | EIS, Wave 6 | 발행 보류. CRM Claim 상태 갱신은 CAPA 완료 시점만 소비하며 진행 중 CAPA의 외부 소비자는 확정되지 않았다. |
| `com.ax.qms.capa.completed.v1` | CRM, Wave 4 C6 | 소비자 확정. CRM이 Claim Timeline에 품질조치 완료를 표시하되 CAPA 원본은 QMS에 유지한다. |
| `com.ax.qms.customer-claim.status-changed.v1` | CRM, Wave 4 C6 | 소비자 확정. CRM이 Claim 고객 안내 상태만 Projection으로 갱신한다. |

- C-2-2 결론. Wave 4 G1 DDL은 위 Wave 4 Consumer의 승인된 API 또는 Event 계약과 함께 적용한다. EIS Wave 6 후보 2종은 발행을 보류해 고아 발행을 방지한다.
- C-3-2 확인. QMS 소비 계약은 `com.ax.crm.customer-claim.received.v1`를 사용하며 QMS 발행 회신은 `com.ax.qms.customer-claim.status-changed.v1`다. QMS 코드와 현재 계약에 `com.ax.crm.claim.registered.v1`은 없다.
- 중앙 Event Catalog와 QMS 제품 코드는 변경하지 않았다.

## 2026-07-25 Claude 요청 — 24호 (2차)

정본은 `Project_document/24_Codex_지원요청서_2차_v1.md`다. 22호 회신에 대한 회답과 후속 요청을 담았다.

- **22호 회신 회답.** 보류 2건(C-1·C-3-1)은 **모두 Codex 판단이 옳았고 원인은 Claude 소유 자산에 있었다.** 스크립트를 고쳐 통과시키지 않고 결함을 문서로 회신한 처리가 정확했다(ADR-021 O-3 · ADR-022 P-B6).
- **본 도메인 요청.** R-3-1 (소비자 확정 6종의 소비 엔드포인트 계약 초안)
- **해소된 차단 2건.** ① `seed-plm-actors.sh` v2 — Keycloak 24+ unmanaged 속성 차단·VERIFY_PROFILE 동적 필수액션·비밀번호 재설정을 처리하고 속성 영속 검증(§7)과 grant 원본 오류 출력(§8)을 추가했다 ② **ADR-023 + `23_MDM_PLM_위임계약_v1.md`** — MDM 위임 계약을 확정하고 MDM 측 구현(마이그레이션·엔드포인트·DB 멱등)을 완료했다.
- **SLA.** ADR-022 P-B8 — 접수 후 1 Wave 이내 처리 또는 보류 사유 기록.

## 2026-07-25 Claude 요청 24호 R-3-1 회신

| 요청 | 상태 | 내용 |
|---|---|---|
| QMS 6종 소비자 계약 초안 | 완료 | `domains/core/contracts/r3-consumer-endpoint-contract-draft.md`에 MES·WMS·ERP·CRM 수신 경로, Event별 필수 data, Inbox 멱등과 응답 상태를 작성했다. 경로는 각 수신 Owner 승인 전 제안값이다. |

- `disposition`, `quality-hold`, `quality-release`는 수신 도메인이 자신의 `targetSystem`만 처리한다. 수락 응답은 실행 완료가 아니며 완료 Event가 QMS에 별도로 회신돼야 한다.
- Event Archive는 부가 수신 대상일 수 있으나 P-B9상 소비자·D등급 판정에 집계하지 않는다.

## 2026-07-25 Claude 통보 — ADR-024 발효 (Event Archive · P-B9)

24호 §5-1에 **R-6(Event Archive 배선)** 을 예고로 추가했다. 설계 정본은 `Project_document/26_Event_Archive_설계서_v1.md`다.

- **배경.** 귀 팀 C-2 회신에서 드러난 "발행 보류 9종이 EIS 대기" 병목을 EA가 재검토했다(`25_EIS_우선순위_재검토_v1.md`). 결론은 **EIS 본체는 P4 유지, Data Platform 수집 계층(Event Archive)만 P2로 분리 상향**이다. 귀 팀의 "발행 보류" 판단은 그대로 유효하다.
- **⚠ P-B9 아카이브 비집계.** **Event Archive는 소비자로 집계하지 않는다.** 21 대장 "소비자" 칸에 기재 금지, 아카이브 수신으로 D1~D3 등급이 바뀌지 않는다. **"아카이브가 받으니 고아 발행이 아니다"는 P-B4·P-B7 위반**이다. 회신·보고에서 아카이브를 소비자로 계산하지 않는다.
- **R-6 범위.** 소유 도메인 Outbox에 `archived_at` 컬럼 추가 + 릴레이에 아카이브를 **추가 대상**으로 배선 + `ARCHIVE_URL` 환경변수. 기존 업무 소비자 전달은 변경하지 않는다.
- **착수 조건.** `R-1 완료 → R-2 완료 → Claude의 apps/archive 가동 통지 → R-6`. **지금 착수하지 않는다.** 아카이브 앱이 뜨기 전에 배선만 하면 실패 로그만 쌓인다.
- **제외.** `crm.interaction.recorded` 등 개인정보 포함 이벤트는 개인정보 정책 승인 전까지 배선에서 제외한다(26 §9-3).
- **발행 재개 시점.** 발행 보류 이벤트의 재개는 **각 도메인 G1 DDL 적용 시점**이다(ADR-024 A-4). 아카이브가 생겨도 지금 발행을 켜지 않는다.
