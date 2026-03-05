@echo off
vbc @APP_HelpdeskEnhancement_Common.rsp ..\Source\HelpdeskEnhancement\CommonFiles\*.vb /optimize+  /debug:pdbonly /out:APP_HelpdeskEnhancement_Common.dll /nowarn /warnaserror- 