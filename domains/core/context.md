# DOMAIN CONTEXT (core)

이 파일은 Planner/Executor/Evaluator가 공통으로 참조하는 AX-QMS 기준선이다. G0는 Claude 주 책임자와 EA Board가 06 ADR-019로 비준했고, 사용자 승인 범위의 G1·G2 Backend가 구현됐다.

## 프로젝트 상태

AX-QMS는 Tier 3 Platform-Native 시스템이며 P3 Product·Quality·Customer 통합 단계의 대상이다. `AX-Platform/platform/apps/qms`에 G1 공통 골격과 G2 Quality-to-Resolution Backend가 구현돼 있다. Web·실 Adapter·Pilot Gate는 Wave 1 완료 증적 전까지 동결한다.

## 도메인 목표

검사기준, 품질 판정, 부적합, 처분, CAPA의 단일 원본을 관리하고 PLM·MES·WMS·ERP·SCM·CRM이 승인된 API와 Event로 동일한 품질 상태를 소비하게 한다. 목표 End-to-End Process는 Quality-to-Resolution이다.

## 범위 후보

### 포함

- 제품·공정·입고·출하 관점의 버전된 검사기준과 샘플링 규칙.
- 검사 Lot, 측정결과, 합격·불합격 품질 판정과 증적.
- 부적합 보고서(NCR), 격리·선별·재작업·특채·폐기 처분 결정.
- 원인분석, 시정·예방조치(CAPA), 효과성 검증과 8D 보고서.
- 공급사·공정·고객 품질 이슈의 공통 Case 연결과 추적성.
- PLM Product Revision, MES 생산실적, WMS Lot·Serial, ERP Partner·구매·회계, CRM Claim의 외부 식별자 참조.

### 제외 및 비간섭 경계

- PLM의 Product·Revision·EBOM·ECO·도면 원본 생성 또는 변경.
- MES의 Work Order·Operation·생산실적·MBOM·Routing·설비·재작업 실행 원본 변경.
- WMS의 실물재고·Location·입출고·Lot·Serial 원본 변경.
- ERP의 거래처·발주·수주·원가·회계전표 원본 변경.
- CRM의 고객 접점·서비스 요청·Claim 접수 원본 변경.
- SCM의 공급계획 원본과 EIS의 전사 KPI 정의·집계 원본 변경.
- 다른 도메인 DB Foreign Key, 직접 JOIN, Dual Write.
- `AX-Platform/platform/packages` 직접 수정.

## 소유권 후보

| 업무 데이터 | 원본 Owner | QMS 역할 |
|---|---|---|
| 검사기준·샘플링·판정규칙 | QMS | 원본 관리 |
| 검사 Lot·측정결과·품질 판정 | QMS | 원본 관리. 현장 입력은 MES·WMS UI 또는 QMS UI가 QMS API를 호출 |
| NCR·처분·CAPA·8D | QMS | 원본 관리 |
| Product·Revision·EBOM·ECO | PLM | Released Baseline 소비 |
| Work Order·Operation·생산실적·재작업 실행 | MES | 상관 ID와 실행 결과 소비 |
| 실물재고·Lot·Serial·Hold 실행 | WMS | 상관 ID를 참조하고 품질 처분 실행 결과 소비 |
| Partner·PO·SO·원가·회계 | ERP | 참조하고 품질 결과 제공 |
| 고객 Claim 접수·고객 접점 | CRM | Claim을 소비해 품질 Case와 연결 |
| 전사 KPI 정의·집계 | EIS/Data Platform | 품질 Event 제공, 운영 지표만 파생 표출 |

## 핵심 불변식 후보

- 승인된 검사기준은 직접 수정하지 않고 새 Revision으로 대체한다.
- 측정 원본과 판정 이력은 append-only로 보존하고 정정은 원기록을 참조하는 새 기록으로 남긴다.
- 검사 판정과 재고·생산 실행은 분리한다. QMS는 품질 처분을 결정하고 WMS·MES는 승인된 요청을 실행한다.
- NCR 요청자, 처분 승인자, CAPA 효과성 검토자는 승인된 직무분리 정책을 따른다.
- CAPA는 원인분석·조치 증적·효과성 검증 없이 종료할 수 없다.
- 외부 도메인 식별자는 값으로만 보존하며 QMS DB에서 외부 FK를 만들지 않는다.
- 모든 쓰기 API는 Idempotency-Key를 지원하고 상태변경은 감사로그와 Transactional Outbox를 같은 트랜잭션에 기록한다.
- Event 소비는 Event ID로 멱등 처리하고 원본 Event와 상관관계를 보존한다.

## 배치 후보

- 설계·계약·승인·증적은 `AX-QMS/domains/core`에 둔다.
- 제품 코드는 G0 승인 후 `AX-Platform/platform/apps/qms`에 둔다.
- PostgreSQL 논리 스키마는 `qms`를 사용한다.
- 중앙 Event Catalog 변경은 Platform Team 요청사항으로 전달한다.

## 성공 지표

- Quality-to-Resolution 시나리오가 검사기준부터 NCR·처분·CAPA 효과성 검증까지 끊김 없이 추적된다.
- MES·WMS·ERP·CRM의 원본 소유권을 침해하지 않고 API·Event로만 연계된다.
- Product Revision, Work Order, Partner, Lot·Serial, Claim까지 품질 이력의 상관관계가 조회된다.
- 모든 품질 판정·승인·정정에 사용자·시각·근거·이전 상태가 감사 증적으로 남는다.
- Gate 6에서 계약, 보안, 멱등성, 추적성, 운영 준비와 E2E 시나리오가 검증된다.

## G0 승인 필요 항목

1. 검사 Lot·측정결과·품질 판정을 QMS 원본으로 하고 MES·WMS 화면은 QMS API 입력 채널로 사용할지 확정한다.
2. QMS 처분 결정과 MES 재작업·WMS Hold·폐기 실행의 책임 경계를 확정한다.
3. 고객 Claim은 CRM 접수 원본, 품질 조사·NCR·CAPA는 QMS 원본으로 분리할지 확정한다.
4. 1차 MVP를 검사기준·검사·NCR·처분·CAPA·8D로 확정하고 SPC/SQC·공급사 품질평가는 후속으로 둘지 확정한다.
5. 상태전이, 역할, 직무분리, 특채 승인권과 CAPA 효과성 검토자를 업무 워크숍에서 확정한다.
