@echo off
vbc @APP_HelpdeskEnhancement.rsp ..\Source\HelpdeskEnhancement\*.vb /optimize+  /debug:pdbonly /out:APP_HelpdeskEnhancement.dll /nowarn /warnaserror- 