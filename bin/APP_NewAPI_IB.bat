@echo off
vbc @App_NewAPI_IB.rsp ..\Source\NewAPI\Issues\*.vb  /optimize+  /debug:pdbonly /out:App_NewAPI_IB.dll /nowarn /warnaserror- 