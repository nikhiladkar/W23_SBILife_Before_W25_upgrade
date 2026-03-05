<%@ Page Language="vb" AutoEventWireup="false" Codebehind="DefaultRequestCreation_CommonPage.aspx.vb" Inherits="Whizible.DefaultRequestCreation_CommonPage" %>
<html>
    
    <head>
        <style>
            #divSection1 {

                height:100%;
                background-color: #f6eee4;
            }
        </style>
<title>

</title>
        <%--Commented & Added By Dipali V On 18th Jan 2024 For JavaScript--%>
    <%--<script src="../../responsive/jquery/jquery-2.1.3.min.js"></script>--%>
        <script src="../../Whizible2.0-new/plugins/jQuery/jquery-3.6.1.min.js"></script>
    <script src="../../responsive/responsive.js"></script>
        <%--End of Commented & Added By Dipali V On 18th Jan 2024 For JavaScript--%>
        <script>
            $(document).ready(function () {
                var DepartmentID = document.getElementById("DepartmentID");
                getDepartment(DepartmentID);
                var objRequestTypeID = document.getElementById("RequestTypeID");
                getRequestType(objRequestTypeID);
            });
            function getDepartment(dept) {

                //debugger;
                var objRequestTypeID = $("#RequestTypeID").val();
                var url = "../../Source/CRMRQ/DefaultRequestCreation_CommonPage.aspx/Default_GetRequestType"

                data = JSON.stringify({ TypeID: dept.value, WhichList: 'RequestType', RequestTypeID: objRequestTypeID });
                CustomAJAXCall(url, data, BindDropDownRequesttype);
            }
            function getRequestType(reqid) {

                var DepartmentID = $("#DepartmentID").val();
                var url = "../../Source/CRMRQ/DefaultRequestCreation_CommonPage.aspx/Default_GetRequestType"

                data = JSON.stringify({ TypeID: DepartmentID, WhichList: 'SubRequestType', RequestTypeID: reqid.value });
                CustomAJAXCall(url, data, BindDropDownSubRequesttype);
            }
            function CustomAJAXCall(url, data, method) {
                $.ajax({
                    type: "POST",
                    url: url,
                    data: data,
                    dataType: "json",
                    contentType: "application/json",
                    timeout: 180000,
                    async: false,
                    success: function (result) {
                        method(result);
                        //Stop();
                    },
                    error: function (xhr, status, error) {
                        // Stop();
                        //  StopAjaxLoader("body");
                        console.log(xhr.responseText);
                        window.location.href = "../../Source/General/ErrorPage.aspx?Mode=AJAXError&Error=" + error + ""
                    }
                });

            }

            function BindDropDownRequesttype(result) {
                //  debugger;
                var strArray = String(result.d).split("|")
                var objCbo = document.getElementById("RequestTypeID");
                var RequestType;
                $('#RequestTypeID')
                .find('option')
                .remove()
                .end();
                $('#RequestTypeID').append('<option value=""></option>');
                $.each(JSON.parse(strArray[0]), function (id, obj) {
                    $('#RequestTypeID').append('<option value =' + obj.RequestTypeID + '>' + obj.RequestType + '</option>');
                });

                $.ajax({
                    type: "POST",
                    url: "../../Source/CRMRQ/DefaultRequestCreation_CommonPage.aspx/GETSavedData",
                    data: JSON.stringify({ WhichList: 'RequestType'}),
                    dataType: "json",
                    contentType: "application/json",
                    timeout: 180000,
                    async: false,
                    success: function (result) {
                        RequestType = result.d
                    },
                    error: function (xhr, status, error) {
                        // Stop();
                        //  StopAjaxLoader("body");
                        console.log(xhr.responseText);
                        window.location.href = "../../Source/General/ErrorPage.aspx?Mode=AJAXError&Error=" + error + ""
                    }
                });
                document.getElementById("RequestTypeID").value = RequestType;
            }
            function BindDropDownSubRequesttype(result) {
                //  debugger;
                var strArray = String(result.d).split("|")
                var objCbo = document.getElementById("SubRequestTypeID");

              
                $('#SubRequestTypeID')
                .find('option')
                .remove()
                .end();
                $('#SubRequestTypeID').append('<option value=""></option>');
                $.each(JSON.parse(strArray[0]), function (id, obj) {
                    $('#SubRequestTypeID').append('<option value =' + obj.SubRequestTypeID + '>' + obj.SubRequestType + '</option>');
                });

                $.ajax({
                    type: "POST",
                    url: "../../Source/CRMRQ/DefaultRequestCreation_CommonPage.aspx/GETSavedData",
                    data: JSON.stringify({ WhichList: 'SubRequestType' }),
                    dataType: "json",
                    contentType: "application/json",
                    timeout: 180000,
                    async: false,
                    success: function (result) {
                        RequestType = result.d
                    },
                    error: function (xhr, status, error) {
                        // Stop();
                        //  StopAjaxLoader("body");
                        console.log(xhr.responseText);
                        window.location.href = "../../Source/General/ErrorPage.aspx?Mode=AJAXError&Error=" + error + ""
                    }
                });
                document.getElementById("SubRequestTypeID").value = RequestType;
            }
            function insBlankOpt(objCbo, Flag, strflag) {
                objOption = new Option();

                objOption.text = "";
                objOption.value = "";

                if (WhichBrowser() == 'IE')
                    objCbo.add(objOption);
                else
                    objCbo.add(objOption, null);
            }
            function Save_OnClick() {
                if (Validation() == 0) {

                    var Department = $("#DepartmentID").val();
                    var RequestType = $("#RequestTypeID").val();
                    var SubrequestType = $("#SubRequestTypeID").val();
                    var Priority = $("#PriorityID").val();
                    var Location = $("#LocationID").val();
                    var AssignTo = $("#AssignTo").val();
                    
                    var url = "DefaultRequestCreation_CommonPage.aspx/SaveData";
                    var data = JSON.stringify({ Department: Department, RequestType: RequestType, SubrequestType: SubrequestType, Priority: Priority, Location: Location, AssignTo: AssignTo});
                        CustomAJAXCall(url, data, SaveSuccess);
                    }
            }
            function SaveSuccess(result, para) {
                alert("Configuration Saved Successfully");
            }
            function Validation() {              
                var checkValu = 0;
                if ($('#DepartmentID').val() == "" || $('#DepartmentID').val() == null) {
                        alert("Please Select Department");
                        $('#DepartmentID').focus();
                        checkValu = 1;
                }

                if ($('#RequestTypeID').val() == "" || $('#RequestTypeID').val() == null) {
                    if (!$("#DepartmentID").is(":focus")) {
                        alert("Please Select Request Type");
                        $('#RequestTypeID').focus();
                        checkValu = 1;
                    }
                }
                if ($('#SubRequestTypeID').val() == "" || $('#SubRequestTypeID').val() == null) {
                    if (!$("#RequestTypeID").is(":focus") && !$("#DepartmentID").is(":focus")) {
                        alert("Please Select Sub Request Type");
                        $('#SubRequestType').focus();
                        checkValu = 1;
                    }
                }
                return checkValu;
            }
        </script>
    </head>
</html>