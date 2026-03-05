@echo off
vbc @APP_HelpdeskEnhancement_Request.rsp ..\Source\HelpdeskEnhancement\Request\*.vb /optimize+  /debug:pdbonly /out:APP_HelpdeskEnhancement_Request.dll /nowarn /warnaserror- 