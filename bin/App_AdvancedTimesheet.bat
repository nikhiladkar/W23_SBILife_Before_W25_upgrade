@echo off
vbc @App_PM.rsp ..\Source\AdvancedTimesheet\*.vb /optimize+  /debug:pdbonly /out:App_AdvancedTimesheet.dll /nowarn /warnaserror- 