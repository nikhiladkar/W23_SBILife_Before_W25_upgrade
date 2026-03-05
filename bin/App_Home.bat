@echo off
vbc @APP_Home.rsp ..\Source\Home\*.vb /optimize+  /debug:pdbonly /out:App_Home.dll /nowarn /warnaserror- 