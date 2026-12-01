@echo off
cd /d "%~dp0"
echo Sincronizando con GitHub...
git pull origin main
if %errorlevel% neq 0 (
  echo ERROR: no se pudo sincronizar. Revisa tu conexion.
  pause
  exit /b 1
)
git add index.html fotos
git diff --cached --quiet
if %errorlevel%==0 (
  echo No hay cambios nuevos. Nada que publicar.
  pause
  exit /b 0
)
git commit -m "Actualizar catalogo Faro Sur"
git push origin main
echo.
echo Listo. GitHub Pages se actualizara en 1-2 minutos.
pause