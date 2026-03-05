@echo off
vbc @App_IB.rsp ..\Source\IB\*.vb /optimize+ /out:App_IB.dll  /debug:pdbonly /nowarn /warnaserror-