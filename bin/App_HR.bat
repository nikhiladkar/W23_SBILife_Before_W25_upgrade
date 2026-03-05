@echo off
vbc @App_HR.rsp ..\Source\HR\*.vb /out:App_HR.dll /optimize+ /debug:pdbonly /nowarn /warnaserror-