@echo off
vbc @App.rsp ..\Source\TimeSheetReport\*.vb /out:App_TimeSheetReport.dll "..\My Project\AssemblyInfo.vb" /nowarn /optimize+ /debug:pdbonly