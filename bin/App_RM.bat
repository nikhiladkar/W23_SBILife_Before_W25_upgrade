@echo off
vbc @App_RM.rsp ..\Source\RM\*.vb /optimize+  /debug:pdbonly /out:App_RM.dll /nowarn /warnaserror- 