@echo off
vbc @App_PRD.rsp ..\Source\PRD\*.vb "..\My Project\AssemblyInfo.vb" /optimize+ /out:App_PRD.dll /nowarn /warnaserror- 