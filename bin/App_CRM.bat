@echo off
vbc @App_CRM.rsp ..\Source\CRM\*.vb /out:App_CRM.dll /optimize+ /debug:pdbonly /nowarn /warnaserror-