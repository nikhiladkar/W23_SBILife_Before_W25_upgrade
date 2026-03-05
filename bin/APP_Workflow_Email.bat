@echo off
vbc @APP_Workflow_Email.rsp ..\Source\Workflow\CommonEmails.vb /out:APP_Workflow_Email.dll /optimize+ /debug:pdbonly /nowarn /warnaserror-