@echo off
vbc @App_PT.rsp ..\Source\PT\*.vb /optimize+  /debug:pdbonly /out:App_PT.dll /nowarn /warnaserror- 