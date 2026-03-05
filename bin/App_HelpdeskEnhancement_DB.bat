@echo off
vbc @APP_HelpdeskEnhancement_DB.rsp ..\Source\HelpdeskEnhancement\Dashboard\*.vb /optimize+  /debug:pdbonly /out:APP_HelpdeskEnhancement_DB.dll /nowarn /warnaserror- 