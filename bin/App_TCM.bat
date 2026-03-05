@echo off
vbc @App_TCM.rsp ..\Source\TCM\*.vb /optimize+  /debug:pdbonly /out:App_TCM.dll /nowarn /warnaserror- 