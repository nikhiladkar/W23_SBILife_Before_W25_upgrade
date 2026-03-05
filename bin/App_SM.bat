@echo off
vbc @App_SM.rsp ..\Source\SM\SM_ChangePassword.aspx.vb ..\Source\SM\SM_LicenseExpired.aspx.vb ..\Source\SM\SM_ForgotPassword.aspx.vb ..\Source\SM\SM_CCToList.aspx.vb ..\Source\SM\TSMailerConfiguration_CommonList.aspx.vb ..\Source\SM\TSMailerConfiguration_CommonPage.aspx.vb /out:App_SM.dll "..\My Project\AssemblyInfo.vb" /optimize+ /debug:pdbonly /nowarn /warnaserror-
