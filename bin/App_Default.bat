@echo off
vbc @App.rsp ..\Default.aspx.vb /out:App_Default.dll "..\My Project\AssemblyInfo.vb" /optimize+ /debug:pdbonly /nowarn /warnaserror-