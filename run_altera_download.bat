@echo off
REM Quartus Prime'ın kurulu olduğu dizini aşağıya uygun şekilde girin
set QUARTUS_PATH="C:\intelFPGA_lite\23.1\quartus\bin64\quartus_sh.exe"
set TCL_SCRIPT="d:\deneme\AlteraDownload.tcl"

REM Quartus'u TCL script ile başlat
%QUARTUS_PATH% -t %TCL_SCRIPT%
