@echo off
vbc @App_PwdMngmt.rsp ..\Source\PasswordManagement\*.vb /optimize+  /debug:pdbonly /out:App_PwdMngmt.dll /nowarn /warnaserror- 