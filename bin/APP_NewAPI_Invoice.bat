@echo off
vbc @App_NewAPI_Invoice.rsp ..\Source\NewAPI\Invoice\*.vb  /optimize+  /debug:pdbonly /out:App_NewAPI_Invoice.dll /nowarn /warnaserror- 