# AX-QMS G0 계약 검증 증적

## 범위

- `contracts/openapi.yaml`
- `contracts/qms-event-proposals.yaml`
- `g0-domain-design.md`
- `e2e-scenarios.md`
- `g0-approval.md`

## 정적 검증 결과

| 검증 | 결과 |
|---|---|
| YAML 파싱 | 2개 계약 파일 통과 |
| OpenAPI 버전 | 3.1.0 통과 |
| Operation | 32개, operationId 중복 없음 |
| 쓰기 Operation | 23개 전체 Idempotency-Key 적용 |
| 상태변경 동시성 | `{id}` 기반 쓰기 전체 If-Match-Version 적용 |
| Path Parameter | 모든 템플릿 변수가 required path parameter로 선언됨 |
| 오류 계약 | 모든 Operation에 RFC 9457 기본 응답 적용 |
| 내부 Reference | 40개 전부 해석됨 |
| Schema 조합 | 응답 `allOf`가 `additionalProperties: false` 요청 스키마를 참조하지 않음 |
| JSON Schema 컴파일 | 워크스페이스 기존 Ajv 2020으로 Component Schema 32개 통과 |
| JSON Schema 예제 | Draft CAPA·측정·정정·조건부 승인·처분·응답 필수값의 긍정·부정 9건 통과 |
| Event 후보 | `com.ax.qms.*.v1` 8종, 중복 없음 |
| 소비 Event | 중앙 등록 6종, PLM Proposal 1종, CRM Future Proposal 1종, 실행 완료 필수 Proposal 3종을 상태별 구분 |
| 실행 완료 회신 | WMS·MES·ERP 3종에 requestId·상태·회사 경계 최소 Payload 정의 |
| Event 신뢰성 | at-least-once, Transactional Outbox, Event ID 멱등성, Retry·DLQ·Ordering 명시 |
| E2E | E2E-QMS-001~010 10종 존재 |
| 구현 차단 | `AX-Platform/platform/apps/qms` 미생성 |
| Learning Loop | 프로젝트 구조 검증 통과 |

## 검증 방식

로컬 Ruby 2.6 기본 YAML 파서와 객체 순회를 사용했다. 검증기는 다음을 실패 조건으로 검사했다.

- OpenAPI 3.1.0이 아니거나 operationId가 없거나 중복됨.
- 쓰기 API의 Idempotency-Key 또는 상태변경 API의 If-Match-Version 누락.
- Path Template 변수의 required Parameter 누락.
- RFC 9457 기본 응답 또는 내부 `$ref` 누락.
- QMS Event 명명, required Payload, `companyCode`, Outbox·멱등성 누락.
- E2E 번호 중복·누락, G0 승인 전 제품 코드 생성.

검증기 작성 과정의 Ruby 2.6 호환 문제는 `Date` 명시 로드와 `map.compact` 사용으로 수정했다. 최종 성공 결과만 완료 증적으로 사용한다.

## 의미 검토 보강

- 검사기준 Review 증적, NCR 원인분석, CAPA 제출, CAPA Action 완료 경로를 추가해 후보 상태전이를 완결했다.
- 입력 스키마의 알 수 없는 필드 차단과 응답 메타데이터가 충돌하지 않도록 공통 Fields와 요청·응답 Wrapper를 분리했다.
- 공통 Fields 분리 후 응답 업무 필수 필드가 누락되지 않도록 응답별 required를 명시하고 부정 예제로 검증했다.
- Hold·Release는 QMS의 실행 요청이며 MES·WMS의 실행 완료와 다른 Event임을 명시했다.
- 기존 중앙 Catalog Event와 미등록 PLM·CRM 후보를 같은 확정 수준으로 취급하지 않았다.

## 비간섭 확인

- Claude 소유 `CLAUDE.md`, `.claude/`, `agents/`를 변경하지 않았다.
- `AX-Platform/platform/packages`와 다른 시스템을 변경하지 않았다.
- `AX-Platform/platform/apps/qms`를 생성하지 않았다.
- 산출물은 `AX-QMS/domains/core`의 Proposal 문서와 계약으로 제한했다.
