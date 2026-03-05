@echo off
vbc @App_MetricBuilder.rsp ..\Source\METRICS\*.vb /optimize+  /debug:pdbonly /out:App_MetricBuilder.dll /nowarn /warnaserror- 