@echo off
vbc @App_PM.rsp ..\Source\PM\*.vb  /optimize+  /debug:pdbonly /out:App_PM.dll /nowarn /warnaserror- 