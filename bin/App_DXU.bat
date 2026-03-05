@echo off
vbc @App_DXU.rsp ..\Source\DXU\*.vb /out:App_DXU.dll /optimize+ /debug:pdbonly /nowarn /warnaserror-