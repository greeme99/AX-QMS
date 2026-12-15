# AX-QMS

AX-QMS는 전자제조기업의 수입·공정·출하 검사, 부적합/CAPA, 불량·검사특성 코드 SSOT 및 고객 클레임 연계를 담당하는 품질관리(QMS) 모듈이다.

## 구성 및 연동

| 항목 | 구성 |
|---|---|
| Domain / Docs | `domains/core/`, `docs/progress-report/`, `index.html` (QMS 화면 프로토타입 및 진척 현황) |
| Backend API | `AX-Platform/platform/apps/qms` (`:4070`, PostgreSQL `axedp.qms`) |
| Frontend Web | `AX-Platform/platform/apps/qms-web` (`:3004`) |
| Master Sync | MDM 품목·거래처 수신, QMS → MES(G10) 불량코드(`defect_catalog_items`)·검사특성(`characteristic_catalog_items`) SSOT 동기화 |
| Cross-Domain | CRM 고객 클레임(`crm.customer-claim.referred.v1`) 수신 및 QMS CAPA/클레임 상태 회신 |

## 실행

전사 통합 환경에서는 루트 `start-wsl-all.sh`를 통해 API(`:4070`)와 Web(`:3004`)이 기동되며, 정적 진척 현황은 `index.html` 또는 `AX-QMS 개발 진척현황.html`에서 확인할 수 있다.
