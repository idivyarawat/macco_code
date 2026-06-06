@echo off
setlocal

for %%I in ("%~dp0..") do set "ROOT_DIR=%%~fI"

python "%ROOT_DIR%\scripts\smoke_eval.py" %*
