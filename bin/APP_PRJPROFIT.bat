@echo off
vbc @APP_PRJPROFIT.rsp ..\Source\PRJPROFIT\*.vb /optimize+  /debug:pdbonly /out:App_PRJPROFIT.dll /nowarn /warnaserror- 