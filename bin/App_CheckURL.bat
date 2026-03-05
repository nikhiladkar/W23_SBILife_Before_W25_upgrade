@echo off
vbc @App_CheckURL.rsp ..\CheckURL.aspx.vb /optimize+  /debug:pdbonly /out:App_CheckURL.dll /nowarn /warnaserror- 