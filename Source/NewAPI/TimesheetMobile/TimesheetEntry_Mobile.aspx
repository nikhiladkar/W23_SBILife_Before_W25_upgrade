<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="TimesheetEntry_Mobile.aspx.vb" Inherits="PbNIT.TimesheetEntry_Mobile" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title>Weekly Timesheet</title>
    <!-- Tell the browser to be responsive to screen width -->
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
  <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/jquery-ui-1.13.2.min.css" />
 <link rel="stylesheet" href="../../../Whizible2.0-new/bootstrap/css/bootstrap-5.2.2.min.css" />
<link rel="stylesheet" href="../../../Whizible2.0-new/bootstrap/css/bootstrap-select-1.13.18.min.css" />

    <link rel="stylesheet" href="../../../Whizible2.0-new/fontawesome/css/all.css?v=2">

    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/AdminLTE.min.css?v=2">
    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/skins/_all-skins.min.css?v=2">

    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/animate.css?v=2">

    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/style_custom.css?v=2.5">

    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/media_queries.css?v=2.24">


    <style type="text/css">
        /*body{ overflow: hidden; }*/
        .mobview_weektablehead tr th.activeday {
            background: #2e52a3;
            color: #fff;
            position: relative;
            overflow: hidden;
            padding-left: 20px;
            padding-right: 20px;
        }

        .mobview_weektablehead tr th span.YM_label {
            display: none;
        }

        .mobview_weektablehead tr th.activeday span.YM_label {
            z-index: 9;
            display: block;
        }


        .weektable-wrapper table tr th {
            position: relative;
        }

         .col-xs-9 {
            width: 75%;
        }
        .col-xs-2 {
            width: 16.66666667%;
        }
         #CloseableAlert .close {
            float: right;
            border: none;
        }
         .col-xs-3 {
            width:25%;
        }

        .col-xs-1 {
            width: 8.33333333%;
        }
        .col-xs-10 {
            width: 83.33333333%;
        }

         .custmodal .modal-content .modal-header .close {
            color: #fff;
            box-shadow: none;
            border: none;
            font-size: 24px;
            text-shadow: none;
            opacity: 1;
            position: absolute;
            top: 5px!important;
            right: 20px;
            background: transparent!important;
        }

         .mobcustmodal .modal-content .modal-header .close {
            color: #fff;
            box-shadow: none;
            border: none;
            font-size: 24px;
            text-shadow: none;
            opacity: 1;
            position: absolute;
            top: 5px!important;
            right: 20px;
            background: transparent!important;
        }

          
  
         #CloseableAlert .close {
            float: right;
            border: none;
        }

          a {
            color: #337ab7;
            text-decoration: none!important;
        }

        @media screen and (max-width: 480px) {
            .Mv_actualwork_hrs.hidden-desktop {
                font-size: 11.6px;
            }
        }
        @media screen and (max-width: 767px) {
            .Mv_actualwork_hrs.hidden-desktop {
                /* font-size: 16px; */
                padding-top: 13px;
            }
        }

        .mobview_weektablehead .col-xs-10 {
            padding: 0;
        }

        .tbl-header .table {
            border-left: none;
            border-right: none;
            border-bottom: hidden!important;
        }

        @media screen and (max-width: 767px) {
            .tbl-header.mobview_weektablehead table {
                margin-bottom: 0;
                border-bottom: hidden;
            }
        }

        #Mmenu_togglebtn {
            height: 100%;
            position: relative;
            -webkit-transform: rotate(0deg);
            -moz-transform: rotate(0deg);
            -o-transform: rotate(0deg);
            transform: rotate(0deg);
            -webkit-transition: .5s ease-in-out;
            -moz-transition: .5s ease-in-out;
            -o-transition: .5s ease-in-out;
            transition: .5s ease-in-out;
            cursor: pointer;
            top: 5px;
        }

        .nav .navbar-nav {
            display: inline-block!important;
            height: 200px;
            float: left;
            margin-left: 9px;
        }

        @media screen and (max-width: 767px) {
            .Mv_mobmenu .navbar-custom-menu > .navbar-nav > li:nth-child(1) {
                display: inline-block;
                vertical-align: middle;
                margin-right: 16px;
              
                margin-top: 3px;
            }
        }

        #Mvfilterpanel .form-group {
            margin-top: 5px;
        }

         .autoclosablemsg{ display:none;}

        .popover-body {
            width:260px;
        }
         #alertMsg {
            font-size: 13px;
            width: 295px;
        }

        .form-select {
            border-radius: .375rem;
        }
        #FilterResultMsg {
           
    font-size: 13px;
        }

         .form-select option {
            font-size: 12px;
            padding: 5px;
            width:100px;
        }
    </style>
</head>

<body class="skin-blue-light sidebar-mini dashmain fixed" id="bodyTSEntryMobile">


    <div class="wrapper">
        <!-- Main Header -->
        <header class="main-header">

            <!-- Header Navbar -->
            <nav class="navbar navbar-static-top" role="navigation">

                <div class="mainheadingtop">Timesheet > Entry</div>

                <div class="filter pull-right">
                    <button data-bs-toggle="collapse" data-bs-target="#Mvfilterpanel" class="collapsed Mvfilterpanel" aria-expanded="false"><i class="fas fa-filter"></i></button>


                </div>
            </nav>
        </header>
        <!--bootstrap_Alertify-->
        <%--Commented & added By Dipali V On 18th May 2023 For UI Changes Issue--%>
       <%-- <div id="CloseableAlert" class="alert autoclosablemsg animated slideInRight ClosaeblealertMsg" hidden="hidden">--%>
         <div id="CloseableAlert" class="alert autoclosablemsg animated slideInRight ClosaeblealertMsg">
            <button type="button" class="close" onclick="CloseShowAlert()">×</button>
            <p id="alertMsg"></p>
        </div>
      <%--  End of Commented & added By Dipali V On 18th May 2023 For UI Changes Issue--%>
        <!--bootstrap_Alertify-->
        <!-- Content Wrapper. Contains page content -->
        <div class="content-wrapper">
            <!-- Content Header (Page header) -->
            <!-- Main content -->
            <section class="content">
                <div class="weeklytimesheetwrap hidden-desktop">
                    <!--mobileview filter panel-->
                    <div id="Mvfilterpanel" class="Mv_filterpanel collapse hidden-desktop" aria-expanded="true" style="">
                        <div class="container">
                             <div class="form-group">
                                 <Span><P style="color:red">Note : Project selection is mandatory.</P></span>
                                 </div>
                            <div class="form-group">
                                <% CommonFunctions.HTMLControls.DrawComboBox("cboProject", "usp_Whizible2_Sel_AccessibleProjects_ForEmployee " & Session("intUserID"),,, "class='form-control form-select' placeholder='Select Project' onChange='javascript:FilterProjectOnChange(this.value)'",,, ) %>
                            </div>
                            <div class="form-group">
                                <%--<% CommonFunctions.HTMLControls.DrawComboBox("cboTaskCategory", "usp_Whizible2_sel_TaskTypes 1",,, "class='form-control form-select selectpicker' onchange='' multiple='multiple' placeholder='Select Task Category'",,, ) %>--%>
                                <% CommonFunctions.HTMLControls.DrawComboBox("cboTaskCategory", "usp_Whizible2_sel_TaskTypes 1",,, "class='form-control form-select' onchange='' placeholder='Select Task Category'",,, ) %>
                            </div>
                            <div class="form-group">
                                <% CommonFunctions.HTMLControls.DrawComboBox("cboTaskTypes", "Select 0,'Select Task Type'",,, "class='form-control form-select' placeholder='Select Task Type'",,, ) %>
                                <%--<% CommonFunctions.HTMLControls.DrawComboBox("cboTaskTypes", "Select 0,'Select Task Type'",,, "class='form-control form-select selectpicker' multiple='multiple' placeholder='Select Task Type'",,, ) %>--%>
                            </div>
                            <div class="form-group">
                                <%--<% CommonFunctions.HTMLControls.DrawComboBox("cboTaskStatus", "usp_Whizible2_Sel_TaskStatus 1",,, "class='form-control form-select selectpicker' multiple='multiple' placeholder='Select Status'",,, ) %>--%>
                                <% CommonFunctions.HTMLControls.DrawComboBox("cboTaskStatus", "usp_Whizible2_Sel_TaskStatus 1",,, "class='form-control form-select' placeholder='Select Status'",,, ) %>
                            </div>
                            <div class="form-group">
                                <%--<% CommonFunctions.HTMLControls.DrawComboBox("cboTaskPriority", "usp_Whizible2_Sel_tbl_IB_Priorities 1",,, "class='form-control form-select selectpicker' multiple='multiple' placeholder='Select Priority'",,, ) %>--%>
                                <% CommonFunctions.HTMLControls.DrawComboBox("cboTaskPriority", "usp_Whizible2_Sel_tbl_IB_Priorities 1",,, "class='form-control form-select'  placeholder='Select Priority'",,, ) %>
                            </div>
                            <div class="clearfix"></div>

                            <div class="fp_button text-center">
                                <a href="#" class="btn borderbtn cancelbtn" id="btnCloseFilterPopup" data-bs-toggle="collapse" data-bs-target="#Mvfilterpanel">Cancel</a>
                                <a class="btn borderbtn active" onclick="GetFilterResultCount()" data-bs-toggle="modal">Apply</a>
                            </div>

                        </div>
                    </div>
                    <!--mobile view filter anel end-->
                    <div class="Mv_weekdates hidden-desktop">
                        <!--Weeklydate-->
                        <div class="tbl-header mobview_weektablehead">
                            <div class="row" id="divWeekRow">
                                <div class="col-xs-1"><i class="fas fa-caret-left left"></i></div>
                                <div class="col-xs-10 weektable-wrapper">
                                    <table class="table table table-stripped" id="tblWeek">
                                        <tbody id="tbodyWeek">
                                            <tr>
                                               
                                            </tr>
                                        </tbody>
                                    </table>
                                </div>
                                <div class="col-xs-1"><i class="fas fa-caret-right right"></i></div>
                            </div>
                        </div>
                    </div>
                    <!--Weeklydateend-->

                    <div class="timesheetrow container-fluid bgwhite ts_headerbot">
                        <div class="row">
                          
                            <div class="col-md-6 col-sm-6 col-xs-7" style="width: 65%;">
                                <div class="Mv_actualwork_hrs hidden-desktop">Actual work : <span id="fltActualHours">00:00</span></div>
                            </div>

                              <div class="col-md-6 col-sm-6 col-xs-5 pull-right" style="float: right;width: 35%;">
                                <ul class="pull-right btnlistinline">
                                    <li><a onclick="PlotFilterTaskList();" class="btn ml-1 nobtnstyle-xs" data-bs-toggle="modal" data-placement="top" title="Add Project" data-bs-target="#Mv_createproject"><i class="fas fa-plus"></i></a></li>
                                    <li><a onclick="ViewTimesheet()" id="ViewTimesheet" class="btn ml-1 nobtnstyle-xs"><i class="fas fa-eye"></i></a></li>
                                    <li><a class="btn savebtn ml-1 nobtnstyle-xs" id="btnSave" onclick="Save_OnClick()"><i class="fas fa-save"></i></a></li>
                                </ul>
                            </div>
                            <div class="clearfix"></div>
                        </div>
                    </div>

                    <!--timesheet table-->
                    <div class="timesheettable Mvtimesheettable">
                        <div class="container" id="DivMvTimesheet">
                    
                        </div>
                    </div>
                    <!--timesheet table-->

                    <!--projecttask modal for mobileview only-->
                    <div id="Mv_createproject" class="modal fade mobcustmodal" role="dialog">
                        <div class="modal-dialog">
                            <!-- Modal content-->
                            <div class="modal-content">
                                <div class="modal-header">
                                    <button type="button" class="close" data-bs-dismiss="modal">&times;</button>
                                    <h4 class="modal-title" style="margin-left: 52px;">Select Project / Task / Sub-Task</h4>
                                </div>

                                <div class="modal-body">

                                    <!--select project Task-->

                                    <div class="Mvcreateproject">

                                        <div class="Mv_formbody">
                                            <div class="form-group">
                                                <label class="cobtrol-label">Project:</label>
                                               
                                                <% CommonFunctions.HTMLControls.DrawComboBox("cboFilteredProject", "Select 'Select Project' ",,, "class='form-control form-select' onChange='javascript:ProjectFilterDrop_OnChange(this.value);'",,, ) %>
                                            </div>

                                            <div class="form-group">
                                                <label class="cobtrol-label">Task:</label>
                                                <% CommonFunctions.HTMLControls.DrawComboBox("cboTasks", "Select 'Select Task'",,, "class='form-control form-select' onChange='javascript:SubTasksFilterDrop_OnChange();' placeholder='Select Task '",,, ) %>
                                            
                                            </div>
                                            <div class="form-group">
                                                <label class="cobtrol-label">Sub Task:</label>
                                                <% CommonFunctions.HTMLControls.DrawComboBox("cboSubTasks", "Select 'Select Sub-Task Type'",,, "class='form-control form-select' placeholder='Select Sub-Task '",,, ) %>
                                            </div>
                                           


                                            <br>

                                            <div class="text-center">
                                                <button class="btn borderbtn cancelbtn" data-bs-dismiss="modal">Cancel</button>
                                                <button class="btn btnbluefill" onclick="FilterTaskFromList()">Select</button>
                                                <div class="clearfix"></div>
                                            </div>

                                        </div>
                                        <div class="clearfix"></div>
                                    </div>

                                    <!--Select project task-->
                                    <div class="clearfix"></div>
                                </div>
                            </div>

                        </div>
                        <div class="clearfix"></div>
                    </div>
                    <!--End projecttask modal for mobileview only-->

                    <!--modalstart-->
                    <div id="entryfiltermodalinfo" class="modal fade custmodal" role="dialog">
                        <div class="modal-dialog modal-lg">
                            <!-- Modal content-->
                            <div class="modal-content" style="width:380px;">
                                <div class="modal-header">
                                    <button type="button" class="close" data-bs-dismiss="modal">&times;</button>
                                    <h4 class="modal-title">Advance Filter Result</h4>
                                </div>
                                <div class="modal-body">
                                    <p id="FilterResultMsg"></p>

                                </div>
                                <div class="modal-footer">
                                    <button class="btn borderbtn pull-left" id="AdvanFilterNo" data-bs-dismiss="modal" style="    margin-right: 204px;">No</button>
                                    <button class="btn btnyellow" id="AdvanFilterYes" data-bs-toggle="modal" onclick="ProjectFilterDrop_OnChange(0)" data-bs-target="#Mv_createproject" data-original-title="" data-bs-dismiss="modal" title="">Yes</button>
                                    <div class="clearfix"></div>
                                </div>
                            </div>
                        </div>
                        <div class="clearfix"></div>
                    </div>
                    <!--modalEnd-->
                    <!--Confirmation message Modal-->
                    <div id="ConfirmMessagemodalinfo" class="modal fade custmodal" role="dialog">
                        <div class="modal-dialog">
                            <!-- Modal content-->
                            <div class="modal-content">
                                <div class="modal-header">
                                    <button type="button" class="close" onclick="SendConfirmationResponse(0)" data-bs-dismiss="modal">&times;</button>
                                    <h4 class="modal-title">Message</h4>
                                </div>
                                <div class="modal-body">
                                    <p id="ConfirmationMsg"></p>
                                </div>
                                <div class="modal-footer">
                                    <button class="btn borderbtn pull-left uncheckbtn" data-bs-dismiss="modal" onclick="SendConfirmationResponse(0)">No</button>
                                    <button class="btn btnyellow" data-bs-toggle="modal" data-original-title="" data-bs-dismiss="modal" title="" onclick="SendConfirmationResponse(1)">Yes</button>
                                    <div class="clearfix"></div>
                                </div>
                            </div>
                        </div>
                        <div class="clearfix"></div>
                    </div>
                    <!--Confirmation message Modal modalEnd-->
                    <!--End entry screen mobile view-->
                </div>
            </section>
            <!-- /.content -->
        </div>
    </div>
  
<script src="../../../Whizible2.0-new/plugins/jQuery/jquery-3.6.1.min.js"></script>
<script src="../../../Whizible2.0-new/plugins/jQueryUI/jquery-ui-1.13.2.min.js"></script>
<script src="../../../Whizible2.0-new/bootstrap/js/bootstrap.bundle-5.2.2.min.js"></script>
<script src="../../../Whizible2.0-new/bootstrap/js/bootstrap-select-1.13.18.min.js"></script>


    <script src="../../../Whizible2.0-new/dist/js/loadingoverlay.min.js"></script>
    <script src="../../../Whizible2.0-new/dist/js/loadingoverlay_progress.js"></script>
    <!-- custome js -->
    <script src="../../../Whizible2.0-new/dist/js/custom.js?v=1"></script>
    <script src="../../General/CommonValidations.js"></script>
    <!-- custome_mobile_only js -->
    <script src="../../../Whizible2.0-new/dist/js/custom_mobile.js?v=1"></script>

    <script type="text/javascript">
        //$(".Mvfilterpanel").click(function () {
        $(".Mvfilterpanel").on("click", function () {
            $('html, body').animate({
                scrollTop: $("#Mvfilterpanel").offset()
            });

        });
        var strUrl = '<%=System.Configuration.ConfigurationManager.AppSettings("WebAPIUrl").ToString%>';

        var EmployeeID;
        var UserName;
        EmployeeID = '<%= Session("intUserID") %>';
        UserName = '<%= Session("strUserName") %>';
        var StartDate = "";
        var EndDate = "";
        var displayDate = "";
        var SelectedDate = "";
        var IsDefault = 0;
        var intMaxEntry = 24;
        var TodayDate = GetTodayDate();
        var PageFlag = 0;
        $(document).ready(function () {
            //debugger;
            //alert();
            PageFlag = '<%= Request.QueryString("PageFlag")%>';

            if (PageFlag == 1) {
                StartDate = '<%= Request.QueryString("dtFromDate")%>';
                EndDate ='<%= Request.QueryString("dtToDate")%>'
            }

            BindProjectFilterFropDown();
            ReloadData(EmployeeID);



           //Added By Dipali V On 6th Jan 2020 For Filter Issues
            AfterPlot();
           //End of Added By Dipali V On 6th Jan 2020 For Filter Issues
        });

        var intMaxEntry = 24;
        var MinDAENtryDisplay = "";
        var MinDAEntry = <%=CommonFunctions.Application.MinHoursForDAEntry%>;
        var GlobalRestrictByMinHours = 0;
        var GlobalHoursFlag = 1;
        if (GlobalHoursFlag == 1) {
            if (MinDAEntry == 0.25) {
                MinDAEntry = MinDAEntry
                MinDAENtryDisplay = "00:15"
            }
            else if (MinDAEntry == 0.50) {
                MinDAEntry = MinDAEntry
                MinDAENtryDisplay = "00:30"
            }
            else if (MinDAEntry == 0.75) {
                MinDAEntry = MinDAEntry
                MinDAENtryDisplay = "00:45"
            }
        }
        else {
            MinDAEntry = MinDAEntry
            MinDAENtryDisplay = MinDAEntry
        }

        var ProjectIDList = "";
        var TaskTypeIDList = "";
        var TaskCategoryList = "";
        var TaskStatusList = "";
        var TaskPriorityList = "";
        var TaskIDList = ""
        var SubtaskTypeList = "";
        //Added By Dipali V On 20th March 2019 For Display Date
        var SelectedMonthName = "";
        var SelectedYearName = "";
        var AllmonthNames = "";
        //End of Added By Dipali V On 20th March 2019 For Display Date
        function PreviousWeek() {
           
            var startDate = new Date(StartDate);
            var endDate = new Date(StartDate);
            startDate.setDate(startDate.getDate() - 7);
            endDate.setDate(endDate.getDate() - 1)
            var sd = startDate.getDate();
            var sm = startDate.getMonth() + 1;
            var sy = startDate.getFullYear();


            var ed = endDate.getDate();
            var em = endDate.getMonth() + 1;
            var ey = endDate.getFullYear();

            var sdate = "" + sm + "/" + sd + "/" + sy + "";
            var edate = "" + em + "/" + ed + "/" + ey + "";
            StartDate = sdate;
            EndDate = edate;

            AllmonthNames = ["January", "February", "March", "April", "May", "June",
                "July", "August", "September", "October", "November", "December"
            ];
            //Added By Dipali V On 20th March 2019 For Display Date
            SelectedMonthName = AllmonthNames[startDate.getMonth()];
            SelectedYearName = startDate.getFullYear();
            //End of Added By Dipali V On 20th March 2019 For Display Date


            ReloadData(EmployeeID)
        }
        function NextWeek() {
          
            var startDate = new Date(EndDate);
            var endDate = new Date(EndDate);
            startDate.setDate(startDate.getDate() + 1);
            endDate.setDate(endDate.getDate() + 7)
            var sd = startDate.getDate();
            var sm = startDate.getMonth() + 1;
            var sy = startDate.getFullYear();

            var ed = endDate.getDate();
            var em = endDate.getMonth() + 1;
            var ey = endDate.getFullYear();
            // const d = new Date();

            var sdate = "" + sm + "/" + sd + "/" + sy + "";
            var edate = "" + em + "/" + ed + "/" + ey + "";
            StartDate = sdate;
            EndDate = edate;


            AllmonthNames = ["January", "February", "March", "April", "May", "June",
                "July", "August", "September", "October", "November", "December"
            ];
            //Added By Dipali V On 20th March 2019 For Display Date
            SelectedMonthName = AllmonthNames[startDate.getMonth()];
            SelectedYearName = startDate.getFullYear();
            //End of Added By Dipali V On 20th March 2019 For Display Date
            ReloadData(EmployeeID)
        }
        //$('#Mvfilterpanel .selectpicker').each(function () {
        //    if ($(".dropdown-menu").find("li")) {
        //        $(this).find('option:first').remove();
        //    }
        //});
        $('.selectpicker').change(function () {

           
            var str = $('.filter-option').text().replace(/Select Task Type:/g, '');

            //alert($(this).html());
            $('option[value=0]').removeClass('selected');
            //$('.selectpicker').find('option:selected').prop('disabled', true);

            if ($(".dropdown-menu").find("li")) {
                //$(".dropdown-menu li:first").remove();
                $(".dropdown-menu").find("li:first").removeClass("selected");
                //$('.selectpicker').find('option:selected').prop('disabled', true);
                //    }
            }
            //if ($('option[value=0]').is(':selected')) {multiselect
            //   $('ul.dropdown-menu > li[rel=0]').removeClass('selected');
            //}


        });
        //$("#cboTaskTypes").change(function () {
       
        //    var task = $(".bootstrap-select button").attr("data-id");
        //    alert(task);
        //    var str = $('.filter-option').text().replace(/Select Task Category:/g, '');
        //      $('.filter-option').text(str);
        //    $(".dropdown-menu li:first").remove();
        //});
        function BindProjectFilterFropDown() {
            var taskParameters = {
                intEmployeeID: EmployeeID,
                strFilterProjectList: ""
            }
            $.ajax({
                url: strUrl + '/api/Timesheet/GetProjectDropdownValuesForFilter',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                   
                    var selHTML = "";
                     //Commented By Dipali V On 8th Jan 2021 for Avoid Multiple Placeholder
                    //selHTML += "<option title='Select Project' value='0' selected>Select Project</option>";
                     //End of Commented By Dipali V On 8th Jan 2021 for Avoid Multiple Placeholder
                    
                    for (var i = 0; i < data.length; i++) {
                        var d = data[i];
                        var ProjectID = d.ProjectID;
                        var ProjectName = d.ProjectName;
                        selHTML += "<option title='" + ProjectName + "' value='" + ProjectID + "'>" + ProjectName + "</option>";
                    }
                    $("#cboProject").html(selHTML);
                    $(".selectpicker").selectpicker('refresh');

                },
                error: function (err) {
                    console.log(err);
                }
            });

        }
        function FilterProjectOnChange(obj) {
            
            var taskParameters = {
                FilterProjectID: obj,
                intEmployeeID: EmployeeID
            }
            $.ajax({
                url: strUrl + '/api/Timesheet/GetTaskTypeFromProject_MV',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                   
                    var selHTML = "";
                    selHTML += "<option title='Select Task Type' value='0' selected>Select Task Type</option>";
                    for (var i = 0; i < data.length; i++) {
                        var d = data[i];
                        var TaskTypeID = d.TaskTypeID;
                        var TaskType = d.TaskType;
                        selHTML += "<option title='" + TaskType + "' value='" + TaskTypeID + "'>" + TaskType + "</option>";
                    }
                    $("#cboTaskTypes").html(selHTML);

                    $(".selectpicker").selectpicker('refresh');
                },
                error: function (err) {
                    console.log(err);
                }
            });
            var taskParameters = {
                intEmployeeID: EmployeeID,
                strFilterProjectList: obj,
            }

            $.ajax({
                url: strUrl + '/api/Timesheet/GetProjectDropdownValuesForFilter',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                   
                    var selHTML = "";
                    //Commented By Dipali V On 29th Jan 2021 For Duplicated Placeholder
                    //selHTML += "<option title='Select Project' value='0' selected>Select Project</option>";
                   //End of Commented By Dipali V On 29th Jan 2021 For Duplicated Placeholder
                    for (var i = 0; i < data.length; i++) {
                        var d = data[i];
                        var ProjectID = d.ProjectID;
                        var ProjectName = d.ProjectName;
                        selHTML += "<option title='" + ProjectName + "' value='" + ProjectID + "'>" + ProjectName + "</option>";
                    }
                    $("#cboFilteredProject").html(selHTML);
                    $("#cboFilteredProject").val($("#cboProject").val());
                    document.getElementById('cboFilteredProject').disabled = true;

                    $(".selectpicker").selectpicker('refresh');

                },
                error: function (err) {
                    console.log(err);
                }
            });
        }
        function ProjectFilterDrop_OnChange(ProjectID) {
            
            if (ProjectID == 0) {
                ProjectID = $("#cboFilteredProject").val();
            }
            var taskParameters = {
                intEmployeeID: EmployeeID,
                dtFromDate: StartDate,
                dtToDate: EndDate,
                intIsDefault: 0,
                strWhichTask: "",
                strTaskIDList: "",
                strFilterProjectList: ProjectIDList,
                strFilterTaskTypeList: TaskTypeIDList,
                strFilterTaskCategories: TaskCategoryList,
                strFilterBillable: "",
                strFilterPriorityList: TaskPriorityList,
                strFilterPhaseList: "",
                strFilterMilestoneList: "",
                strFilterSubProjectList: "",
                strFilterModuleList: "",
                strFilterDeliverableList: "",
                strFilterTaskStatus: TaskStatusList,
                FilterProjectID: ProjectID,
            }
            $.ajax({
                url: strUrl + '/api/Timesheet/GetTaskListFromAdvanceSearch',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                   // debugger;
                    var selHTML = "";
                    selHTML += "<option title='Select Task' value='0' selected>Select Task</option>";
                    for (var i = 0; i < data.length; i++) {
                        var d = data[i];
                        var TaskID = d.TaskID;
                        var TaskName = d.TaskName;
                        selHTML += "<option title='" + TaskName + "' value='" + TaskID + "'>" + TaskName + "</option>";

                    }
                    $("#cboTasks").html(selHTML);

                    //$(".selectpicker").selectpicker('refresh');

                },
                error: function (err) {
                    console.log(err);
                }
            });
        }
        function PlotFilterTaskList() {
            $("#cboTasks").val("");
            $("#cboSubTasks").val("");
            var taskParameters = {
                intEmployeeID: EmployeeID,
                strFilterProjectList: ProjectIDList,
            }
            $.ajax({
                url: strUrl + '/api/Timesheet/GetProjectDropdownValuesForFilter',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                    
                    var selHTML = "";
                     //Commented By Dipali V On 29th Jan 2021 For Duplicated Placeholder
                    //selHTML += "<option title='Select Project' value='0' selected>Select Project</option>";
                   //End of Commented By Dipali V On 29th Jan 2021 For Duplicated Placeholder
                    for (var i = 0; i < data.length; i++) {
                        var d = data[i];
                        var ProjectID = d.ProjectID;
                        var ProjectName = d.ProjectName;
                        selHTML += "<option title='" + ProjectName + "' value='" + ProjectID + "'>" + ProjectName + "</option>";
                    }
                    $("#cboFilteredProject").html(selHTML);
                    ProjectFilterDrop_OnChange($("#cboFilteredProject").val());
                    SubTasksFilterDrop_OnChange();
                    $(".selectpicker").selectpicker('refresh');

                },
                error: function (err) {
                    console.log(err);
                }
            });

        }
        function StoryPoint_OnChange(objTextBox) {
            
            var Isvalid = 0;
            if (isNaN(objTextBox.value)) {
                showAlert('Please enter numeric value', 'alert-danger');
                objTextBox.value = "0";
                Isvalid = 1;
                return false;
            }
            if (objTextBox.value != "") {
                //if (RestrictNonNumeric(objTextBox) == true) {
                //    showAlert('Please Enter positive numeric value for Story Point', 'alert-danger');
                //    objTextBox.value = "";
                //    return false;
                //}
                if (objTextBox.value < "0") {
                    showAlert('Please Enter only positive numeric value greater than 0 For Story Point', 'alert-danger');
                    objTextBox.value = "0";
                    Isvalid = 1;
                    return false;
                }
                var EntryID = (objTextBox.id).replace((objTextBox.id).substring(0, (objTextBox.id).indexOf("_")), 'Entry');
                var arrData = EntryID.split('_');
                var TaskID = arrData[2];
                var objEntryDate = document.getElementById(EntryID);
                //var TaskID = getNewTaskID(id);
                var taskParameters = {
                    TaskID: TaskID,
                    StoryPoint: objTextBox.value,
                     dtFromDate: objEntryDate.value
                }
                // data = JSON.stringify({ TaskID: TaskID, StoryPoint: objTextBox.value });
                // strResult = AJAXCallWithResult("TS_Scrum_WeeklyTimesheet.aspx/ValidateStoryPoint", data, false);
                $.ajax({
                    url: strUrl + '/api/Timesheet/ValidateStoryPoint',
                    type: "POST",
                    data: JSON.stringify(taskParameters),
                    dataType: "json",
                    contentType: "application/json;charset-utf=8",
                    async: false,
                    beforeSend: function (xhr) {
                        xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                        if (taskParameters) {
                            xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                        }
                    },
                    success: function (data) {
                       
                        if (data != "") {
                            showAlert(data, 'alert-danger');
                           // objTextBox.value = "0";
                            Isvalid = 1;
                          //  return;
                             return false;
                        }
                    },
                    error: function (err) {
                        console.log(err);
                    }
                });

            }
            if (Isvalid == 1) {
                return false;
            } else {
                return true;
            }
        }

        var DATextbox;
        var objDuChRow;
        var totalEnteredHours = 0;
         var hoursChangeValidation = false;
        function Hours_OnChange(objTextBox) {
           
            var Isvalid = 0;
            var versement_each = 0;
            var fn_argument = arguments.length;
            if (objTextBox.Value != "") {
                //debugger;
                var ctrlid = objTextBox.id;
                ctrlid = ctrlid.replace("Duration_", "").split("_");
                
                $("#DivMvTimesheet.HdnTaskwisetotal_" + ctrlid[1]).each(function () {
                    var total= $(this).attr('value');
                });

                //$("#DivMvTimesheet table .HdnTaskwisetotalDeciaml").each(function () {
                //   //debugger;
                //    versement_each += parseFloat(this.value) || 0;

                //});

                var dblColSum;
                dblColSum = 0;
                var objHoursComplete = document.getElementById(objTextBox.id);
                objHoursComplete.value = ConvertToDecimal(objHoursComplete.value);
                objHoursComplete.value = objHoursComplete.value.replace(/:/g, ".");
                var precision = objHoursComplete.value.split(".")[1];
                //if (precision.length == 1) {
                //    precision = '0' + precision;
                //}
                 var ObjOldValue = objHoursComplete.defaultValue.replace(/:/g, ".")
                if (precision > 60) {
                    showAlert('Please enter minutes in two decimal and less than 60.', 'alert-danger','btnSave');
                    Isvalid = 1;
                    //return false;

                }

                if (precision == 60) {
                    objHoursComplete.value = (objHoursComplete.value.split(".")[0] - 0) + 1;
                    Hours_OnChange(objTextBox);
                    return false;
                }

               
               
                DATextbox = objTextBox.id;

                if (objHoursComplete.value.indexOf(".") == -1) {
                    showAlert('Please enter duration in hh:mm format.', 'alert-danger');
                    Isvalid = 1;
                    objHoursComplete.value = objHoursComplete.value.replace(".", ":");
                    return false;
                }

               // debugger;
                if ((objHoursComplete.value - 0) >= 0 && (objHoursComplete.value - 0) <= intMaxEntry) {

                } else {
                    //showAlert('The Range of Actual Working Hours is [0.00 to ' + intMaxEntry.toFixed(2) + ']', 'alert-danger');
                     showAlert('You can not enter more than ' + intMaxEntry.toFixed(2) + ' hours a day.', 'alert-danger');
                    Isvalid = 1;
                    //Added By Chetan M on 17 March 2021 to clear the value after alert
                    objTextBox.value = ObjOldValue;
                    //End of Added By Chetan M on 17 March 2021 to clear the value after alert
                    objTextBox.value = objHoursComplete.value.replace(".", ":");
                    objTextBox.focus();
                    return false;

                }


                //if (versement_each <= intMaxEntry) {

                //} else {
                //    //showAlert('The Range of Actual Working Hours is [0.00 to ' + intMaxEntry.toFixed(2) + ']', 'alert-danger');
                //    showAlert('You can not enter more than ' + intMaxEntry.toFixed(2) + ' hours a day.', 'alert-danger');
                //    Isvalid = 1;
                //    //Added By Chetan M on 17 March 2021 to clear the value after alert
                //    objTextBox.value = ObjOldValue;
                //    //End of Added By Chetan M on 17 March 2021 to clear the value after alert
                //    objTextBox.value = objHoursComplete.value.replace(".", ":");
                //    //objTextBox.focus();
                //    return false;

                //}

                objHoursComplete.value = (objHoursComplete.value - 0).toFixed(2);
                var ObjNewvalue = objHoursComplete.value;
                var onjNewIndex = objHoursComplete.value.split(".")[0];
                if (onjNewIndex.length == 1) {
                    ObjNewvalue = '0' + ObjNewvalue;
                }
                objHoursComplete.value = ObjNewvalue;
               

                var EntryID = (objTextBox.id).replace((objTextBox.id).substring(0, (objTextBox.id).indexOf("_")), 'Entry');
                var arrData = EntryID.split('_')
                var ProjectID = arrData[1];
                var TaskID = arrData[2];
                var SubTaskTypeID = arrData[3];
                var objEntryDate = document.getElementById(EntryID);
                var objIsTaskComplete = document.getElementById('IsTaskComplete_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                var IsTaskCompleteCheck = 0;
                var RestrictByMinHours = document.getElementById('RestrictByMinHours_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                if (objIsTaskComplete != null)
                    IsTaskCompleteCheck = objIsTaskComplete.value;

                objDuChRow = (objTextBox.id).replace((objTextBox.id).substring(0, (objTextBox.id).indexOf("_")), 'txtDuChRow');
                
                if (RestrictByMinHours != null) {
                    if (RestrictByMinHours.value == 1) {
                        if (GlobalHoursFlag == 1) {
                            var minutes = objTextBox.value.split('.');
                            var p = minutes[0];
                            var dec = minutes[1];
                            if (dec == undefined) { dec = 0; }
                            d = (dec - 0) / 60 + (p - 0);
                        }
                        else {
                            var d = objTextBox.value;
                        }
                        if ((((d - 0) / MinDAEntry) - 0).toFixed(0) != ((d - 0) / MinDAEntry)) {
                            showAlert('Please enter hours complete in multiples of ' + MinDAENtryDisplay, 'alert-danger');
                            Isvalid = 1;
                            //return false;
                        }
                     <%--   if ((((objTextBox.value - 0) / <%=CommonFunctions.Application.MinHoursForDAEntry%>) - 0).toFixed(0) != ((objTextBox.value - 0) / <%=CommonFunctions.Application.MinHoursForDAEntry%>)) {
                            showAlert('Please enter hours complete in multiples of ' + <%=CommonFunctions.Application.MinHoursForDAEntry%>, 'alert-danger');
                            Isvalid = 1;
                            //return false;
                           
                        }--%>
                    }
                }
               totalEnteredHours = objHoursComplete.value;
                if (ObjOldValue != ObjNewvalue) {
                    var taskParameters = {
                        intEmployeeID: EmployeeID,
                        dtFromDate: objEntryDate.value,
                        ProjectID: ProjectID,
                        TaskID: TaskID,
                        SubTaskTypeID: SubTaskTypeID,
                        Duration: objHoursComplete.value,
                        //Added By Dipali V On 22nd March 2021 For Get Total of Task
                        TotalDuration: totalEnteredHours,
                         //End of Added By Dipali V On 22nd March 2021 For Get Total of Task
                        IsTaskComplete: IsTaskCompleteCheck,
                         Flag:"Responsive"
                    }
                    $.ajax({
                        url: strUrl + '/api/Timesheet/ValidateDA',
                        type: "POST",
                        data: JSON.stringify(taskParameters),
                        dataType: "json",
                        contentType: "application/json;charset-utf=8",
                        async: false,
                        beforeSend: function (xhr) {
                            xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                            if (taskParameters) {
                                xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                            }
                        },
                        success: function (data) {
                            totalEnteredHours = 0;
                            hoursChangeValidation = false;;
                            if (data != "") {
                                if (data.indexOf('$$') >= 0) {
                                    var oldValue = objHoursComplete.value;
                                    var arrValue = data.split('$$');
                                    showAlert(arrValue[1], 'alert-danger');
                                     //Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                          
                                    hoursChangeValidation = true;
                                    //End of Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                          
                                    // objHoursComplete.value = oldValue - arrValue[0];
                                    if (arrValue[0] < 0) {
                                        objHoursComplete.value = '0.00';
                                    }
                                    if (((oldValue - 0) - (arrValue[0] - 0)) <= 0)
                                        objHoursComplete.value = '0.00';
                                    Isvalid = 1;
                                    //return false;

                                }
                                else if (data.indexOf('@@') >= 0) {
                                    objHoursComplete.value = "";
                                    var arrValue = data.split('@@');
                                    showAlert(arrValue[1], 'alert-danger');
                                     //Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                          
                                    hoursChangeValidation = true;
                                     //End of Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                          
                                    if (arrValue[0] == 3 || arrValue[0] == 6 || arrValue[0] == 7) {
                                        if (objIsTaskComplete != null) {
                                            objIsTaskComplete.value = 0;
                                        }
                                    }
                                    Isvalid = 1;
                                    // return false;

                                }
                                else if (data.indexOf('##') >= 0) {
                                    var arrValue = data.split('##');
                                    if (arrValue[0] == 1) {
                                        showAlert(arrValue[1], 'alert-danger');
                                        Isvalid = 1;
                                        //Added & Commented By Dipali V On 15th march 2021 For Refresh Issue
                                        //objHoursComplete.value = "00.00";
                                        objHoursComplete.value = ObjOldValue;
                                         //Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                                        hoursChangeValidation = true;
                                         //End of Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                          
                                        //End of Added & Commented By Dipali V On 15th march 2021 For Refresh Issue

                                        // return false;

                                    }
                                    else if (arrValue[0] == 0) {
                                        if (fn_argument == 1) {
                                            if (document.getElementById(objDuChRow).value == 0) {
                                                if (Isvalid == 0 && objHoursComplete.value != "00.00") {
                                                    $("#ConfirmMessagemodalinfo").modal('show');
                                                    $("#ConfirmationMsg").html(arrValue[1]);
                                                }
                                            }
                                        }
                                    }
                                }
                                else {
                                   
                                    if (ObjOldValue == ObjNewvalue) { }
                                    else {
                                        showAlert(data, 'alert-danger','btnSave');
                                        //Added & Commented By Dipali V On 15th march 2021 For Refresh Issue
                                        //objHoursComplete.value = "00.00";
                                        objHoursComplete.value = ObjOldValue;
                                         //Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                                        hoursChangeValidation = true;
                                       //End of Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                          
                                        //End of Added & Commented By Dipali V On 15th march 2021 For Refresh Issue
                                        Isvalid = 1;

                                        //return 0;
                                    }


                                }
                            }
                            else {
                                hoursChangeValidation = false;
                            }
                            //Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                            //if (hoursChangeValidation == true ) {
                            //    hoursChangeValidation = false;
                            //}
                             //End of Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                        },
                        error: function (err) {
                            //alert("");
                            console.log(err);
                        }
                    });
                }
                if (Isvalid == 1) {
                   
                    objHoursComplete.value = objHoursComplete.value.replace(".", ":");
                  
                    return false;
                }
                else {
                    objHoursComplete.value = objHoursComplete.value.replace(".", ":");
                 
                    return true
                }
            }
        }

        function SubTasksFilterDrop_OnChange() {
            var ProjectID = $("#cboFilteredProject option:selected").val();
            var TaskID = $("#cboTasks option:selected").val();
            var taskParameters = {
                ProjectID: ProjectID,
                TaskID: TaskID,
            }
            $.ajax({
                url: strUrl + '/api/Timesheet/GetSubTaskList',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                    var selHTML = "";
                     //Commented & Added By Dipali V On 19th Dec 2021 For Duplicate Placeholder
                    selHTML += "<option title='Select Sub-Task Type' value='0' selected>Select Sub-Task Type</option>";
                   //End of Commented & Added By Dipali V On 19th Dec 2021 For Duplicate Placeholder
                    for (var i = 0; i < data.length; i++) {
                        var d = data[i];
                        var SubTaskTypeID = d.SubTaskTypeID;
                        var SubTaskType = d.SubTaskType;
                        selHTML += "<option title='" + SubTaskType + "' value='" + SubTaskTypeID + "'>" + SubTaskType + "</option>";
                    }
                    $("#cboSubTasks").html(selHTML);
                    // $(".selectpicker").selectpicker('refresh');

                },
                error: function (err) {
                    console.log(err);
                    window.location.href = "../../General/ErrorPage.aspx?Mode=AJAXError&Error=" + err + ""
                }
            })
        }

        function SendConfirmationResponse(response) {
          
            var objDATextbox = document.getElementById(DATextbox);
            if (response == 0) {
               if (objDATextbox.defaultValue != "" || objDATextbox.defaultValue != "00:00") {
                    objDATextbox.value = objDATextbox.defaultValue;
                }
                else {
                    objDATextbox.value = "";
                }
            }
            else {
                document.getElementById(objDuChRow).value = 1;
            }
        }

        function ReloadData(ProxyResourceID) {
            
            if (ProxyResourceID == 0)
                ProxyResourceID = EmployeeID;
            else
                EmployeeID = ProxyResourceID;
            var taskParameters = {
                intEmployeeID: ProxyResourceID,
                dtFromDate: StartDate,
                dtToDate: EndDate,

            }
            StartLoader("#bodyTSEntryMobile");
            $.ajax({
                url: strUrl + '/api/Timesheet/GetMobileHeaderList',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                    
                    var Timesheet = data;

                    plotHeaderSection(Timesheet);
                    SelectedDay(displayDate);
                    // name.substring(0, 3);
                    //Added By Dipali V On 20th March 2019 For Display Date
                    $(".YM_label").text(SelectedMonthName.substring(0, 3) + "-" + SelectedYearName)
                    //End of Added By Dipali V On 20th March 2019 For Display Date
                    StopAjaxLoader("#bodyTSEntryMobile");
                },
                error: function (err) {
                    console.log(err);
                }
            })
        }
        function GetFilterResultCount() {
            
            ProjectIDList = "";
            ProjectIDList = $("#cboProject option:selected").val();

            if (ProjectIDList == "0") {
                $('#entryfiltermodalinfo').modal('hide');
                showAlert("Please select atleast one Project.", "alert-danger");

                return false;
            }
            else {
                $('#entryfiltermodalinfo').modal('show');
            }

            TaskCategoryList = "";
            $("#cboTaskCategory").find("option:selected").each(function () {
                
                if ($(this).val() != 0) {
                    if (TaskCategoryList == "") {
                        TaskCategoryList += $(this).val().toString();
                    }
                    else {
                        TaskCategoryList += "," + $(this).val().toString();
                    }

                }

            });

            TaskTypeIDList = "";
            $("#cboTaskTypes").find("option:selected").each(function () {

                if ($(this).val() != 0) {
                    if (TaskTypeIDList == "") {
                        TaskTypeIDList += $(this).val().toString();
                    }
                    else {
                        TaskTypeIDList += "," + $(this).val().toString();
                    }
                }
            });

            TaskStatusList = "";
            $("#cboTaskStatus").find("option:selected").each(function () {

                if ($(this).val() != 0) {
                    if (TaskStatusList == "") {
                        TaskStatusList += $(this).val().toString();
                    }
                    else {
                        TaskStatusList += "," + $(this).val().toString();
                    }
                }
            });

            TaskPriorityList = "";
            $("#cboTaskPriority").find("option:selected").each(function () {
                

                if ($(this).val() != 0) {
                    if (TaskPriorityList == "") {
                        TaskPriorityList += $(this).val().toString();
                    }
                    else {
                        TaskPriorityList += "," + $(this).val().toString();
                    }
                }


            });

            var taskParameters = {
                intEmployeeID: EmployeeID,
                dtFromDate: StartDate,
                dtToDate: EndDate,
                intIsDefault: IsDefault,
                strWhichTask: "",
                strTaskIDList: "",
                strFilterProjectList: ProjectIDList,
                strFilterTaskTypeList: TaskTypeIDList,
                strFilterTaskCategories: TaskCategoryList,
                strFilterBillable: "",
                strFilterPriorityList: TaskPriorityList,
                strFilterPhaseList: "",
                strFilterMilestoneList: "",
                strFilterSubProjectList: "",
                strFilterModuleList: "",
                strFilterDeliverableList: "",
                strFilterTaskStatus: TaskStatusList,
            }
            $.ajax({
                url: strUrl + '/api/Timesheet/GetFilterResultCount',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                    $("#FilterResultMsg").html("Your filter result returned " + data + " records. Do you want to view them?");
                    if (data == 0) {
                        $("#AdvanFilterNo").attr("disabled", "disabled");
                        $("#AdvanFilterYes").attr("disabled", "disabled")
                    } else {
                        $("#AdvanFilterNo").removeAttr("disabled", "");
                        $("#AdvanFilterYes").removeAttr("disabled", "")
                    }
                },
                error: function (err) {
                    console.log(err);
                }
            });


        }
        function FilterTaskFromList() {
            
            TaskIDList = "";
            SubtaskTypeList = "";
            $("#cboTasks").find("option:selected").each(function () {

                if ($(this).val() != 0) {
                    if (TaskIDList == "") {
                        TaskIDList += $(this).val().toString();
                    }
                    else {
                        TaskIDList += "," + $(this).val().toString();
                    }
                }
            });
            //var SubtaskTypeList = $("#SubtaskTypeList option:selected").val();
            $("#cboSubTasks").find("option:selected").each(function () {

                if ($(this).val() != 0) {
                    if (SubtaskTypeList == "") {
                        SubtaskTypeList += $(this).val().toString();
                    }
                    else {
                        SubtaskTypeList += "," + $(this).val().toString();
                    }
                }
            });

            if (TaskIDList == "0" || TaskIDList == "") {
                showAlert("Please select atleast one task.", "alert-danger");
                return false;
            }
            // if (SubtaskTypeList == "0" || SubtaskTypeList =="") {
            //    showAlert("Please select atleast one task.", "alert-danger");
            //    return false;
            //}

            IsDefault = 1;
            plotDailyTaskList();
            $("#Mv_createproject").modal('hide');
            $("#Mvfilterpanel").removeClass("in");
            $(".filter button").attr('aria-expanded', 'false');


        }



        function plotHeaderSection(headerList) {
            
            $("#divWeekRow").html("");
            var strHTML = "";
            var Flag = 0;
            strHTML += '<div class="col-xs-1" id="prev" onclick="PreviousWeek()"><i class="fas fa-caret-left left"></i></div>';
            strHTML += '<div class="col-xs-10 weektable-wrapper">';
            strHTML += '<table class="table table table-stripped">';
            strHTML += '<tbody id="tbodyWeek">';

            strHTML += "<tr>";
            for (var i = 0; i < headerList.length; i++) {
               
                var header = headerList[i];
                var EntryDate = header.EntryDate;
                var DayName = header.DayName;
                var IsWorking = header.IsWorking;
                var Day = header.Day;
                var MonthName = header.MonthName;
                var Year = header.Year;
                var DayNameFirst = header.DayNameFirst;
                var CurrentDate = header.CurrentDate;
                var IsTodayDate = header.IsTodayDate;
                if (i == 0) { StartDate = CurrentDate };
                if (i == headerList.length - 1) { EndDate = CurrentDate };
                if (IsTodayDate == 1) {
                    displayDate = CurrentDate;
                }
               
                if (IsTodayDate == 1) {
                    if (IsWorking == 1 || IsWorking == 3) {
                        strHTML += '<th style="color: red;" id="th_' + CurrentDate + '" class="activeday datepicker" data-bs-toggle="tooltip" title="' + Day + " " + MonthName + " " + Year + '" onclick=SelectedDay("' + CurrentDate + '",this,"'+ MonthName +'")>' + DayNameFirst + '<span class="YM_label"  id="Selected_' + CurrentDate + '"></span><span>' + Day + '</span></th>';
                    }
                    else {
                        strHTML += '<th id="th_' + CurrentDate + '" class="activeday datepicker" data-bs-toggle="tooltip" title="' + Day + " " + MonthName + " " + Year + '" onclick=SelectedDay("' + CurrentDate + '",this,"'+ MonthName +'")>' + DayNameFirst + '<span class="YM_label" id="Selected_' + CurrentDate + '"></span><span>' + Day + '</span></th>';
                    }

                }
                else {
                    if (IsWorking == 1 || IsWorking == 3) {
                        strHTML += '<th style="color: red;" id="th_' + CurrentDate + '" class="datepicker" data-bs-toggle="tooltip" title="' + Day + " " + MonthName + " " + Year + '" onclick=SelectedDay("' + CurrentDate + '",this,"'+ MonthName +'")>' + DayNameFirst + '<span class="YM_label" id="Selected_' + CurrentDate + '"></span><span>' + Day + '</span></th>';
                    }
                    else {
                        strHTML += '<th id="th_' + CurrentDate + '" class="datepicker" data-bs-toggle="tooltip" title="' + Day + " " + MonthName + " " + Year + '" onclick=SelectedDay("' + CurrentDate + '",this,"'+ MonthName +'")>' + DayNameFirst + '<span class="YM_label" id="Selected_' + CurrentDate + '"></span><span>' + Day + '</span></th>';
                    }
                }
            }
            //if (Flag == 0) {
            //    displayDate = StartDate;
            //}
            strHTML += '</tr>';
            strHTML += '</tbody>';
            strHTML += '</table>';
            strHTML += '</div>';
            strHTML += '<div class="col-xs-1" id="next" onclick="NextWeek()"><i class="fas fa-caret-right right"></i></div>';
            $("#divWeekRow").html(strHTML);

        }


        function SelectedDay(CurrentDate, element,MonthName) {

            if (element != undefined) {
                $(".mobview_weektablehead tr th").each(function () {
                    
                    $(this).removeClass("activeday");
                })
                //element.addClass("activeday");
                element.classList.add("activeday");
            }
            
            SelectedDate = CurrentDate;
            //Added By Dipali V On 20th March 2019 For Display Date
            var SelectednewDate = new Date(CurrentDate);
            //var sd = SelectedDate.getDate();
            //var sm = SelectedDate.getMonth() + 1;
            //var sy = SelectedDate.getFullYear();
            AllmonthNames = ["January", "February", "March", "April", "May", "June",
                "July", "August", "September", "October", "November", "December"
            ];
            SelectedMonthName = AllmonthNames[SelectednewDate.getMonth()];
            SelectedYearName = SelectednewDate.getFullYear();
            /// Added By reshma Chavan on 25 June 2021 For Showing Correct month name label
            if (MonthName != undefined) {
                SelectedMonthName = MonthName;              
                $(".YM_label").text(SelectedMonthName.substring(0, 3) + "-" + SelectedYearName)
            } else {
                $(".YM_label").text(SelectedMonthName.substring(0, 3) + "-" + SelectedYearName);
            }
            ///End of  Added By reshma Chavan on 25 June 2021 For Showing Correct month name label
           // $("#Selected_07/01/2021").text(SelectedMonthName + "-" + SelectedYearName)
            //End of Added By Dipali V On 20th March 2019 For Display Date
            IsDefault = 0;
            SubtaskTypeList = "";
            TaskIDList = "";
            plotDailyTaskList();
            GetExpectedActualHours();


        }

        function GetExpectedActualHours() {
            
            var taskParameters = {
                dtFromDate: StartDate,
                dtToDate: EndDate,
                intEmployeeID: EmployeeID,
            }
            $.ajax({
                url: strUrl + '/api/Timesheet/BindWeekDays',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                async: false,
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                   
                    //PlotWeekDays(data);
                    for (var i = 0; i < data.length; i++) {
                        var weekDays = data[i];
                        var AllTotal = weekDays.AllTotal;
                        var ExpectedHours = weekDays.ExpectedHours;
                        var CurrentDate = weekDays.CurrentDate;
                        var Total = weekDays.Total;
                        if (AllTotal != '0.00') {
                            IsTaskList = 1;
                        }
                        else {
                            IsTaskList = 0;
                        }
                        if (SelectedDate == CurrentDate) {
                            //Added by Chetan M on 12 March 2021 for conversion of work hour 7.60 to 8
                            var precision = Total.split(".")[1];
                            if (precision == 60) {
                                Total = (Total.split(".")[0] - 0) + 1;
                            }
                            //End of Added by Chetan M on 12 March 2021 for conversion of work hour 7.60 to 8
                            $("#fltActualHours").html(ConvertToDecimal(Total) + " Hr");
                        }
                    }
                },
                error: function (err) {
                    console.log(err);
                }
            });
        }

        function plotDailyTaskList() {
           
            var taskParameters = {
                intMobileView: 1,
                intEmployeeID: EmployeeID,
                dtFromDate: SelectedDate,
                dtToDate: "",
                intIsDefault: IsDefault,
                strWhichTask: "",
                strTaskIDList: TaskIDList,
                strFilterProjectList: "",
                strFilterTaskTypeList: "",
                strFilterTaskCategories: "",
                strFilterBillable: "",
                strFilterPriorityList: "",
                strFilterPhaseList: "",
                strFilterMilestoneList: "",
                strFilterSubProjectList: "",
                strFilterModuleList: "",
                strFilterDeliverableList: "",
                strFilterTaskStatus: "",
                SubTaskTypeList: SubtaskTypeList
            }
            StartLoader("#bodyTSEntryMobile");
            $.ajax({
                url: strUrl + '/api/Timesheet/GetTaskListDayView',
                type: "POST",
                data: JSON.stringify(taskParameters),
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (taskParameters) {
                        xhr.setRequestHeader("Params", encryptString(isJson(taskParameters) ? taskParameters : JSON.stringify(taskParameters)));
                    }
                },
                success: function (data) {
                    var timesheetLists = data.timesheetLists;
                    PlotList(timesheetLists)
                    StopAjaxLoader("#bodyTSEntryMobile");
                    $("[data-bs-toggle=popover]").click(function (i, obj) {

                        $(this).popover({
                            html: true,
                            content: function () {
                                var id = $(this).attr('id')
                                return $('#popover-content-' + id).html();

                            }
                        });
                    });

                    //alert(this.id);
                  

                    $(document).on('click', '.close', function () {
                     
                        var clickedId = $(this).attr('id');
                        //alert(clickedId);
                        // $('.face').hide();
                        $('.popover').removeClass("in");
                        $('.popover').hide();
                        //  var id = this.id.split("close-")[1];
                        ////$('#popover-content-' + id).parent().hide();
                        // $("#popover-content-" + id).hide();
                    })

                    //$(this).parent().hide();

                },
                error: function (err) {
                    console.log(err);

                }
            })
        }
        var TimesheetID = 0;
        var IsTaskList = 0;
        function PlotList(TaskList) {
            
            $("#DivMvTimesheet").html("");
            //IsTaskList = 0;
            var strHTML = "";
            var ActualDurationDayWise = 0.0;
            if (TaskList.length == 0) {
                IsTaskList = 0;

            }
            else {
                //IsTaskList = 1;
                for (var i = 0; i < TaskList.length; i++) {
                    var task = TaskList[i];
                    var TaskID = task.TaskID;
                    var TaskName = task.TaskName;
                    var SubTaskType = task.SubTaskType;
                    var ProjectID = task.ProjectID;
                    var ProjectName = task.ProjectName;
                    var Description = task.Description;
                    var Duration = ConvertToDecimal(task.Duration);
                    var DayName = task.DayName;
                    var ActualWork = ConvertToDecimal(task.ActualWork);
                    var TaskActualWork = ConvertToDecimal(task.TaskActualWork);
                    var ActualStartDate = task.ActualStartDate;
                    var ActualEndDate = task.ActualEndDate;
                    var ActualPercentComplete = task.ActualPercentComplete;
                    var ResourcePercentComplete = task.ResourcePercentComplete;
                    var IsTaskComplete = task.IsTaskComplete;
                    var WhichTask = task.WhichTask;
                    var SubTaskTypeID = task.SubTaskTypeID;
                    var IsProject = task.IsProject;
                    var Percentage = task.Percentage;
                    var Tasknotes = task.Tasknotes;
                    var StartDate = task.StartDate;
                    var EndDate = task.EndDate;
                    var Work = ConvertToDecimal(task.Work);
                    var MileStone = task.MileStone;
                    var Phase = task.Phase;
                    var SubProjectName = task.SubProjectName;
                    var DeliverableName = task.DeliverableName;
                    var ModuleName = task.ModuleName;
                    var Issue = task.Issue;
                    var DAID = task.DAID;
                    var StoryPoint = task.StoryPoint;
                    var IsAgileProject = task.IsAgileProject;
                    var ResourceLevelTaskCompletion = task.ResourceLevelTaskCompletion;
                    var ApplyEffortDistribution = task.ApplyEffortDistribution;
                    var StatusFlag = task.StatusFlag;
                    var AllowToResubmit = task.AllowToResubmit;
                    var RestrictByMinHours = task.RestrictByMinHours;
                    
                    //TaskActualWork
                    //alert(RestrictByMinHours);
                    //
                    //alert(task.Duration);
                    if (task.ActualWork != 0) {
                        IsTaskList = 1;
                    }


                    TimesheetID = task.TimesheetID;
                    if (Percentage > 100) {
                        strHTML += '<div class="timesheetentrycard"><table class="table progressred">';
                    }
                    else if (Percentage > 0 && Percentage <= 100) {
                        strHTML += '<div class="timesheetentrycard"><table class="table progressgreen">';
                    }
                    else {
                        strHTML += '<div class="timesheetentrycard"><table class="table">';
                    }

                    ActualDurationDayWise = ActualDurationDayWise + parseFloat(Duration)

                    //alert(ActualDurationDayWise);
                    strHTML += '<tbody>';
                    strHTML += '<tr>';
                    strHTML += '<td class="tbl-projecttitletd">';
                    strHTML += ' <div class="tbl-projecttitle">' + ProjectName + '</div>';
                    strHTML += '</td>';
                    strHTML += '<td>';
                    if (Description != "") {
                        strHTML += '<span class="mvnotelisticon"><i data-bs-toggle="collapse" data-bs-target="#mventryrdescriptionbox_' + TaskID + '_' + SubTaskTypeID + '" aria-expanded="false" class="far fa-list-alt"></i></span>';
                    }


                    strHTML += '<div class="dropdown pull-right ml-1">';
                    strHTML += '<img class="pull-right infopopup" src="../../../Whizible2.0-new/dist/img/exclaim.svg" width="13px"  data-bs-toggle="popover" data-container="body" data-placement="bottom" type="button" data-html="true"  id="' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '"> ';
                    strHTML += '<div id="popover-content-' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" class="dropdown-menu timeinfopopup" >';
                    //strHTML += '<div class="arrow-left"></div>';
                    strHTML += '<div class="projecttaskinfo_tooltipbox">';
                    strHTML += '<button type="button" class="close" data-bs-toggle="collapse" aria-expanded="false" >';
                    strHTML += '<img width="20px" src="../../../Whizible2.0-new/dist/img/close-gray.svg" class="close" id="close-' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '"></button>';
                    strHTML += '<div class="PTItooltipbox_hading">';
                    strHTML += '' + ProjectName + '';
                    strHTML += '<br />';
                    //if (SubTaskType != "") {
                    //    strHTML += '<span class="taskname">' + TaskName + '/' + SubTaskType + '</span>';
                    //}
                    //else {
                       strHTML += '<span class="taskname">' + TaskName + '</span>';
                    //}
                    if (SubTaskType != "") {
                        strHTML += '<p>' + SubTaskType + '</p>';
                    }
                    strHTML += '</div>';
                    strHTML += '<p>' + Tasknotes + '</p>';
                    strHTML += '<div class="projecttaskinfo_tooltipbox_schedule">';
                    if (StartDate != "") {
                        strHTML += '<div class="row">';
                        strHTML += '<div class="col-xs-5">Start Date:</div>';
                        strHTML += '<div class="col-xs-7">' + StartDate + '</div>';
                        strHTML += '</div>';
                    }

                    if (EndDate != "") {
                        strHTML += '<div class="row">';
                        strHTML += '<div class="col-xs-5">End Date:</div>';
                        strHTML += '<div class="col-xs-7">' + EndDate + '</div>';
                        strHTML += '</div>';
                    }

                    strHTML += '<div class="row">';
                    strHTML += '<div class="col-xs-5">Allocated Work:</div>';
                    strHTML += '<div class="col-xs-7">' + Work + '</div>';
                    strHTML += '</div>';
                    strHTML += '<div class="row">';
                    strHTML += '<div class="col-xs-5">Actual Work:</div>';
                    strHTML += '<div class="col-xs-7">' + TaskActualWork + '</div>';
                    strHTML += '</div>';
                    strHTML += '</div>';
                    strHTML += '<hr />';
                    strHTML += '<div class="projecttaskinfo_tooltipbox_schedule">';
                    if (Phase != "") {
                        strHTML += '<div class="row">';
                        strHTML += '<div class="col-xs-5">Phase:</div>';
                        strHTML += '<div class="col-xs-7">' + Phase + '</div>';
                        strHTML += '</div>';
                    }
                    if (MileStone != "") {
                        strHTML += '<div class="row">';
                        strHTML += '<div class="col-xs-5">Milestone:</div>';
                        strHTML += '<div class="col-xs-7">' + MileStone + '</div>';
                        strHTML += '</div>';
                    }
                    if (SubProjectName != "") {
                        strHTML += '<div class="row">';
                        strHTML += '<div class="col-xs-5">Sub Project:</div>';
                        strHTML += '<div class="col-xs-7">' + SubProjectName + '</div>';
                        strHTML += '</div>';
                    }
                    if (ModuleName != "") {
                        strHTML += '<div class="row">';
                        strHTML += '<div class="col-xs-5">Module:</div>';
                        strHTML += '<div class="col-xs-7">' + ModuleName + '</div>';
                        strHTML += '</div>';
                    }
                    if (DeliverableName != "") {
                        strHTML += '<div class="row">';
                        strHTML += '<div class="col-xs-5">Deliverable:</div>';
                        strHTML += '<div class="col-xs-7">' + DeliverableName + '</div>';
                        strHTML += '</div>';
                    }
                    if (Issue != "") {
                        strHTML += '<div class="row">';
                        strHTML += '<div class="col-xs-5">Issue:</div>';
                        strHTML += '<div class="col-xs-7">' + Issue + '</div>';
                        strHTML += '</div>';
                    }
                    strHTML += '</div>';
                    strHTML += '</div>';
                    strHTML += '</div>';
                    strHTML += '</div>';
                    strHTML += '</td>';
                    strHTML += '</tr>';
                    strHTML += '<tr>';
                    strHTML += '<td>';
                    strHTML += '<div class="subtasklistcolumn">';
                    strHTML += '<div class="subtasklist">';
                    if (StatusFlag == 'J') {

                        strHTML += '<span style="color: red;" class="more">' + TaskName + '</span>';
                    }
                    else {

                        strHTML += '<span class="more">' + TaskName + '</span>';
                    }
                    strHTML += '</div>';
                    if (SubTaskType != "") {
                        strHTML += ' <div class="subtasklist">';
                        if (StatusFlag == 'J') {
                            strHTML += '<span style="color: red;" class="more">' + SubTaskType + '<span>';
                        }
                        else {
                            strHTML += '<span class="more">' + SubTaskType + '<span>';
                        }
                        strHTML += '</div>';
                    }

                    strHTML += '</div>';
                    strHTML += '</td>';
                    strHTML += '<td>';
                    strHTML += '<div class="Mv_timeentryfield">';
                    strHTML += '<span class="timeno">';
                    strHTML += '<div class="timenodropdown">';
                    strHTML += '<input id="Entry_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" type="hidden" value="' + SelectedDate + '" name="">';
                    strHTML += '<input id="IsTaskComplete_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" type="hidden" value="' + IsTaskComplete + '" name="IsTaskComplete">';
                    strHTML += '<input id="WorkComplete_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" class="timenoinput" type="hidden" value="' + ActualPercentComplete + '" placeholder="' + ActualPercentComplete + '%" name="">'
                    strHTML += '<input id="RestrictByMinHours_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" type="hidden" value="' + RestrictByMinHours + '" name="">';
                   // debugger;
                    //Added By Dipali V On 10th March 2021 For Checking if task Complete then should not allow to fill DA
                    if (IsTaskComplete == "1") {
                        strHTML += '<input id="Duration_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '"  maxlength="5" class="timenoinput collapsed" type="text" value="' + Duration + '" onkeypress="return isNumber(event,this.value,this)" placeholder="00:00" name=""  data-bs-toggle="collapse" data-bs-target="#' + TaskID + '" aria-expanded="false" autocomplete="off" readonly>';
                    } else {
                        if (StatusFlag == 'R' || StatusFlag == 'V') {
                            strHTML += '<input id="Duration_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '"  maxlength="5" class="timenoinput collapsed" type="text" value="' + Duration + '" onkeypress="return isNumber(event,this.value,this)" placeholder="00:00" name=""  data-bs-toggle="collapse" data-bs-target="#' + TaskID + '" aria-expanded="false" autocomplete="off" readonly>';
                        }
                        else {
                            strHTML += '<input id="Duration_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" OnBlur=Hours_OnChange(this);  maxlength="5" class="timenoinput collapsed" type="text" value="' + Duration + '" onkeypress="return isNumber(event,this.value,this)" placeholder="00:00" name=""  data-bs-toggle="collapse" data-bs-target="#mventryrdescriptionbox_' + TaskID + '_' + SubTaskTypeID + '" autocomplete="off" aria-expanded="false">';
                        }
                    }
                    

                    strHTML += '<input id="txtDuChRow_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" type="hidden" value="0" name="">';
                    strHTML += '<input type="hidden" name="hdnTaskDataDaily" id="hdnTaskDataDaily" value="' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" />';
                    strHTML += '<input id="DA_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" type="hidden" value="' + DAID + '" name="">';
                    strHTML += '<input id="ResourceLevelTaskCompletion_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" type="hidden" value="' + ResourceLevelTaskCompletion + '" name="">';
                     strHTML += '<input class="HdnTaskwisetotal_' + TaskID + '" type="hidden" value="' + Duration + '" name="">';
                    strHTML += '<input class="HdnTaskwisetotalDeciaml" type="hidden" value="' + converttodeciamlfromhrs(Duration) + '" name="" id="DurationNew_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '">';

                    strHTML += '</div>';
                    strHTML += '<span class="selecttimeno">';
                    if (IsAgileProject == 1) {
                        if (IsTaskComplete == "1") {
                            strHTML += '<input type="text" value="' + StoryPoint + '" placeholder="Story Points" OnBlur=StoryPoint_OnChange(this); id="StoryPoint_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" name=""  data-bs-toggle="collapse" onkeypress="return isNumberSP(event,this.value,this)" data-bs-target="#" aria-expanded="false" readonly>';
                        }
                        else {
                            if (StatusFlag == 'R' || StatusFlag == 'V') {
                                strHTML += '<input type="text" value="' + StoryPoint + '" placeholder="Story Points" OnBlur=StoryPoint_OnChange(this); id="StoryPoint_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" name=""  data-bs-toggle="collapse" onkeypress="return isNumberSP(event,this.value,this)" data-bs-target="#" aria-expanded="false" readonly>';
                            }
                            else {
                                strHTML += '<input type="text" value="' + StoryPoint + '" placeholder="Story Points" OnBlur=StoryPoint_OnChange(this); id="StoryPoint_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" name=""  data-bs-toggle="collapse" onkeypress="return isNumberSP(event,this.value,this)" data-bs-target="#mventryrdescriptionbox_' + TaskID + '_' + SubTaskTypeID + '" aria-expanded="false" autocomplete="off">';
                            }
                        }
                    }

                    strHTML += '</span ></span > ';
                    strHTML += '<div class="clearfix"></div>';
                    strHTML += '</div>';
                    strHTML += '</td>';
                    strHTML += '</tr>';
                    strHTML += '<tr>';
                    strHTML += '<td colspan="2">';
                    strHTML += '<div id="mventryrdescriptionbox_' + TaskID + '_' + SubTaskTypeID + '" class="notepopupbox collapse">';
                    strHTML += '<p>';
                    strHTML += 'Task Description';
                    strHTML += '<span class="pull-right"><i data-bs-toggle="collapse" data-bs-target="#mventryrdescriptionbox_' + TaskID + '_' + SubTaskTypeID + '" aria-expanded="false" class="fas fa-times ml-1"></i></span>';
                    strHTML += '</p>';
                    if (StatusFlag == 'R' || StatusFlag == 'V') {
                        strHTML += '<textarea class="form-control" maxlength="2000" id="Description_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" onkeypress=limitText(this,2000) readonly>' + Description + '</textarea>';
                    }
                    else {
                        strHTML += '<textarea class="form-control" maxlength="2000" id="Description_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID + '" onkeypress=limitText(this,2000)>' + Description + '</textarea>';
                    }

                    strHTML += '</div>';
                    strHTML += '</td>';
                    strHTML += '</tr>';
                    strHTML += '</tbody>';
                    strHTML += '</table>';
                    strHTML += '</div>';

                    $("#DivMvTimesheet").html(strHTML);

                    var showChar = 30;  // How many characters are shown by default
                    var ellipsestext = "...";
                    var moretext = "Show more >";
                    var lesstext = "< Show less";


                    $('.more').each(function () {
                        var content = $(this).html();

                        if (content.length > showChar) {

                            var c = content.substr(0, showChar);
                            var h = content.substr(showChar, content.length - showChar);

                            var html = c + '<span class="moreellipses">' + ellipsestext + '&nbsp;</span><span class="morecontent"><span>' + h + '</span>&nbsp;&nbsp;<a href="#" class="morelink">' + moretext + '</a></span>';

                            $(this).html(html);
                        }

                    });

                    $(".morelink").click(function () {
                        if ($(this).hasClass("less")) {
                            $(this).removeClass("less");
                            $(this).html(moretext);
                        } else {
                            $(this).addClass("less");
                            $(this).html(lesstext);
                        }
                        $(this).parent().prev().toggle();
                        $(this).prev().toggle();
                        return false;
                    });
                }
                //$("#fltActualHours").html(ActualDurationDayWise.toFixed(2) + " Hr");
            }
        }

        $('body').on('click', function (e) {
            $('[data-toggle="dropdown"]').each(function (e) {
                // hide any open popovers when the anywhere else in the body is clicked
                if (!$(this).is(e.target) && $(this).has(e.target).length === 0 && $('.dropdown .dropdown-menu').has(e.target).length === 0) {
                    $(".dropdown-menu").removeClass('show');
                }
            });
        });
        function Save_OnClick() {
            
            var isValid = 0;
            var versement_each = 0;
            var intMaxEntry = 24;
            var daParams = [];
            totalEnteredHours = 0;
            var hdnTaskData = document.getElementsByName("hdnTaskDataDaily");
            for (var i = 0; i < hdnTaskData.length; i++) {
                var arrTaskData = hdnTaskData[i].value.split("_");
                var ProjectID = arrTaskData[0];
                var TaskID = arrTaskData[1];
                var SubTaskTypeID = arrTaskData[2];
                var objEntryDate;
                var objDuration;
                var objDAID;
                var objDescription;
                var txtDuChRow;
                var objIsTaskComplete;
                var objWorkCompleted;
                var objResourceLevelTaskCompletion;
                var objStoryPoint;

                objEntryDate = document.getElementById('Entry_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                objDuration = document.getElementById('Duration_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                objDAID = document.getElementById('DA_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                objDescription = document.getElementById('Description_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                txtDuChRow = document.getElementById('txtDuChRow_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                objIsTaskComplete = document.getElementById('IsTaskComplete_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                var IsTaskCompleteCheck = 0;
                
                if (objIsTaskComplete != null)
                    IsTaskCompleteCheck = objIsTaskComplete.value;

                if (Hours_OnChange(objDuration, 1) == false) {
                    isValid = 1;

                };
                objWorkCompleted = document.getElementById('WorkComplete_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                objResourceLevelTaskCompletion = document.getElementById('ResourceLevelTaskCompletion_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                objStoryPoint = document.getElementById('StoryPoint_' + ProjectID + '_' + TaskID + '_' + SubTaskTypeID);
                //debugger;
                var storypoint = 0;
                if (objStoryPoint != null) {
                    if (StoryPoint_OnChange(objStoryPoint, 1) == false) { isValid = 1;};
                    storypoint = objStoryPoint.value;
                    if (storypoint != 0) {
                        if (objDuration.value == "00:00" && $('#DivMvTimesheet .timenoinput').is('[readonly]') == false) {
                            showAlert('Please Enter Daily Activity', 'alert-danger');
                            //ReloadData(EmployeeID);
                            //objDuration.focus();
                             //Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
  
                            hoursChangeValidation = false;
                               //End of Added By Dipali V On 22nd March 2021 For Getting Alert if Exceed Work 
                          
                                    i
                            isValid = 1;
                        }
                    }
                }
               
                var FlagDuration = false, FlagDescription = false, FlagStoryPoint = false;
                //var Default = objDuration.defaultValue.replace(/:/g, ".");
                var FlagDuration = (objDuration.value != objDuration.defaultValue ? true : false);
                if (objDescription != null && objDuration.value != "00:00") {
                    FlagDescription = (objDescription.value != objDescription.defaultValue ? true : false);
                }
                if (objStoryPoint != null) {
                    if (objDuration.value != "00:00") {
                       
                        FlagStoryPoint = (objStoryPoint.value != objStoryPoint.defaultValue ? true : false);
                    }

                }
                //var Flag2 =
                //if (objDuration.value != objDuration.defaultValue.replace(/:/g, ".")
                //    || (objDescription != null ? objDescription.value != objDescription.defaultValue : true)
                //    || (objStoryPoint != null ? objStoryPoint.value != objStoryPoint.defaultValue : false)
                //)
                if (FlagDuration == true || FlagDescription == true || FlagStoryPoint == true) {
                    //Added By Usha Pandit On 16.03.2021 for timesheetid mismatch issue
                    var curStartDate = '';
                    var curEndDate = '';
                    if ('<%= Request.QueryString("dtFromDate")%>' == "") {
                        curStartDate = StartDate;
                    }
                    else {
                        curStartDate = '<%= Request.QueryString("dtFromDate")%>';
                    }
                    if ('<%= Request.QueryString("dtToDate")%>' == "") {
                        curEndDate = EndDate;
                    }
                    else {
                        curEndDate = '<%= Request.QueryString("dtToDate")%>';
                    }
                    //debugger
                    //End Of Added By Usha Pandit On 16.03.2021 for timesheetid mismatch issue
                    daParams.push({
                        DailyActivityEntryID: objDAID.value,
                        TaskID: TaskID,
                        ProjectID: ProjectID,
                        EmployeeID: EmployeeID,
                        EntryDate: objEntryDate.value,
                        Duration: objDuration.value.replace(/:/g, "."),
                        Description: objDescription.value.replace(/'/g, "''"),
                        SubTasktypeID: SubTaskTypeID,
                        IsDurationChange: txtDuChRow.value,
                        IsTaskComplete: IsTaskCompleteCheck,
                        ActualPercentComplete: objWorkCompleted.value,
                        bitResourceTaskComplete: objResourceLevelTaskCompletion.value,
                        StoryPoint: storypoint,
                        //Added By Usha Pandit On 16.03.2021 for timesheetid mismatch issue
                        dtFromDate: curStartDate,
                        dtToDate: curEndDate,
                        //End Of Added By Usha Pandit On 16.03.2021 for timesheetid mismatch issue
                    });
                }
            }
            console.log(daParams);
            //Added By Dipali V On 20th Feb 2021 For Check Is Any DA Filled 
            var IsAnyDAfilled = $("#fltActualHours").text();
            //End of Added By Dipali V On 20th Feb 2021 For Check Is Any DA Filled
             //Added by Dipali V On 22nd May 2023 
            $("#DivMvTimesheet table .HdnTaskwisetotalDeciaml").each(function () {
                ControlID = this.id;
                ControlID = ControlID.replace('DurationNew', 'Duration');
                versement_each += parseFloat($("#" + ControlID).val()) || 0;
                //versement_each += parseFloat(this.value) || 0;
            });


            if (versement_each <= intMaxEntry) {

            } else {
                //showAlert('The Range of Actual Working Hours is [0.00 to ' + intMaxEntry.toFixed(2) + ']', 'alert-danger');
                setTimeout(function () {
                    showAlert('You can not enter more than ' + intMaxEntry.toFixed(2) + ' hours a day.', 'alert-danger');
                }, 1000);
                Isvalid = 1;
                hoursChangeValidation = true;

            }
             //End of Added by Dipali V On 22nd May 2023 

            if (daParams.length == 0) {
                //Added By Dipali V On 20th Feb 2021 For Check Is Any DA Filled
                if (IsAnyDAfilled == "00:00 Hr" && $('#DivMvTimesheet .timenoinput').is('[readonly]') == false) {
                    if (hoursChangeValidation == false) {
                        //End of Added By Dipali V On 20th Feb 2021 For Check Is Any DA Filled
                        showAlert('Please fill daily activity', 'alert-danger');
                         //hoursChangeValidation = false;
                    }
                    //objDuration.focus();
                }
                isValid = 1;
            }
            if (hoursChangeValidation == true) {
                isValid = 1;
            }
            hoursChangeValidation = false;
           // var Parameter = { '': daParams }
            if (isValid == 0) {
                StartLoader("#bodyTSEntryMobile");
                $.ajax({
                    url: strUrl + '/api/Timesheet/SaveDailyActivity',
                    type: "POST",
                    //Commented and Added By Riddhesh Patil on 3rd April 2023
                    //data: JSON.stringify(Parameter),
                    data: { '': daParams },
                    //End of Commented and Added By Riddhesh Patil on 3rd April 2023
                    dataType: "json",
                    beforeSend: function (xhr) {
                        xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                        //Commented By Riddhesh Patil on 3rd April 2023
                        //if (Parameter) {
                        //    xhr.setRequestHeader("Params", encryptString(isJson(Parameter) ? Parameter : JSON.stringify(Parameter)));
                        //}
                        //Commented By Riddhesh Patil on 3rd April 2023
                    },
                    success: function (data) {
                      
                        //if (data == 1) {
                        showAlert('Daily Activity entered successfully.', 'alert-success', 'btnSave');
                        totalEnteredHours = 0;
                        IsDefault = 0;
                        ///SubtaskTypeList = "";
                        TaskIDList = "";
                        plotDailyTaskList();
                        GetExpectedActualHours();
                         hoursChangeValidation = false;
                        //}
                        //StopAjaxLoader("#bodyTSEntryMobile");
                    },
                    error: function (err) {
                        StopAjaxLoader("#bodyTSEntryMobile");
                        console.log(err);
                    }
                });
            }

        }
        function ViewTimesheet() {
         
            if (IsTaskList == 1) {
                //Commented And Added By Usha Pandit On 16.03.2021 For Resubmit Note display issue
                //window.location.href = "../TimesheetMobile/ViewTimesheet_Mobile.aspx?dtFromDate=" + StartDate + "&dtToDate=" + EndDate + "&intTimesheetID=" + TimesheetID + "&PageFlag=1";
                window.location.href = "../TimesheetMobile/ViewTimesheet_Mobile.aspx?dtFromDate=" + StartDate + "&dtToDate=" + EndDate + "&intTimesheetID=" + TimesheetID + "&ViewTimesheetPageLoad=1&PageFlag=1" + "&EmployeeID=" + "<%= Session("intUserID") %>";
                //End Of Added By Usha Pandit On 16.03.2021 For Resubmit Note display issue
            }
            else {
                showAlert('Please Fill Daily Activity', 'alert-danger');
                 hoursChangeValidation = false;
            }
        }
        function GetTodayDate() {
            
            var tdate = new Date();
            var dd = tdate.getDate(); //yields day
            var MM = tdate.getMonth() + 1; //yields month
            var yyyy = tdate.getFullYear(); //yields year
            var currentDate = "" + MM + "/" + dd + "/" + yyyy + "";

            return currentDate;
        }
        function getSelectedValues() {

            var selectedVal = $("#multiselect").val();
            for (var i = 0; i < selectedVal.length; i++) {
                function innerFunc(i) {
                    setTimeout(function () {
                        location.href = selectedVal[i];
                    }, i * 2000);
                }
                innerFunc(i);
            }
        }

        $('#Mvfilterpanel .selectpicker').each(function () {
            $(this).find('option:first').prop('selected', 'selected');

        });
        $('#Mvfilterpanel .selectpicker').change(function () {
            //
            //$(this).find('option:first').prop('selected', '');
            //if (!($(this).find('option:not(:first-child)')).hasClass("selected")) {
            //    $(this).find('option:first').prop('selected', '');
            //}
            //else {
            //     $(this).find('option:first').prop('selected', 'selected');
            //}

            

            if (($(".dropdown-menu").find("li:not(:first)")).hasClass("selected")) {
                $(".dropdown-menu").find("li:first").removeClass("selected");
                $(this).find('option:first').prop('selected', '');

            }
            else {
                $(this).find('option:first').prop('selected', 'selected');
            }


            $("#cboTaskCategory").selectpicker({
                noneSelectedText: 'Select Task Category' // by this default 'Nothing selected' -->will change to Select Task Category
            });
            $("#cboTaskTypes").selectpicker({
                noneSelectedText: 'Select Task Type' // by this default 'Nothing selected' -->will change to Select Task Type
            });
            $("#cboTaskStatus").selectpicker({
                noneSelectedText: 'Select Status' // by this default 'Nothing selected' -->will change to Select Status
            });
            $("#cboTaskPriority").selectpicker({
                noneSelectedText: 'Select Priority' // by this default 'Nothing selected' -->will change to Select Priority
            });





        });



        function isNumber(evt, val, obj) {
          
            var legth = val.length;
            var objVal = obj.value;

            evt = (evt) ? evt : window.event;
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                return false;
            }
            if (legth == 2) {
                obj.value = objVal + ":";
                //$("#textboxId").val(val +":");
            }
            return true;
        }
        function isNumberSP(evt, val, obj) {
            
            var legth = val.length;
            var objVal = obj.value;

            evt = (evt) ? evt : window.event;
            var charCode = (evt.which) ? evt.which : evt.keyCode;
            if (charCode > 31 && (charCode < 48 || charCode > 57)) {
                return false;
            }

            return true;
        }
        function RestrictNonNumeric(obj) {
            if (obj == null) { return false; }
            if (isBlank(getInputValue(obj))) { return false; }

            var dofocus = (arguments.length > 1) ? arguments[1] : true;
            if (!isNumeric(getInputValue(obj))) {
                if (dofocus) {
                    setFocus(obj);
                }
                return true;
            }
            return false;
        }
         //Added by Dipali V On 22nd May 2023 
        function AJAXCallWithResult(url, param, async) {

            $.ajax({
                url: encodeURI(strUrl) + url,
                type: "POST",
                data: param,
                async: async,
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token"));
                    if (param) {
                        xhr.setRequestHeader("Params", encryptString(isJson(param) ? param : JSON.stringify(param)));
                    }
                },
                success: function (data) {
                    //StopAjaxLoader("#WBSBody");
                    ajaxResult = data;
                },
                error: function (err) {
                    //StopAjaxLoader("#WBSBody");
                    console.log(err);
                    window.location.href = "../../General/ErrorPage.aspx?Mode=AJAXError&Error=" + err + ""
                }
            });
            return ajaxResult;
        }

        //Added by Dipali V On 22nd May 2023 
        function converttodeciamlfromhrs(Efforts) {
            
            if (Efforts != "") {
                var RequestParameters = {
                    WorkHrs: encodeURI(Efforts),
                    Flag: encodeURI(2),
                }
                var param = JSON.stringify(RequestParameters);
                var Efforts = AJAXCallWithResult("/api/PM_RequestedResources/ConvertDecimalToHourViceVersa", param, false);

            }
            return Efforts
        }
         //End of Added by Dipali V On 22nd May 2023 
        function ConvertToDecimal(intVal) {

            var objVal = '' + intVal + '';
            //alert(Mon.length);
            if (objVal.length == 1) {
                var fmtMon = '0' + objVal + ':00';
                objVal = fmtMon;
            }
            if (objVal.length == 2) {
                var fmtMon = objVal + ':00';
                objVal = fmtMon;
            }
            if (objVal.length == 3) {
                var fmtMon = objVal.replace('.', ':');
                fmtMonx = fmtMon.indexOf(':');
                if (fmtMonx == 1) {
                    objVal = '0' + fmtMon + '0';
                }
                if (fmtMonx == -1) {
                    objVal = objVal + ':00';
                }
            }
            if (objVal.length == 4) {
                var fmtMon = objVal.replace('.', ':');
                fmtMonx = fmtMon.indexOf(':');
                if (fmtMonx == 2)
                    objVal = '' + fmtMon + '0';
                if (fmtMonx == 1)
                    objVal = '0' + fmtMon + '';
            }
            if (objVal.length >= 5) {

                var fmtMon = objVal.replace('.', ':');
                fmtMonx = fmtMon.indexOf(':');
                if (fmtMonx == 1)
                    objVal = '0' + fmtMon + '';
                if (fmtMonx == 2)
                    objVal = '' + fmtMon + '';
                if (fmtMonx == 3) {
                    objVal = fmtMon + '0';
                }
                if (fmtMonx == 4 && fmtMon.length > 5) {
                    objVal = fmtMon + '0';
                }
                else {
                    objVal = fmtMon;
                }
            }
            return objVal;
        }

        function limitText(limitField, limitNum) {
            
            //alert(limitField.value.length);
            var length;
            if (limitField.value.length == limitNum) {
                showAlert('You Can Enter Only 2000 Characters', 'alert-danger');
            } else {

                limitField.value = limitField.value.substring(0, limitNum);

            }

        }

        function showAlert(Msg, className, id) {
            $('.ClosaeblealertMsg').show();
            if (id != undefined) {
                $('#' + id).prop("disabled", true);
            }
            if (className == 'alert-danger') {
                $('#CloseableAlert').removeClass("alert-success");
                $('#CloseableAlert').addClass("alert-danger");
            }
            else if (className == 'alert-success') {
                $('#CloseableAlert').removeClass("alert-danger");
                $('#CloseableAlert').addClass("alert-success");
            }
            $('#alertMsg').html(Msg);
            $('.ClosaeblealertMsg').delay(5000).fadeOut("fast", function () {
                if (id != undefined) {
                    $('#' + id).prop("disabled", false);
                }
            });
        }
        function CloseShowAlert() {
            $('.ClosaeblealertMsg').hide();
        }
       

        //$("[data-toggle='dropdown']").on('click', function () {
        //    alert();
        //    //$("[data-toggle='dropdown']").find(".dropdown-menu, .dropdown-toggle").removeClass("show");
        //    $(".dropdown-menu").addClass('show');
        //});

        //$(".form-group").each(function () {
        //    debugger;
        //    $("[data-toggle='dropdown']").find(".dropdown-menu, .dropdown-toggle").removeClass("show");
        //    $(this).id;
        //});


    </script>

</body>

</html>
