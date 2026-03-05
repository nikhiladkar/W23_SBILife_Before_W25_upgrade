@echo off
vbc @App_PV.rsp ..\Source\PV\*.vb "..\My Project\AssemblyInfo.vb" /optimize+  /debug:pdbonly /out:App_PV.dll /nowarn /warnaserror- 