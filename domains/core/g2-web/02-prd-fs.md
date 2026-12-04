# AX-QMS 포탈 Web — 기능 명세서 (PRD / FS)

문서 버전 0.1.0-draft · 2026-09-10 · 상위 문서 `01-srs.md`. 모든 상태전이·판정·SoD 규칙은 서버(G2 Backend)가 최종 판정하며 화면은 이를 안내·전달만 한다.

## 공통 규칙 (FS-COM)

| ID | 규칙 |
|---|---|
| FS-COM-01 | 모든 쓰기 요청에 UUID Idempotency-Key를 생성해 전달한다. 네트워크 재시도는 같은 Key를 재사용한다 |
| FS-COM-02 | 상세 화면은 응답의 version을 보관하고 상태변경 요청에 If-Match-Version으로 전달한다. 409 수신 시 "다른 사용자가 변경했습니다. 새로고침 후 다시 시도" 안내와 재조회 버튼을 제공한다 |
| FS-COM-03 | RFC 9457 응답의 title·detail을 오류 배너로 표시한다. 403은 "권한 또는 직무분리 위반", 422는 필드 단위 안내로 매핑한다 |
| FS-COM-04 | 무토큰·만료 토큰의 401은 로그인(토큰 입력/갱신) 화면으로 유도한다. 토큰은 sessionStorage 상당의 브라우저 세션에만 보관한다 |
| FS-COM-05 | 상태 뱃지는 서버 상태 문자열을 그대로 근거로 하며 화면에서 상태를 추론·선반영하지 않는다 |
| FS-COM-06 | 모든 목록은 서버 페이지네이션·상태 필터·기간 필터를 지원한다 |
| FS-COM-07 | 화면에 표시되는 모든 외부 참조는 `sourceSystem/referenceType/referenceId` 값 표시이며 링크로 외부 시스템을 조작하지 않는다 |

## F1. 검사기준 Workbench (기존 유지·보완)

- F1-1 목록. 상태·검사유형·적용범위 필터. ACTIVE 기준의 유효기간 표시.
- F1-2 생성·제출(Engineer), 검토(Reviewer), 활성(Approver) — 기존 구현 유지. 활성 버튼은 검토자가 기록된 기준에만 표시(기존 규칙).
- F1-3 예외. 작성자 본인의 검토 시도는 서버 403을 그대로 안내한다(우회 버튼 제공 금지).

## F2. 검사 실행 (Inspection Lot)

### F2-1 검사 Queue·목록

- READY·IN_PROGRESS Lot을 검사유형·대상별로 조회. PLANNED는 "참조 해석 대기" 뱃지로 구분하고 수동 READY 전이 버튼은 제공하지 않는다(G0 확정).

### F2-2 Lot 상세·검사 시작

- 기준 Snapshot(특성·규격·샘플링) 표시. 시작은 `qms:inspector` 권한 필요, 시작 후 Snapshot 고정 안내.

### F2-3 측정 등록

- 특성별 정량(Decimal 문자열)·정성 입력. 입력 즉시 규격(LSL·USL·허용값) 대비 시각 표시는 참고용이며 판정은 완료 시 서버가 계산한다.
- 필수 시료·특성 미측정 상태에서 완료 버튼 비활성 + 누락 목록 표시.

### F2-4 측정 정정

- 기존 Measurement는 수정·삭제 불가. "정정" 액션은 원 Measurement ID를 자동 참조하고 정정 사유를 필수 입력받아 새 기록을 생성한다. 상세에서 정정 계보(원기록 → 정정기록)를 체인으로 표시한다.

### F2-5 완료·판정

- 완료 요청 시 서버 자동 판정(PASS·FAIL·CONDITIONAL_ACCEPT)을 결과 화면에 표시. 판정 변경 UI는 존재하지 않는다.
- FAIL이면 원자 생성된 NCR 링크를 즉시 표시. CONDITIONAL_ACCEPT는 승인된 예외·특채 근거를 함께 표시.

### 예외 처리

| 상황 | 동작 |
|---|---|
| 필수 측정 누락 완료 시도 | 서버 422 → 누락 특성 필드 안내 |
| 비검사원 측정 등록 | 403 안내 |
| 완료된 Lot 측정 시도 | 409/422 안내와 읽기 전용 전환 |

## F3. 부적합 (NCR)

### F3-1 NCR Queue·목록

- 상태(OPEN~CLOSED)·심각도·발생원 필터. 중대 부적합은 강조 표시.

### F3-2 등록·Containment

- 등록(Engineer)은 발생원·대상·심각도·증적 필수. 중대 부적합 상세에는 Containment 결정 전 처분 단계 진입 불가 안내와 Containment 기록 폼 제공.

### F3-3 원인분석·처분

- 원인분석 기록 후 처분 요청 가능. 처분 유형(USE_AS_IS·REWORK·REPAIR·RETURN_TO_VENDOR·SCRAP·SORT)과 실행 시스템·대상 Reference(`targetSystem`·`targetReference`) 필수.
- USE_AS_IS·특채는 특채 권한자 승인과 사유 입력을 요구(서버 정책 그대로 안내).
- 처분 승인은 `qms:approver`. 요청자와 승인자 분리는 서버 SoD가 판정.

### F3-4 실행 상태·종결

- 처분별 실행 요청 상태(요청됨 → 완료 회신)를 타임라인으로 표시. 완료 회신은 현재 Mock이므로 "개발 데이터" 배지 병기(DEC-QMS-WEB-005).
- 연결 실행 미완료 시 종결 버튼 비활성 + 사유 표시(불변식).

## F4. CAPA · 8D

- F4-1 목록·Queue. 상태·출처(NCR·Claim·Finding·Trend)·기한 임박 필터.
- F4-2 작성(Draft). 출처·담당·기한 필수. Draft 상태에서 원인분석·효과성 기준·Action PATCH 보완 가능.
- F4-3 검토 제출. 원인분석·효과성 기준 없으면 서버 422 → 사전 체크리스트 UI로 안내.
- F4-4 승인·시작. 승인(Approver) 후 `startCapa`로 실행 책임자·기한 확인 → IN_PROGRESS.
- F4-5 Action 관리. Action별 담당·기한·완료 증적 기록. Action 완료자와 효과성 검토자 분리는 서버 판정.
- F4-6 효과성 검토·종결. `qms:effectiveness-reviewer`가 기준·관찰기간·검증 결과 기록. 실패 시 재개 또는 후속 CAPA 연결 필수 흐름 제공. 8D 보고서 뷰(D1~D8 매핑)를 인쇄용으로 제공.

## F5. 작업 Queue (My Work)

- 로그인 토큰의 역할 클레임 기준 탭 구성. inspector=검사 대기, reviewer=검토 대기, approver=승인 대기(기준·처분·CAPA), effectiveness-reviewer=효과성 검토 대기.
- 각 항목은 해당 상세 화면으로 직행. 집계는 기존 목록 API 필터 조합(DEC-QMS-WEB-002).

## F6. 품질 현황 Board

- KPI 카드. ACTIVE 기준 수, 진행 중 검사, OPEN NCR(중대 구분), 진행 중 CAPA·기한 초과.
- 상태 분포·최근 30일 추이(클라이언트 집계). EIS KPI 원본을 정의하지 않으며 "QMS 운영 지표(파생)" 명시.

## F7. Traceability 조회

- Quality Case 기준으로 검사 Lot → 판정 → NCR → 처분·실행 회신 → CAPA → 효과성 검증을 그래프/타임라인으로 표시.
- 외부 상관키(PO·Partner·Work Order·Lot·Serial·Claim·Product Revision) 검색 진입 지원.

## F8. Audit 증빙

- F8-1 감사 이력 조회. 대상 Aggregate의 상태변경·승인·정정 이력(사용자·시각·근거·이전 상태) 표시.
- F8-2 증빙 팩. 선택한 Case의 기준 Snapshot·측정·정정 계보·판정·NCR·처분·CAPA·감사로그를 하나의 인쇄용 페이지로 구성(print CSS, DEC-QMS-WEB-004).
- F8-3 읽기 전용. 이 화면에서 어떤 쓰기도 발생하지 않는다.

## 역할 × 기능 매트릭스

| 기능 | inspector | engineer | reviewer | approver | eff-reviewer | viewer |
|---|---|---|---|---|---|---|
| 검사 시작·측정·완료 | W | – | – | – | – | R |
| 검사기준 작성·제출 | – | W | – | – | – | R |
| 검토(기준·NCR·CAPA) | – | – | W | – | – | R |
| 활성·처분·CAPA 승인 | – | – | – | W | – | R |
| CAPA 효과성 검토 | – | – | – | – | W | R |
| Queue·Board·Traceability·Audit | R | R | R | R | R | R |

W=쓰기, R=조회. 최종 권한 판정은 서버.

## Design Review 반영 (자체 검수 결과)

- 판정·SoD·불변식 로직을 화면에 복제하지 않는다. 화면 비활성화는 UX 보조이며 서버 오류 처리 경로를 항상 유지한다(비활성 우회 시에도 안전).
- Queue·Board를 위한 신규 서버 API를 만들지 않는다(YAGNI, DEC-QMS-WEB-002·003). 성능 한계가 실측되면 BFF를 별도 결정으로 상정한다.
- Mock 회신 표시에 배지를 강제해 Audit 증빙과 개발 데이터의 혼동을 차단한다.
