@echo off
vbc @APP_HelpdeskEnhancement_MyProfile.rsp ..\Source\HelpdeskEnhancement\MyProfile\*.vb /optimize+  /debug:pdbonly /out:APP_HelpdeskEnhancement_MyProfile.dll /nowarn /warnaserror- 