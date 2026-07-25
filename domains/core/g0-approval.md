# AX-QMS G0 승인 체크리스트

사용자는 2026-07-18 DEC-QMS-001~013 권고안을 일괄 승인하고 G0 진행·종료 권한을 부여했다. Claude 주 책임자와 EA Board 추인은 후속 Governance Gate로 이월한다.

| Decision ID | 승인 항목 | 권고안 | 상태 |
|---|---|---|---|
| DEC-QMS-001 | 배포 위치와 스키마 | `AX-Platform/platform/apps/qms`, PostgreSQL `qms` | 사용자 승인 기준선 |
| DEC-QMS-002 | 검사 원본 소유권 | 검사기준·Lot·측정·판정은 QMS 원본, MES·WMS UI는 QMS API 입력 채널 | 사용자 승인 기준선 |
| DEC-QMS-003 | 처분과 실행 경계 | QMS가 품질 처분 결정, MES·WMS·ERP가 소유 실행 후 결과 Event 회신 | 사용자 승인 기준선 |
| DEC-QMS-004 | CRM Claim 경계 | CRM이 접수·고객접점 원본, QMS가 품질 조사·NCR·CAPA 원본 | 사용자 승인 기준선 |
| DEC-QMS-005 | 1차 MVP | 검사기준·검사·NCR·처분·CAPA·8D, SPC/SQC·공급사 평가 고도화는 후속 | 사용자 승인 기준선 |
| DEC-QMS-006 | 배포 구조 | 단일 모듈러 모놀리스, 초기 Microservice 분리 금지 | 사용자 승인 기준선 |
| DEC-QMS-007 | Aggregate·상태전이 | Specification·InspectionLot·Nonconformance·CAPA와 후보 상태전이 | 사용자 승인 기준선 |
| DEC-QMS-008 | 직무분리 | 작성·검토·승인·효과성 검토 분리, 자기 승인 금지 | 사용자 승인 기준선 |
| DEC-QMS-009 | 측정 정정 | 원기록 append-only, 정정 기록이 원 Measurement와 사유 참조 | 사용자 승인 기준선 |
| DEC-QMS-010 | 실행 요청 Event | Hold·Release·Rework 요청과 실행 완료를 별도 Event로 구분 | 사용자 승인 기준선 |
| DEC-QMS-011 | 현행 전환 | ERP·MES 품질 데이터 Shadow·Dry Run·Reconciliation 후 Cutover, Dual Write 금지 | 사용자 승인 기준선 |
| DEC-QMS-012 | Event 등록 | 신규 `com.ax.qms.*` Event는 Platform Team이 중앙 Catalog에 등록 | 사용자 승인 기준선 |
| DEC-QMS-013 | 실행 완료 회신 | WMS 품질처분·MES 재작업·ERP 공급사반품 완료 Event를 Platform Team 계약으로 신규 등록 | 사용자 승인 기준선 |

## G0 승인 조건

- [x] DEC-QMS-001~013 사용자 승인.
- [x] DEC-QMS-001~013 Claude 주 책임자·EA Board 추인을 후속 Gate로 명시적 이월.
- [x] 상태전이·역할·직무분리·특채 권한을 사용자 승인 기준선으로 확정.
- [x] OpenAPI 3.1과 Event 계약 후보 정적 검증 통과.
- [x] 데이터 소유권 위반, 외부 FK, 직접 JOIN, Dual Write 없음 확인.
- [x] E2E-QMS-001~010 사용자 승인.
- [x] 현행 ERP·MES 품질 기능의 전환 원칙 사용자 승인.
- [x] G1 공통 골격의 범위와 구현 착수 승인. 사용자 착수 승인 및 06 ADR-019 비준.

G0는 User-Authorized Pass로 종료한다. 별도 G1 착수 승인 전 `AX-Platform/platform/apps/qms`를 생성하지 않으며 중앙 Event Catalog와 다른 시스템은 직접 수정하지 않는다.
