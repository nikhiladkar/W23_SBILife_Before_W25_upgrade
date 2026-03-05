@echo off
vbc @App_Enhancement.rsp ..\Source\Enhancement\*.vb /optimize+  /debug:pdbonly /out:App_Enhancement.dll /nowarn /warnaserror- 