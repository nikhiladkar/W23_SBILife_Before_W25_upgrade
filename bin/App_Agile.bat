@echo off
vbc @APP_Agile.rsp ..\Source\Agile\*.vb /optimize+  /debug:pdbonly /out:APP_Agile.dll /nowarn /warnaserror- 