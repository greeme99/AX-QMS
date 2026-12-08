# QMS BI 대시보드 정의 (P11, DEC-QMS-WEB-037)

BI 도구(Metabase 등)는 회사별 로그인 롤 `qms_ro_<회사>`로 접속해 `qms_bi` 뷰만 읽는다. 회사 격리는 뷰가 `session_user`로 하므로 질의에 회사 조건을 쓰지 않는다. 원본 `qms` 테이블·`qms_bi.role_company`는 읽을 수 없다.
뷰·롤 SQL과 적용: `AX-Platform/platform/apps/qms/bi/`(`qms-bi.sql`, `apply-bi.mjs`, `README.md`). 월(`month`)은 Asia/Seoul 기준 달의 1일.

## 뷰 요약

| 뷰 | 한 행 | 주요 컬럼 |
|---|---|---|
| `v_inspection_results` | 검사 Lot | lot_id, month, created_date, inspection_type, product_id, supplier_code, work_center, specification_code, status, decision, quantity, has_nonconformance |
| `v_nonconformances` | NCR | ncr_id, month, created_date, source_type, severity, status, execution_status, disposition, defect_codes(배열), defect_location, quantity, inspection_lot_id, capa_id |
| `v_capas` | CAPA | capa_id, month, due_date, status, effectiveness_result, closed_date, is_overdue, closed_on_time, actions_total/completed/overdue |
| `v_complaints` | 고객 불만 | complaint_id, month, received_date, customer_code, product_id, defect_codes, quantity, severity, status, closed_date, is_child, has_nonconformance |
| `v_supplier_quality` | 수입검사 Lot(`LOT`) 또는 SCAR(`SCAR`) | record_type, month, supplier_code, product_id, status, decision, received_qty, nonconforming_qty, due_date, first_responded_date, closed_date, responded_on_time, is_overdue |
| `v_quality_actions` | 통합 조치 | action_id, month, source_type, status, due_date, completed_date, is_overdue, completed_on_time |

제품 code·이름 스냅샷은 QMS가 저장하지 않으므로(PLM id만 보관) 뷰에는 `product_id`만 있다. 제품명 표시는 BI에서 PLM 제품 표를 별도 데이터 소스로 조인(B-PC 이후)하거나 id 그대로 쓴다.

공통 필터(대시보드 변수): `기간` = `month` 범위, 필요 시 `product_id`·`supplier_code`·`severity`. Metabase 문법으로 `[[AND month >= {{from_month}}]] [[AND month <= {{to_month}}]]`를 질의 끝에 붙인다.

## D1. 품질 월보
카드 6개를 한 화면에 둔다(아래 D2~D6 질의의 요약 카드). 기본 기간 최근 12개월. 이 문서의 D2~D6을 월보 순서로 배치한다.

## D2. 검사 합격률 추이
차트: 꺾은선(x=month, y=pass_rate, 계열=inspection_type), 보조 막대 judged. 필터: 기간, inspection_type, product_id, work_center.
```sql
SELECT month, inspection_type,
       count(*) FILTER (WHERE decision = 'PASS')::numeric / NULLIF(count(*), 0) AS pass_rate,
       count(*) AS judged
FROM qms_bi.v_inspection_results
WHERE decision <> 'PENDING'
  [[AND month >= {{from_month}}]] [[AND month <= {{to_month}}]]
GROUP BY month, inspection_type
ORDER BY month, inspection_type;
```
합격률 = PASS / (PASS+FAIL+CONDITIONAL_ACCEPT). 조건부 합격은 합격으로 세지 않는다.

## D3. NCR 불량 코드 Pareto
차트: 막대(건수, 내림차순) + 누적 % 선. 필터: 기간, severity, source_type.
```sql
WITH t AS (
  SELECT code, count(*) AS cnt
  FROM qms_bi.v_nonconformances, unnest(defect_codes) AS code
  WHERE true [[AND month >= {{from_month}}]] [[AND month <= {{to_month}}]] [[AND severity = {{severity}}]]
  GROUP BY code)
SELECT code, cnt, round(100.0 * sum(cnt) OVER (ORDER BY cnt DESC, code) / sum(cnt) OVER (), 1) AS cum_pct
FROM t ORDER BY cnt DESC, code;
```
NCR 한 건에 불량 코드가 여럿이면 코드마다 1건씩 센다(수량 합산은 이중 계산이 되므로 건수만).
보조(처분 분포): `SELECT disposition, count(*) FROM qms_bi.v_nonconformances WHERE disposition IS NOT NULL GROUP BY 1;` 차트 도넛.

## D4. CAPA 기한 준수율
차트: 숫자 카드(준수율) + 월별 막대(종결 건수 중 기한 내/초과). 필터: 기간(생성 월), status.
```sql
SELECT month,
       count(*) FILTER (WHERE closed_on_time) AS closed_on_time,
       count(*) FILTER (WHERE status = 'CLOSED' AND NOT closed_on_time) AS closed_late,
       count(*) FILTER (WHERE is_overdue) AS open_overdue,
       round(100.0 * count(*) FILTER (WHERE closed_on_time) / NULLIF(count(*) FILTER (WHERE status = 'CLOSED'), 0), 1) AS on_time_pct
FROM qms_bi.v_capas
WHERE true [[AND month >= {{from_month}}]] [[AND month <= {{to_month}}]]
GROUP BY month ORDER BY month;
```
종결일은 종결 CAPA의 마지막 변경일(updated_at)로 근사한다(종결 전용 컬럼 없음).

## D5. 고객 불만 건수
차트: 월별 누적 막대(severity별), 표(customer_code 상위 10). 필터: 기간, customer_code, severity, status. 묶인 하위 불만은 제외(`is_child = false`).
```sql
SELECT month, severity, count(*) AS complaints
FROM qms_bi.v_complaints
WHERE NOT is_child [[AND month >= {{from_month}}]] [[AND month <= {{to_month}}]] [[AND customer_code = {{customer_code}}]]
GROUP BY month, severity ORDER BY month, severity;
```

## D6. 협력사 PPM·SCAR와 조치 기한 초과
### D6a. 협력사 PPM·SCAR (평가표 규칙 복제)
차트: 표(PPM 내림차순, 등급 색 표시) + 상위 10 PPM 막대. 필터: 기간(`month`), supplier_code.
등급: A = PPM ≤ 500 이고 (SCAR 종결률 ≥ 90% 또는 SCAR 없음), C = PPM > 5000 또는 기한 내 응답률 < 50%, 그 외 B, 수입 수량이 없으면 판정 안 함(앱 `complaint.policy.ts`와 동일 임계값, 앱 변경 시 같이 고친다).
```sql
WITH lot AS (
  SELECT supplier_code, sum(received_qty) AS received, sum(coalesce(nonconforming_qty, 0)) AS nc,
         count(*) AS lots, count(*) FILTER (WHERE decision = 'FAIL') AS rejected
  FROM qms_bi.v_supplier_quality WHERE record_type = 'LOT'
    [[AND month >= {{from_month}}]] [[AND month <= {{to_month}}]]
  GROUP BY supplier_code),
scar AS (
  SELECT supplier_code, count(*) AS issued,
         count(*) FILTER (WHERE first_responded_date IS NOT NULL OR due_date < current_date) AS due_n,
         count(*) FILTER (WHERE responded_on_time) AS on_time,
         count(*) FILTER (WHERE status = 'CLOSED') AS closed
  FROM qms_bi.v_supplier_quality WHERE record_type = 'SCAR'
    [[AND month >= {{from_month}}]] [[AND month <= {{to_month}}]]
  GROUP BY supplier_code),
j AS (
  SELECT coalesce(l.supplier_code, s.supplier_code) AS supplier_code,
         l.received, l.lots, l.rejected, s.issued, s.on_time, s.closed,
         round(l.nc / NULLIF(l.received, 0) * 1000000, 1) AS ppm,
         s.on_time::numeric / NULLIF(s.due_n, 0) AS on_time_rate,
         s.closed::numeric / NULLIF(s.issued, 0) AS closure_rate
  FROM lot l FULL JOIN scar s ON s.supplier_code = l.supplier_code)
SELECT supplier_code, ppm, lots, rejected, issued AS scars, round(100 * on_time_rate, 1) AS scar_on_time_pct, round(100 * closure_rate, 1) AS scar_closed_pct,
       CASE WHEN ppm IS NULL THEN NULL
            WHEN ppm > 5000 OR on_time_rate < 0.5 THEN 'C'
            WHEN ppm <= 500 AND (closure_rate IS NULL OR closure_rate >= 0.9) THEN 'A'
            ELSE 'B' END AS grade
FROM j [[WHERE supplier_code = {{supplier_code}}]] ORDER BY ppm DESC NULLS LAST, supplier_code;
```
### D6b. 조치 기한 초과
차트: 숫자 카드(초과 건수) + 출처별 막대 + 월별 선(초과 건수). 필터: source_type, 기간(due_date).
```sql
SELECT source_type, count(*) AS overdue
FROM qms_bi.v_quality_actions
WHERE is_overdue [[AND due_date >= {{from_date}}]] [[AND due_date <= {{to_date}}]]
GROUP BY source_type ORDER BY overdue DESC;
```
CAPA 조치(CapaAction)는 통합 조치와 별도로 `v_capas.actions_overdue`(CAPA별 기한 초과 조치 수)로 본다: `SELECT sum(actions_overdue) FROM qms_bi.v_capas;`.
조치 준수율: `SELECT month, round(100.0 * count(*) FILTER (WHERE completed_on_time) / NULLIF(count(completed_date), 0), 1) FROM qms_bi.v_quality_actions GROUP BY 1 ORDER BY 1;`

## Metabase 설치·연결 (B-PC, H-06 — A-PC에서는 하지 않음)
1. Metabase(JAR 또는 Docker)를 B-PC에 설치하고 앱 DB는 QMS DB와 분리한다.
2. 데이터베이스 추가: PostgreSQL, 호스트·포트·DB는 QMS DB, 사용자 `qms_ro_<회사>`, 비밀번호는 `apply-bi.mjs` 적용 시 env로 정한 값(저장소·문서에 기록 금지). 회사마다 연결을 따로 만든다(회사 격리는 롤 단위).
3. 연결 고급 옵션에서 스키마를 `qms_bi`만 동기화하도록 포함 목록을 지정한다. 이 문서의 SQL을 네이티브 질의로 저장하고 변수(`from_month` 등)를 필터 위젯에 연결한다.
4. 회사별 컬렉션 권한을 분리해 타사 연결을 쓸 수 없게 한다. 임베드·공개 링크는 쓰지 않는다.
