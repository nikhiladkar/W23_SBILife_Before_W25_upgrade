@echo off
vbc @App.rsp ..\Source\RT\*.vb /out:App_RT.dll "..\My Project\AssemblyInfo.vb" /optimize+ /debug:pdbonly /nowarn /warnaserror-