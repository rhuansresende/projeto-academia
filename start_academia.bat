@echo off
echo ================================
echo Iniciando sistema de academia...
echo ================================

:MENU
echo.
echo Selecione o ambiente:
echo 1. DEV
echo 2. HOM
echo 3. PROD
echo 4. Sair
set /p choice="Escolha uma opcao (1-4): "

if "%choice%"=="1" set ENV=dev
if "%choice%"=="2" set ENV=hom
if "%choice%"=="3" set ENV=prod
if "%choice%"=="4" goto :EOF

:: Verifica se a escolha é válida
if "%ENV%"=="" (
    echo Opcao invalida! Tente novamente.
    goto MENU
)

set BASE_PATH=D:\Documentos\Rhuan\AmbienteAcademia\Projetos

echo.
echo Atualizando repositorios Git...

:: Academia Service
cd /d %BASE_PATH%\academia-service
if exist .git (
  echo Atualizando Academia Service...
  git pull
) else (
  echo [AVISO] academia-service nao é um repositório Git
)

:: Academia WEB
cd /d %BASE_PATH%\academia-web
if exist .git (
  echo Atualizando Academia WEB...
  git pull
) else (
  echo [AVISO] academia-web nao é um repositório Git
)

:: Projeto academia
cd /d %BASE_PATH%\projeto-academia
if exist .git (
  echo Atualizando Projeto Academia...
  git pull
) else (
  echo [AVISO] projeto-academia nao é um repositório Git
)

echo.
echo Subindo containers para o ambiente: %ENV%
"C:\Program Files\Git\bin\bash.exe" --login -i "%BASE_PATH%\projeto-academia\start.sh" %ENV%

echo.
echo ================================
echo Fim do processo.
