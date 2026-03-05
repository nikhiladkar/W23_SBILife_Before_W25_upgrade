@echo off
vbc @APP_QC.rsp ..\Source\QC\*.vb /optimize+  /debug:pdbonly /out:App_QC.dll /nowarn /warnaserror- 