@echo off
REM AX-QMS 로컬 개발 기동기. (Mock)IdP 8081, QMS API 4070, 웹 3004를 각각 새 창으로 띄우고 준비되면 Chrome으로 웹앱을 연다. 운영 배포용 아님.
REM 이미 해당 포트가 떠 있으면 그 서버는 건너뛴다. 서버를 끄려면 각 창을 닫는다.
chcp 65001 >nul
setlocal

set "ROOT=%~dp0"
set "PLATFORM=%ROOT%..\AX-Platform\platform"
set "ENVFILE=%ROOT%.env.qms-dev"

REM --- 1. 로컬 설정(.env.qms-dev, git 제외 파일). 없으면 템플릿을 만들고 멈춘다 ---
if not exist "%ENVFILE%" (
  > "%ENVFILE%" echo # AX-QMS 로컬 개발 설정. 이 파일은 .gitignore^(.env.*^) 대상이라 커밋되지 않는다.
  >>"%ENVFILE%" echo # PostgreSQL 접속 정보를 실제 값으로 바꾼다. DB 이름은 qms, 스키마는 기동 시 prisma db push로 맞춘다.
  >>"%ENVFILE%" echo DATABASE_URL=postgresql://USER:PASSWORD@localhost:5432/qms
  >>"%ENVFILE%" echo # 1이면 개발용 Mock Keycloak^(8081^)을 띄운다. 실제 Keycloak을 8081에 띄웠다면 0.
  >>"%ENVFILE%" echo USE_MOCK_IDP=1
  >>"%ENVFILE%" echo # Mock IdP 사용 시 자동 로그인할 사용자^(greeme, qms.engineer, qms.inspector, qms.reviewer, qms.approver, qms.viewer^)
  >>"%ENVFILE%" echo LOGIN_USER=greeme
  >>"%ENVFILE%" echo DOCUMENT_STORAGE_DIR=%ROOT%.local\docstore
  echo [설정] %ENVFILE% 파일을 만들었습니다. DATABASE_URL을 실제 값으로 고친 뒤 다시 실행하세요.
  start "" notepad "%ENVFILE%"
  goto :end
)
for /f "usebackq eol=# tokens=1,* delims==" %%A in ("%ENVFILE%") do set "%%A=%%B"
if not defined DATABASE_URL goto :need_db
findstr /c:"USER:PASSWORD@" "%ENVFILE%" >nul && goto :need_db
if not defined USE_MOCK_IDP set "USE_MOCK_IDP=1"
if not defined LOGIN_USER set "LOGIN_USER=greeme"
if not defined DOCUMENT_STORAGE_DIR set "DOCUMENT_STORAGE_DIR=%ROOT%.local\docstore"
if not exist "%DOCUMENT_STORAGE_DIR%" mkdir "%DOCUMENT_STORAGE_DIR%"

REM --- 2. 도구 확인 ---
where node >nul 2>&1 || (echo [오류] Node.js가 PATH에 없습니다. & goto :fail)
where pnpm >nul 2>&1 || (echo [오류] pnpm이 PATH에 없습니다. npm i -g pnpm 후 다시 실행하세요. & goto :fail)
if not exist "%PLATFORM%\apps\qms\package.json" (echo [오류] %PLATFORM% 에서 QMS 앱을 찾지 못했습니다. & goto :fail)

set "AUTH_MODE=oidc"
set "OIDC_ISSUER=http://localhost:8081/realms/ax-enterprise"
set "OIDC_ALLOWED_AZP=ax-qms-web,ax-qms-api"

REM --- 3. IdP (8081) ---
call :listening 8081 && (echo [건너뜀] 8081 IdP가 이미 떠 있습니다.) || (
  if "%USE_MOCK_IDP%"=="1" (
    echo [기동] Mock Keycloak 8081
    start "AX-QMS Mock IdP :8081" /d "%PLATFORM%\apps\qms" cmd /k node tests\e2e\mock-keycloak.mjs
  ) else (
    echo [경고] 8081에 Keycloak이 없습니다. 로그인이 실패할 수 있습니다.
  )
)

REM --- 4. QMS API (4070): 스키마 동기화(데이터 손실 변경은 Prisma가 거부) → 빌드 → 기동 ---
call :listening 4070 && (echo [건너뜀] 4070 API가 이미 떠 있습니다.) || (
  echo [준비] DB 스키마 동기화
  pushd "%PLATFORM%\apps\qms"
  call pnpm exec prisma db push --skip-generate || (popd & echo [오류] 스키마 동기화 실패. DATABASE_URL과 DB 상태를 확인하세요. & goto :fail)
  echo [준비] API 빌드
  call pnpm build || (popd & echo [오류] API 빌드 실패 & goto :fail)
  popd
  echo [기동] QMS API 4070
  start "AX-QMS API :4070" /d "%PLATFORM%\apps\qms" cmd /k "set PORT=4070&& node dist\main.js"
)

REM --- 5. 웹 (3004, next dev) ---
call :listening 3004 && (echo [건너뜀] 3004 웹이 이미 떠 있습니다.) || (
  echo [기동] QMS 웹 3004
  start "AX-QMS Web :3004" /d "%PLATFORM%\apps\qms-web" cmd /k pnpm dev
)

REM --- 6. 준비 대기 후 Chrome 열기 ---
call :wait "http://localhost:4070/api/v1/health" API || goto :fail
call :wait "http://localhost:3004/" 웹 || goto :fail
if "%USE_MOCK_IDP%"=="1" (
  set "URL=http://localhost:8081/__set-session?user=%LOGIN_USER%&next=http%%3A%%2F%%2Flocalhost%%3A3004%%2F"
) else (
  set "URL=http://localhost:3004/"
)
echo [열기] Chrome
start "" chrome "%URL%" || start "" "%URL%"
echo.
echo AX-QMS 준비 완료: http://localhost:3004  (서버 종료는 각 창을 닫으세요)
goto :end

:listening
netstat -ano -p tcp | findstr /r /c:":%1 .*LISTENING" >nul
exit /b %errorlevel%

:wait
set /a TRIES=0
:wait_loop
curl -s -f -o nul %1 && (echo [준비됨] %2 & exit /b 0)
set /a TRIES+=1
if %TRIES% geq 90 (echo [오류] %2 가 3분 안에 응답하지 않았습니다. 해당 창의 로그를 확인하세요. & exit /b 1)
timeout /t 2 /nobreak >nul
goto :wait_loop

:need_db
echo [설정] %ENVFILE% 의 DATABASE_URL을 실제 PostgreSQL 접속 정보로 바꾼 뒤 다시 실행하세요.
start "" notepad "%ENVFILE%"
goto :end

:fail
echo.
echo 기동을 중단했습니다.
pause
exit /b 1

:end
endlocal
pause
