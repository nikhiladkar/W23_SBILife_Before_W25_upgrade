echo uninstalling the data update service ...
installUtil /u WAF_DataUpdate.exe
echo uninstalling the CDB Mail service ...
installUtil /u WAF_CDBMail.exe
installUtil /u Foursoft_ApplicationEmailsService.exe

installUtil /u ReverseIntegrationWithAPM.exe