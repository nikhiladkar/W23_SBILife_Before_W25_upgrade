@echo off
vbc @App_DB.rsp ..\Source\DB\*.vb /out:App_DB.dll /optimize+ /debug:pdbonly /nowarn /warnaserror-