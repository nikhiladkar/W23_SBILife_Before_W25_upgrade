@echo off
vbc @APP_HelpdeskEnhancement_Settings.rsp ..\Source\HelpdeskEnhancement\Settings\*.vb /optimize+  /debug:pdbonly /out:APP_HelpdeskEnhancement_Settings.dll /nowarn /warnaserror- 