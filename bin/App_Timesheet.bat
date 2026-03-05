@echo off
vbc @App.rsp ..\Source\Timesheet\*.vb /optimize+  /debug:pdbonly /out:App_Timesheet.dll "..\My Project\AssemblyInfo.vb" /nowarn /warnaserror-