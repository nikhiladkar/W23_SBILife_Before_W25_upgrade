@echo off
vbc @App_ML.rsp ..\Source\ML\*.vb /optimize+  /debug:pdbonly /out:App_ML.dll /nowarn /warnaserror- 