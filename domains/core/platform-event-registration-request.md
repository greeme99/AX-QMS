# AX-QMS Platform Event Catalog 등록 요청

## 요청 범위

Platform Team이 중앙 `packages/event-schema`에 QMS 발행 Event 8종과 실행 시스템 완료 회신 Event 3종을 검토·등록한다. QMS 팀은 중앙 Package를 직접 수정하지 않는다.

## QMS 발행 Event

| Event Type | 업무 의미 |
|---|---|
| `com.ax.qms.inspection-specification.activated.v1` | 검사기준 Revision 활성 |
| `com.ax.qms.inspection.completed.v1` | 검사 Lot 판정 완료 |
| `com.ax.qms.nonconformance.raised.v1` | NCR 발생 |
| `com.ax.qms.disposition.decided.v1` | 품질 처분 승인 |
| `com.ax.qms.quality-hold.requested.v1` | MES·WMS Hold 실행 요청 |
| `com.ax.qms.quality-release.requested.v1` | MES·WMS Release 실행 요청 |
| `com.ax.qms.capa.opened.v1` | CAPA 승인 및 실행 가능 |
| `com.ax.qms.capa.completed.v1` | CAPA 효과성 확인 및 종결 |

## 실행 완료 회신 Event

| Event Type | Owner | 필수 상관키 |
|---|---|---|
| `com.ax.wms.quality-disposition.executed.v1` | WMS | `requestId` |
| `com.ax.mes.rework.completed.v1` | MES | `requestId` |
| `com.ax.erp.supplier-return.completed.v1` | ERP | `requestId` |

세 Event는 `COMPLETED`와 `FAILED` 상태를 구분하고 `companyCode`, `nonconformanceId`, 실행 결과 식별자와 완료 시각을 포함해야 한다.

## 전달과 호환성 요구

- CloudEvents 1.0과 `com.ax.{domain}.{entity}.{action}.v{n}` 명명 규칙을 적용한다.
- 전달은 at-least-once이며 재시도에서 Event ID를 유지한다.
- 생산자는 Transactional Outbox, 소비자는 Event ID 기반 Inbox 멱등 처리를 적용한다.
- 재처리와 DLQ를 지원하고 업무키 순서를 보존한다.
- 기존 필수 필드 삭제와 의미 변경을 금지하고 선택 필드 추가만 하위호환 검증 후 허용한다.
- 요청 Event와 실행 완료 Event를 같은 의미로 합치지 않는다.

## Platform Team 결정 요청

- Event 11종의 중앙 Catalog 등록 ID와 소유 팀을 확정한다.
- Payload Schema의 호환성 검토 결과를 회신한다.
- Pilot Gate 6에서 사용할 실브로커 ADR과 개발·테스트 Adapter 접점을 확정한다.
- DLQ, 재처리, 관측성의 플랫폼 공통 책임과 도메인 책임 경계를 확정한다.

상세 Payload는 `contracts/qms-event-proposals.yaml`을 기준으로 한다.

## 처리 결과 (Platform Team, 2026-07-19)

**등록 완료.** QMS 발행 9종을 `packages/event-schema/src/qms-events.ts`에 등록(v0.5.0, tsc 통과). 제안 8종 + `com.ax.qms.customer-claim.status-changed.v1`(CRM 회신 경로 완결용) 추가.

**실행 완료 회신 Event 3종 — 등록 보류·소유자 배정.** 이들은 QMS가 아닌 실행 도메인이 발행해야 하므로 생산자 구현 후 등록한다.
- `com.ax.wms.quality-disposition.executed.v1` → WMS(Codex)
- `com.ax.mes.rework.completed.v1` → MES
- `com.ax.erp.supplier-return.completed.v1` → ERP(MM 착수 시)

**계약 정정 완료(QMS, 2026-07-21).** 소비 선언을 중앙 등록 명칭 `com.ax.crm.customer-claim.received.v1`로 정정했다.

**전달·재처리 책임.** ADR-005 기준(at-least-once, Outbox, Idempotent Consumer). 실브로커 선택은 Platform Team 책임이며 계약은 브로커 교체와 무관하게 불변.
