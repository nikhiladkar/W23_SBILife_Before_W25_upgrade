@echo off
vbc @App_NewAPI_HR.rsp ..\Source\NewAPI\Resources\*.vb  ..\Source\NewAPI\HR\*.vb /optimize+  /debug:pdbonly /out:App_NewAPI_HR.dll /nowarn /warnaserror- 