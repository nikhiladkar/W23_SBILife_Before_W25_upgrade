@echo off
vbc @App.rsp ..\Source\WorkOrder\*.vb /out:App_WO.dll "..\My Project\AssemblyInfo.vb" /optimize+ /debug:pdbonly /nowarn /warnaserror-