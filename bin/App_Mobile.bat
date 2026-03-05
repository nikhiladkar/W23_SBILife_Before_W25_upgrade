@echo off
vbc @App_Mobile.rsp ..\Source\Mobile\*.vb ..\Source\General\Encryption.vb /out:App_Mobile.dll /optimize+ /debug:pdbonly /nowarn /warnaserror-