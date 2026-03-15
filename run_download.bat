@echo off
REM Vivado'nun kurulu olduğu dizini aşağıya uygun şekilde girin
set VIVADO_PATH="C:\Xilinx\Vivado\2023.2\bin\vivado.bat"
set TCL_SCRIPT="d:\deneme\Download.tcl"

REM Vivado'yu TCL script ile başlat
%VIVADO_PATH% -mode batch -source %TCL_SCRIPT%
