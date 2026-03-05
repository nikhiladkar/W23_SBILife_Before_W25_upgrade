@echo off
vbc @App_NewAPI_PM.rsp ..\Source\NewAPI\PM\*.vb  /optimize+  /debug:pdbonly /out:App_NewAPI_PM.dll /nowarn /warnaserror- 