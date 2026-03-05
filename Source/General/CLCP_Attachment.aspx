<%@ Page Language="vb" AutoEventWireup="false" Codebehind="CLCP_Attachment.aspx.vb" Inherits="PbNIT.CLCP_Attachment" %>
<style>
    /*Added by Yogesh J on 30-Nov-2015*/
.clsTable td
{
    vertical-align:middle !important;
}
/*End of addition by Yogesh J on 30-Nov-2015*/
    </style>
<script type="text/javascript">
    //Added by Nilesh Gundehcha on 5/11/2015 for check upload photo format
    function ValidateExtension() {
        var allowedFiles = [".JPEG", ".PNG", ".BMP", ".GIF", ".TIF", ".JPG"];
        //objTxt = GetObjectReference('frmDocumentTemplates', 'txtFileName');
        var fileUpload = document.getElementById("fileAttach");

        //Added By Bharat Tekade on 10th-Jun-2016 for File Validate for SEM Enhancement
        var countOfDot, FileNameCharCount;
        var intMinFileSize = '<%=ConfigurationManager.AppSettings("MinFileSize")%>'
        var intActualFileSize = (fileUpload.files['0'].size);
        //debugger;

        //End of Added By Bharat Tekade on 10th-Jun-2016 for File Validate for SEM Enhancement
        var regex = new RegExp("([a-zA-Z0-9\s_\\.\-:()])+(" + allowedFiles.join('|') + ")$");
        if (!regex.test(fileUpload.value.toUpperCase())) {
            alert("Please upload files having extensions: " + allowedFiles.join(', ') + " only.");
            return false;
        }

        //Added By Bharat Tekade on 10th-Jun-2016 for File Validate for SEM Enhancement
        if (fileUpload.files['0'].name != '')
            var countOfDot = fileUpload.files['0'].name.split(".").length - 1;

        if (countOfDot > 1) {
            alert('File with two or more extensions is not allowed!');
            return false;
        }

        if (fileUpload.files['0'].name != '')
            FileNameCharCount = fileUpload.files['0'].name.split(".")[0].length;

        if (FileNameCharCount > 120) {
            alert('File name should not exceed 120 characters!');
            return false;
        }

        if (intActualFileSize < intMinFileSize) {
            alert('File size should be greater than or equal to ' + intMinFileSize + ' bytes !');
            return false;
        }
        //End of Added By Bharat Tekade on 10th-Jun-2016 for File Validate for SEM Enhancement

        return true;
    }
    function ValidateFileExtensions() {
      
        var objControlName;
        var flag;
        var FormName = 'frmAttachment';
        var strFileExtension = '<%=ConfigurationManager.AppSettings("FileExtensionDisallow")%>'
        objControlName = GetObjectReference(FormName, 'fileAttach');
        var fileUpload = document.getElementById("fileAttach");
        var validateExtensions;
      
        //Added By Bharat Tekade on 10th-Jun-2016 for File Validate for SEM Enhancement
        var countOfDot, FileNameCharCount;
        var intMinFileSize = '<%=ConfigurationManager.AppSettings("MinFileSize")%>'
         //Added by Chetan M on 29 Dec 2020 for crash Issue
        var intMaxFileSize = '<%=ConfigurationManager.AppSettings("MaxFileSize")%>'
         //'End of Added by Chetan M on 29 Dec 2020 for crash Issue
        //Added By Sanyogeeta Raorane  on 9-Sep-2016 For File upload Validate
        //if (fileUpload.value == '') {
        if (objControlName.value != '') {
       
            var intActualFileSize = (objControlName.files['0'].size);

            

            //End of Added By Bharat Tekade on 10th-Jun-2016 for File Validate for SEM Enhancement

            validateExtensions = strFileExtension.split(",");
            if (strFileExtension.length > 0) {
                var allowSubmit = false;
                var file = objControlName.value;
                var extension = file.slice(file.lastIndexOf('.') + 1).toLowerCase();

                for (var cnt = 0; cnt < validateExtensions.length ; cnt++) {
                    var strExtn;
                    strExtn = validateExtensions[cnt];
                    if (strExtn.toLowerCase() == extension)
                        //Commented and Added By Bharat Tekade on 9th-Jun-2016 for SEM Enhancement
                        //{ allowSubmit = false; }
                    { allowSubmit = true; }
                    //End of Commented and Added By Bharat Tekade on 9th-Jun-2016 for SEM Enhancement
                }
                if (allowSubmit == false) {
                    alert("Only files with extensions " + (validateExtensions.join(", ", "").toUpperCase()) + " are  allowed!!!");
                    return false;
                }
            }

            //Added By Bharat Tekade on 10th-Jun-2016 for File Validate for SEM Enhancement
            if (objControlName.files['0'].name != '')
                var countOfDot = objControlName.files['0'].name.split(".").length - 1;

            if (countOfDot > 1) {
                alert('File with two or more extensions is not allowed!');
                return false;
            }

            if (objControlName.files['0'].name != '')
                FileNameCharCount = objControlName.files['0'].name.split(".")[0].length;

            if (FileNameCharCount > 120) {
                alert('File name should not exceed 120 characters!');
                return false;
            }

           
            if (intActualFileSize < intMinFileSize) {
                alert('File size should be greater than or equal to ' + intMinFileSize + ' bytes !');
                return false;
            }
           // Added by Chetan M on 29 Dec 2020 for crash Issue
            if (intActualFileSize > intMaxFileSize) {
                alert('File size should not be greater than or equal to ' + intMaxFileSize + ' bytes !');
                return false;
            }
            //'End of Added by Chetan M on 29 Dec 2020 for crash Issue

            //End of Added By Bharat Tekade on 10th-Jun-2016 for File Validate for SEM Enhancement
        }
        //End Of Addition  By Sanyogeeta Raorane  on 9-Sep-2016 For File upload Validate
    }
    //End of Added by Nilesh Gundehcha on 5/11/2015 for check upload photo format
</script>