@echo off
echo ========================================
echo GERADOR DE EXECUTAVEL - EXTRACEARA
echo ========================================
echo.

REM Verifica se Python esta instalado
python --version >nul 2>&1
if errorlevel 1 (
    echo ERRO: Python nao encontrado!
    echo Por favor, instale o Python em: https://www.python.org/downloads/
    echo.
    pause
    exit /b 1
)

echo [1/3] Instalando dependencias...
echo.
pip install -r requirements.txt
if errorlevel 1 (
    echo.
    echo ERRO ao instalar dependencias!
    pause
    exit /b 1
)

echo.
echo [2/3] Gerando executavel...
echo.
pyinstaller --onefile --name="extraceara" --console "extraceara python"
if errorlevel 1 (
    echo.
    echo ERRO ao gerar executavel!
    pause
    exit /b 1
)

echo.
echo [3/3] Limpando arquivos temporarios...
echo.
rmdir /s /q build 2>nul
del /q extraceara.spec 2>nul

echo.
echo ========================================
echo SUCESSO!
echo ========================================
echo.
echo O executavel foi criado em: dist\extraceara.exe
echo.
echo Para usar:
echo 1. Copie o arquivo "dist\extraceara.exe" para a pasta de trabalho
echo 2. Coloque "salarios.xlsx" e os arquivos de ponto na mesma pasta
echo 3. Execute "extraceara.exe"
echo.
echo Consulte o arquivo MANUAL_DE_USO.md para mais informacoes.
echo.
pause
