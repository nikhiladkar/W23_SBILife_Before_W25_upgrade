@echo off
vbc @App.rsp ..\Source\General\CommonSubTag.aspx.vb ..\Source\General\CLCP_Attachment.aspx.vb ..\Source\General\CommonList.aspx.vb ..\Source\General\CommonPage.aspx.vb  /rootnamespace:PbNIT /out:App_PB.dll "..\My Project\AssemblyInfo.vb" /optimize+ /debug:pdbonly /nowarn /warnaserror-
