@echo off
vbc @App_RFI.rsp ..\Source\RFI\*.vb /out:App_RFI.dll "..\My Project\AssemblyInfo.vb" /optimize+ /debug:pdbonly /nowarn /warnaserror-