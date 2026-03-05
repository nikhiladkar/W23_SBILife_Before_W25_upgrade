@echo off
vbc @App_NewAPI_SM.rsp ..\Source\NewAPI\SM\*.vb  /optimize+  /debug:pdbonly /out:App_NewAPI_SM.dll /nowarn /warnaserror- 