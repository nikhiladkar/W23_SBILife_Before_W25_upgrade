@echo off
vbc @App_EWF.rsp ..\Source\EWF\*.vb /optimize+ /debug:pdbonly /out:App_EWF.dll /nowarn /warnaserror- 