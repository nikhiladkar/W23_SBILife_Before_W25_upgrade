@echo off
vbc @App_CRMRQ.rsp ..\Source\CRMRQ\*.vb /optimize+  /debug:pdbonly /out:App_CRMRQ.dll /nowarn /warnaserror- 