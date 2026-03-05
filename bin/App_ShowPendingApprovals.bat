@echo off
vbc @App.rsp ..\Source\ShowPendingApprovals\*.vb /out:App_ShowPendingApprovals.dll ..\AssemblyInfo.vb /optimize+ /debug:pdbonly /nowarn /warnaserror-