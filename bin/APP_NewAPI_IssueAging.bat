@echo off
vbc @APP_NewAPI_IssueAging.rsp ..\Source\NewAPI\IssueAgeing\*.vb  /optimize+  /debug:pdbonly /out:APP_NewAPI_IssueAging.dll /nowarn /warnaserror- 