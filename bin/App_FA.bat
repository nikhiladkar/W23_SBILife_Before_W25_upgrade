@echo off
vbc @App.rsp ..\Source\FA\*.vb /out:App_FA.dll "..\My Project\AssemblyInfo.vb" /optimize+ /debug:pdbonly /nowarn /warnaserror-