# R-3 QMS 소비자 엔드포인트 계약 초안

## 범위와 공통 규칙

24호 R-3-1의 소비자 확정 QMS 발행 6종에 대한 Wave 4 초안이다. 중앙 Catalog와 MES·WMS·ERP·CRM 코드는 변경하지 않는다. 모든 요청은 CloudEvents 1.0 JSON Envelope이며 data 구조는 `qms-event-proposals.yaml`의 해당 Event Payload를 그대로 따른다.

| 항목 | 초안 |
|---|---|
| 인증 | OIDC 서비스 주체와 도메인별 producer 역할을 검증한다. 수신 엔드포인트는 업무 사용자 인증 우회를 허용하지 않는다. |
| 멱등 키 | CloudEvent `id`와 `type`, `payloadHash`를 Inbox에 보존한다. 같은 키·같은 hash는 200 중복 성공, 같은 키·다른 hash는 409이다. HTTP `Idempotency-Key`는 내부 Event 전달에 사용하지 않는다. |
| 응답 | 신규 Inbox 영속 및 비동기 Projection 접수는 202, 중복은 200, 형식 오류는 400, 인증·권한 오류는 401·403, Event ID 충돌은 409, `targetSystem`·`targetReference` 불일치 등 업무 거부는 422다. |
| 재시도 | producer Outbox는 5xx·네트워크 오류만 재시도한다. 4xx는 재시도하지 않고 DLQ 또는 운영 조치로 남긴다. |

## 소비자 확정 6종과 제안 경로

| Event | 소비자와 제안 수신 경로 | data 필수 필드 | 수신 책임 |
|---|---|---|---|
| `com.ax.qms.inspection-specification.activated.v1` | MES `POST /api/internal/events/qms-inspection-specification-activated`, WMS `POST /api/v1/internal/events/qms-inspection-specification-activated` | `specificationId`, `specificationCode`, `revision`, `inspectionType`, `effectiveFrom`, `companyCode` | 검사 유형과 유효기간에 맞는 실행 Projection만 갱신한다. QMS 검사기준 원본을 복제·변경하지 않는다. |
| `com.ax.qms.inspection.completed.v1` | MES `POST /api/internal/events/qms-inspection-completed`, WMS `POST /api/v1/internal/events/qms-inspection-completed` | `inspectionLotId`, `inspectionType`, `productId`, `decision`, `completedAt`, `sourceReference`, `companyCode` | 품질 판정 상태를 실행 Projection에 반영한다. 재고 이동이나 생산실적을 직접 변경하지 않는다. |
| `com.ax.qms.disposition.decided.v1` | MES `POST /api/internal/events/qms-disposition-decided`, WMS `POST /api/v1/internal/events/qms-disposition-decided`, ERP `POST /api/v1/internal/events/qms-disposition-decided` | `nonconformanceId`, `disposition`, `targetSystem`, `targetReference`, `decidedAt`, `decidedBy`, `companyCode` | `targetSystem`이 자기 도메인일 때만 실행 준비 Projection을 만든다. 실제 실행 결과는 각 실행 도메인의 완료 Event로 QMS에 회신한다. |
| `com.ax.qms.quality-hold.requested.v1` | MES `POST /api/internal/events/qms-quality-hold-requested`, WMS `POST /api/v1/internal/events/qms-quality-hold-requested` | `requestId`, `nonconformanceId`, `targetSystem`, `targetReference`, `reason`, `requestedAt`, `companyCode` | 대상이 자기 도메인일 때 Hold 실행 요청을 1회 접수한다. 요청 수락은 Hold 완료와 같지 않다. |
| `com.ax.qms.quality-release.requested.v1` | MES `POST /api/internal/events/qms-quality-release-requested`, WMS `POST /api/v1/internal/events/qms-quality-release-requested` | `requestId`, `nonconformanceId`, `targetSystem`, `targetReference`, `releaseBasis`, `requestedAt`, `companyCode` | 대상이 자기 도메인일 때 기존 Hold 해제 요청을 1회 접수한다. 요청 수락은 Release 완료와 같지 않다. |
| `com.ax.qms.capa.completed.v1` | CRM `POST /api/v1/internal/events` | `capaId`, `sourceReference`, `effectivenessResult`, `completedAt`, `completedBy`, `companyCode` | CRM Claim 또는 Customer 360 Timeline에 완료 사실만 표시한다. CAPA 원본과 고객 Claim 상태를 직접 변경하지 않는다. |

## 승인 경계

- 위 경로는 초안이다. 각 수신 Owner가 기존 global prefix와 Controller 명칭을 대조해 확정해야 한다.
- `targetSystem`이 수신 도메인과 다르면 202으로 수락하지 않고 422로 거부한다. 이 규칙이 같은 Event의 다중 소비자 중복 실행을 막는다.
- 아카이브는 이 표의 소비자가 아니다. P-B9에 따라 Archive 수신 여부는 D1·D2·D3 등급이나 소비자 확정 수에 영향을 주지 않는다.
