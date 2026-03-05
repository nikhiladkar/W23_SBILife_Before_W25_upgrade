@echo off
vbc @APP_HelpdeskEnhancement_RequestList.rsp ..\Source\HelpdeskEnhancement\RequestList\*.vb /optimize+  /debug:pdbonly /out:APP_HelpdeskEnhancement_RequestList.dll /nowarn /warnaserror- 