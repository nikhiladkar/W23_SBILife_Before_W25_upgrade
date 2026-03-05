@echo off
vbc @App_ReportAndMetrics.rsp ..\Source\REPORTANDMETRICS\*.vb /optimize+  /debug:pdbonly /out:App_ReportAndMetrics.dll /nowarn /warnaserror- 