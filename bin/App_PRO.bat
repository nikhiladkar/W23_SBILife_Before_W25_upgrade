@echo off
vbc @App_PRO.rsp ..\Source\Process\*.vb /out:App_PRO.dll /optimize+ /debug:pdbonly /nowarn /warnaserror-