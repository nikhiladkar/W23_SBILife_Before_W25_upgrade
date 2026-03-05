<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="PM_ProjectTimesheetlist.aspx.vb" Inherits="Whizible.PM_ProjectTimesheetlist" %>

<!DOCTYPE html>
<html>

<head>
    <meta charset="utf-8">
    <meta http-equiv="X-UA-Compatible" content="IE=edge">
    <title><%= MyBase.GetResourceString("C_PageCaption") %></title>
    <!-- Tell the browser to be responsive to screen width -->
    <meta content="width=device-width, initial-scale=1, maximum-scale=1, user-scalable=no" name="viewport">
    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/jquery-ui-1.13.2.min.css">
    <!-- Bootstrap 3.3.5 -->
    <link rel="stylesheet" href="../../../Whizible2.0-new/bootstrap/css/bootstrap-5.2.2.min.css">
    <!-- bootstrap select -->
    <link rel="stylesheet" href="../../../Whizible2.0-new/bootstrap/css/bootstrap-select-1.13.18.min.css">
    <!-- Font Awesome -->
    <link rel="stylesheet" href="../../../Whizible2.0-new/fontawesome/css/all.css">
    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/font.css?v=2">
    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/dataTables.bootstrap5.min.css">
    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/whiz20_theme.css?v=0.1">
    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/BS5_migration.css?v=0.1">
    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/style_custom_project.css?">

    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/adavanced_filter.css?v=0.1">
    <link rel="stylesheet" href="../../../Whizible2.0-new/bootstrap/css/bootstrap-select.min.css" />
    <link rel="stylesheet" href="../../../Whizible2.0-new/dist/css/bootstrap-multiselect.css" />
    <link rel="stylesheet" href="../../../Whizible2.0-new/plugins/alertify/css/alertify.min.css" />


    <style type="text/css">
       
        body {
            font-family: "Helvetica Neue",Helvetica,Arial,sans-serif;
            font-size: 14px;
            line-height: 1.42857143;
            color: #333;
            background-color: #fff;
        }
    
        .mandatoryfield{
            margin-top:-25px!important;
        }
        .dataTables_scrollBody thead tr[role="row"] {
            visibility: collapse !important;
        }

        a.clearalllink {
            font-weight: bold;
            margin: 7px 10px 0;
            display: none;
        }
        .h5, h5 {
            font-size: 1.15rem;
        }
      
        /*collapsibleinfopanel*/
        .togglerup .collapseup {
            display: block
        }

        .togglerup .collapsedown {
            display: none
        }

        .togglerdown .collapsedown {
            display: block
        }

        .togglerdown .collapseup {
            display: none
        }

        .infoToggler {
            margin: 5px 0 0
        }

        .hideinfoicon {
            position: absolute;
            right: 10px
        }

        .colapsibleinfopanel .panel.panel-default {
            padding: 0;
            position: relative
        }

        .colapsibleinfopanel .panel-default > .panel-heading {
            padding-right: 15px;
            background: #e7edf0
        }

            .colapsibleinfopanel .panel-default > .panel-heading a:hover, .profitabilityinfopanel .panel-default > .panel-heading a:focus {
                color: #464a4c
            }

            .colapsibleinfopanel .panel-default > .panel-heading a span img {
                opacity: .5
            }

                .colapsibleinfopanel .panel-default > .panel-heading a span img:hover {
                    opacity: 1
                }

        .panel.panel-default {
            padding: 10px
        }

        .colapsibleinfopanel {
            margin: 10px 0
        }
        /*collapsibleinfopanel-end*/

        .custmodal .modal-content .modal-body {
            padding: 30px;
        }

        .notebox {
            padding: 10px;
            margin: 0 0 10px;
        }

        .filterpanelbody {
            padding: 15px;
        }

        button.btn.btncalendar {
            border: 1px solid #ddd;
            border-left: none;
        }

        .ui-widget.ui-widget-content {
            z-index: 9999 !important;
        }

        th.text-start, td.text-start {
            text-align: left;
        }

        .total-row {
            background: #f5f5f5;
        }

        .col-sm-9.colon-class {
            padding-left: 0;
        }

        .dropdownlinks {
            margin-left: 10px;
            margin-top: 0;
            width: 26px;
            height: 26px;
            border-radius: 50%;
            background: transparent;
            line-height: 29px;
            text-align: center;
        }

            .dropdownlinks:hover {
                background: #f5f5f5;
            }

        .sm-wid .custom_chckbox label:before {
            margin-right: 0;
            border: 1px solid #464a4c;
        }

        .dropdownlinks ul li a {
            text-align: left;
        }

        .custmodal .custom_chckbox label:before {
            border-color: #464a4c;
        }

        .toolactions > div, .toolactions > a {
            display: inline-block;
            vertical-align: top;
        }

        .custom_chckbox.chckbox-hide label:before {
            margin-right: 0;
            border: 1px solid #464a4c;
            margin: 0 4px;
            vertical-align: top;
        }
        
        .edit-row td.toolactionsTD, .edit-row.edit_row_open td {
            pointer-events: auto;
        }

        .edit-row.edit_row_open .no-edit {
            border: 1px solid #ddd;
            resize: auto;
            background: #ffffff;
        }

        #editTaskName {
            border: 1px solid #ddd;
            border-radius: 4px;
            padding: 15px;
            margin: 0 0 15px;
            background: #f5f5f5;
        }

        a {
            color: #337ab7;
            text-decoration: none;
        }
        .text_underline{
            text-decoration:underline;
        }

        .btn {
            display: inline-block;
            padding: 3px 16px;
            margin-bottom: 0;
        }

        .input-group-btn button.btn.btncalendar {
            margin: 0;
            height: 39px;
        }

        #filterpanel .cust_tabpanel .nav-tabs > li > a {
            padding: 6px 15px;
        }
        .form-control:focus, .form-select:focus {
            border-color: #3c8dbc;
            box-shadow: none;
        }
         .alertify-notifier {
            color: #fff;
            background: rgba(217, 92, 92, 0,95);
            text-shadow: -1px -1px 0 rgba(0, 0, 0, 0,5);
            z-index:99999!important;
        }

        table.dataTable thead > tr > th.sorting::before, table.dataTable thead > tr > th.sorting::after, table.dataTable thead > tr > th.sorting_asc::before, table.dataTable thead > tr > th.sorting_asc::after, table.dataTable thead > tr > th.sorting_desc::before, table.dataTable thead > tr > th.sorting_desc::after, table.dataTable thead > tr > th.sorting_asc_disabled::before, table.dataTable thead > tr > th.sorting_asc_disabled::after, table.dataTable thead > tr > th.sorting_desc_disabled::before, table.dataTable thead > tr > th.sorting_desc_disabled::after, table.dataTable thead > tr > td.sorting::before, table.dataTable thead > tr > td.sorting::after, table.dataTable thead > tr > td.sorting_asc::before, table.dataTable thead > tr > td.sorting_asc::after, table.dataTable thead > tr > td.sorting_desc::before, table.dataTable thead > tr > td.sorting_desc::after, table.dataTable thead > tr > td.sorting_asc_disabled::before, table.dataTable thead > tr > td.sorting_asc_disabled::after, table.dataTable thead > tr > td.sorting_desc_disabled::before, table.dataTable thead > tr > td.sorting_desc_disabled::after {
            display: none;
            cursor: none;
        }

        .custom_chckbox label:before {
            margin-right: 1px !important;
        }

        div.dataTables_wrapper div.dataTables_paginate {
            padding-top: 0.85em!important;
        }

        .ui-datepicker {
            width:276px!important;
        }
    </style>
</head>
<body class="hold-transition skin-blue-light " id="bodyPreloader">
    <div class="wrapper">
        <div class="bgwhite">
            <div class="graybg container-fluid pt-1 pb-2 statckmainheader">
                <div class="row">
                    <div class="col-sm-3">
                        <h5 class="pgtitle float-start"><%= MyBase.GetResourceString("C_PageCaption") %></h5>
                    </div>
                    <div class="col-sm-9 form-inline text-end pt-1">
                        <a href="javascript:;" class="clearalllink" style="display:none" onclick="ClearAll()" id="PMProjectReviewClearAllFilter"  data-bs-toggle="tooltip" data-bs-placement="bottom" title=""><span data-bs-toggle="collapse" data-bs-target="#filterpanel">Clear All</span></a>
                        
                        <div class="filter inline float-end">
                            <button data-bs-toggle="collapse" data-bs-target="#filterpanel" data-bs-placement="bottom" title="" id="AdvanceFilterIcon" data-original-title="Advanced Filter" autocomplete="off"><i class="fas fa-filter"></i></button>
                        </div>
                    </div>

                </div>
            </div>




            <div class="content pt-0">
                <!--ps_list_table_start-->
                <div class="tab-pane pstbl_timesheet pt-0 in active" id="pstbl_timesheet">
                    <!--filter panel-->
                    <div id="filterpanel" class="filterpanel collapse">
                        <div class="bglightgray container-fluid pt-1 pb-1 headertopp filterpanelheader">

                            <div class="cust_tabpanel mt-3">
                                <ul class="nav nav-tabs">
                                    <li class="dropdown">
                                        <a class="dropdown-toggle" id="myfilter" href="#" data-bs-toggle="dropdown" aria-expanded="false"  onclick="AllMyFilters()"><%= MyBase.GetResourceString("C_MyFilters") %></a>
                                        <ul id="MyFiltersdropdown" class="dropdown-menu MyFiltersdropdown" role="menu">
                                           
                                        </ul>
                                    </li>
                                    <li class="">
                                        <a href="#basicfilters" data-bs-toggle="tab" aria-expanded="true"><%= MyBase.GetResourceString("C_BasicFilters") %></a>
                                    </li>


                                </ul>
                            </div>

                            <div class="Fwrapper">
                                <div class="tab-content">
                                    <div id="basicfilters" class="tab-pane">
                                        <div class="filterpanelbody">
                                            <div class="text-center hidden-xs centerbtn">
                                                <button class="btn btnyellow" id="svfilterbtn" onclick="btnSaveAndApplyFilter_Onclick()"><%= MyBase.GetResourceString("C_SaveAndApply") %></button>
                                                <button class="btn btnyellow" onclick="ApplyFilter()"><%= MyBase.GetResourceString("C_Apply") %></button>
                                            </div>
                                            <br />

                                            <div class="row form-group">
                                                <div class="col-sm-4">
                                                    <label><%= MyBase.GetResourceString("C_FromDate") %></label>
                                                    <div class="input-group datefielddiv">
                                                       
                                                         <% CommonFunctions.HTMLControls.DrawTextBox("txtfromDateFilter", "txtfromDateFilter", "form-control input-sm",, 100,,, "height:38px", ,,, , "style='height:38px' onkeypress='return restrictAlphabets(event)' autocomplete='off'", ,, True,,,,) %>
                                           
                                                        <span class="input-group-btn">
                                                            <button class="btn btncalendar" type="button"><i class="fas fa-calendar-alt"></i></button>
                                                        </span>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label><%= MyBase.GetResourceString("C_ToDate") %></label>
                                                    <div class="input-group datefielddiv">
                                                       
                                                         <% CommonFunctions.HTMLControls.DrawTextBox("txttoDateFilter", "txttoDateFilter", "form-control input-sm",, 100,,, "height:38px", ,,, , "style='height:38px' onkeypress='return restrictAlphabets(event)' autocomplete='off'", ,, True,,,,) %>
                                           
                                                        <span class="input-group-btn">
                                                            <button class="btn btncalendar" type="button"><i class="fas fa-calendar-alt"></i></button>
                                                        </span>
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label><%= MyBase.GetResourceString("C_ActualWork") %></label>
                                                    <%--<input type="text" name="" class="form-control">--%>
                                                       <% CommonFunctions.HTMLControls.DrawTextBox("txtAW", "txtAW", "form-control input-sm",, 100,,,, ,,,, " autocomplete='off'", ,, True,,,,) %>
                                           
                                                </div>
                                            </div>
                                            <div class="row form-group mt-3">
                                                <div class="col-sm-4">
                                                    <label>Status</label>
                                                    <div class="custom_dropdown">
                                                       
                                                         <%CommonFunctions.HTMLControls.DrawComboBox("cboStatus", "usp_Whizible2_Sel_Status",,, " class='form-control form-select'", False,, ) %>
                               
                                                    </div>
                                                </div>
                                                <div class="col-sm-4">
                                                    <label><%= MyBase.GetResourceString("C_TimesheetID") %></label>
                                                   
                                                     <% CommonFunctions.HTMLControls.DrawTextBox("txtTimesheetID", "txtTimesheetID", "form-control input-sm",, 100,,,, ,,,, "autocomplete='off'", ,, True,,,,) %>
                                           
                                                </div>
                                                <div class="col-sm-4">
                                                    <label><%= MyBase.GetResourceString("C_ProjectName") %></label>
                                                    
                                                         <%CommonFunctions.HTMLControls.DrawComboBox("cboProjectFilter", "usp_Whizible2_Sel_AccessibleProjects_LoginResource " & Session("intUserID") & ",'" & Session("LoginType") & "', 1, 0,'[Over] = ''0''','ProjectName ASC'",,, " class='form-control form-select'", False,, ) %>
                               
                                                </div>
                                            </div>


                                        </div>
                                    </div>
                                </div>
                            </div>


                        </div>
                    </div>
                    <!--end filter panel-->
                    <div class="row">
                        <div class="col-sm-3 pt-2 text-start">
                            
                              <%CommonFunctions.HTMLControls.DrawComboBox("cboProject", "usp_Whizible2_Sel_AccessibleProjects_LoginResource " & Session("intUserID") & ",'" & Session("LoginType") & "', 1, 0,'[Over] = ''0''','ProjectName ASC'",,, "Onchange=GetProjectTimesheet('Main') class='form-control form-select'", False,, ) %>
                                                        
                        </div>
                        <div class=" col-sm-9  pt-1 pb-1 text-end">
                             <%If m_AddAccess = True Then%>
                            <a onclick="Add_NewTimesheet()" class="btn borderbtn mr-5" id="addbtn"><i class="fa fa-plus mr-5 plus-icon" aria-hidden="true"></i> <%= MyBase.GetResourceString("C_Add") %></a>
                            <%End If %>
                             <%If m_DeleteAccess = True Then%>
                            <a  class="btn borderbtn" id="delbtn" onclick="DeleteDetails()"><%= MyBase.GetResourceString("C_Delete") %></a>
                         <%End If %>
                        </div>
                    </div>
                    <div class="notebox graybg">
                        <strong><%= MyBase.GetResourceString("C_TS") %></strong> <%= MyBase.GetResourceString("C_Summation") %> <strong><%= MyBase.GetResourceString("C_AW") %></strong> <%= MyBase.GetResourceString("C_Period") %> <strong>invoice</strong> <%= MyBase.GetResourceString("C_Generated") %><br>
                        <strong><%= MyBase.GetResourceString("C_NOTE_New") %>:</strong> <%= MyBase.GetResourceString("C_OT") %>  <strong> <%= MyBase.GetResourceString("C_BT") %> </strong> <%= MyBase.GetResourceString("C_TG") %>
                    </div>
                    <table id="PTtbl" class="table table-stripped table-bordered timesheet-tbl" style="width:100%;">
                        <thead>
                            <tr>
                                <th><%= MyBase.GetResourceString("C_ID")%></th>
                                <th><%= MyBase.GetResourceString("C_WSR")%></th>
                                <th><%= MyBase.GetResourceString("C_Date")%> </th>
                                <th><%= MyBase.GetResourceString("C_FromDate")%></th>
                                <th><%= MyBase.GetResourceString("C_ToDate")%></th>
                                <th><%= MyBase.GetResourceString("C_ActualWork")%></th>
                                <th><%= MyBase.GetResourceString("C_Status")%></th>
                                <th><%= MyBase.GetResourceString("C_BillingInformation")%></th>
                                <th><%= MyBase.GetResourceString("C_PrintReport")%></th>
                                <th><%= MyBase.GetResourceString("C_ViewComment")%></th>
                                <th class="sm-wid">
                                    <div class="custom_chckbox">
                                        <input id="dltAllTimsheet" class="chckHead" type="checkbox">
                                        <label for="dltAllTimsheet"></label>
                                    </div>
                                </th>
                            </tr>
                        </thead>
                        <tbody id="TSBody">
                            
                          
                        </tbody>
                    </table>

                    <!--Page modal start here-->

                
                    <!--Save and apply modal start here-->
                    <div class="modal custmodal  fade" id="saveAndApplyFilter" tabindex="-1" role="dialog" aria-labelledby="taskeditorlabel" aria-hidden="false">
                        <div class="modal-dialog" role="document">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title" id=""><%= MyBase.GetResourceString("C_SaveFilterAs")%> </h5>
                                    <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
                                        <span aria-hidden="true">×</span>
                                    </button>
                                </div>
                                <div class="modal-body">
                                    <div class="box-panel">
                                        <div class="box-body graybg">
                                            <div class="form-group mb-0">
                                                <div class="row">
                                                    <div class="col-md-12 row">
                                                        <label class="control-label col-md-4 p-0 text-end"><%= MyBase.GetResourceString("C_FilterName")%> :</label>
                                                        <span class="col-md-8">
                                                            <input type="hidden" name="FilterID" id="FilterID" value="0">
                                                            <input type="hidden" name="QueryID" id="QueryID" value="0">
                                                               
                                                            <% CommonFunctions.HTMLControls.DrawTextBox("txtFilterName", "txtFilterName", "form-control",,,,,, ,,,, "PlaceHolder = 'Enter Filter Name (Maxlength 100 Char)' autocomplete='Off' maxlength='100' ",,, True,,,,) %>
                                                            <br/>
                                                            <div class="btnrow">
                                                                <button class="btn btnyellow float-start savefilter" id="btnSaveBasicFilter"  onclick="SaveFilterValidation()"><%= MyBase.GetResourceString("C_Save")%></button>
                                                                <button data-bs-dismiss="modal" class="btn canclesaveasbtn borderbtn float-end"><%= MyBase.GetResourceString("C_Cancel")%></button>
                                                            </div>
                                                        </span>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!--Save and apply modal end here-->
                    <!--view comment modal start here-->
                    <div class="modal custmodal  fade" id="viewcomment" tabindex="-1" role="dialog" aria-labelledby="taskeditorlabel" aria-hidden="false">
                        <div class="modal-dialog" role="document">
                            <div class="modal-content">
                                <div class="modal-header">
                                    <h5 class="modal-title" id=""><%= MyBase.GetResourceString("C_ViewComment")%> </h5>
                                    <button type="button" class="close" data-bs-dismiss="modal" aria-label="Close">
                                        <span aria-hidden="true">×</span>
                                    </button>
                                </div>
                                <div class="modal-body">
                                    <div class="box-panel">
                                        <div class="">
                                            <div class="form-group mb-0">
                                                <div class="row mb-3 mandatoryfield">
                                                    <div class="col-sm-12 text-end">
                                                       
                                                    </div>
                                                 </div>
                                                        <div class="row">
                                                            <div class="col-sm-12 row">
                                                                <label class="control-label col-sm-3 p-0 text-end "> <%= MyBase.GetResourceString("C_Comment")%>:</label>
                                                                <span class="col-sm-9">
                                                                    <label id="txtComments"></label>
                                                                  
                                                                </span>
                                                            </div>
                                                        </div>
                                                        <div class="row mt-2 mb-2">
                                                            <div class="col-sm-12 text-end">
                                                                <button data-bs-dismiss="modal" class="btn canclesaveasbtn borderbtn" id="btncancel"><%= MyBase.GetResourceString("C_Cancel")%></button>
                                                            </div>
                                                        </div>
                                                    </div>
                                                </div>
                                            </div>
                                </div>
                            </div>
                        </div>
                    </div>
                    <!--view comment modal end here-->
                    <!--Page modal end here-->

               <div id="deleteinfomodal" class="modal fade custmodal" role="dialog" data-backdrop="static" data-keyboard="false">
                <div class="modal-dialog modalsmall">
                    <!-- Modal content-->
                    <div class="modal-content">
                        <div class="modal-header">
                            <button type="button" class="close" data-bs-dismiss="modal">&times;</button>
                            <h4 class="modal-title" style="text-align:center;margin-left: 220px;"><%=MyBase.GetResourceString("C_Delete") %></h4>
                        </div>

                        <div class="modal-body">
                         
                            <p align="center"><%=MyBase.GetResourceString("C_DeleteConfirmationAlert") %></p>

                            <div class="form-group mt-4">
                                <div class="row">
                                    <div class="col-xs-6 col-sm-6 text-left">
                                      
                                        <button class="btn borderbtn ml-1"  data-bs-dismiss="modal" onclick="DeleteData(0)"><%=MyBase.GetResourceString("C_No") %></button>
                                       
                                    </div>
                                    <div class="col-xs-6 col-sm-6">
                                        <button class="btn btnyellow ml-1 pull-right" onclick="DeleteData(1)" style="float:right"  data-bs-dismiss="modal"><%=MyBase.GetResourceString("C_Yes") %></button>
                                    </div>
                                </div>
                            </div>

                        </div>

                    </div>
                </div>
                <div class="clearfix"></div>
            </div>

                </div>
                    <!--ps_list_table_end-->
                </div>
            <div class="clearfix"></div>
        </div>
    </div>



   
    <script src="../../../Whizible2.0-new/plugins/jQuery/jquery-3.6.1.min.js"></script>
    <script src="../../../Whizible2.0-new/plugins/jQueryUI/jquery-ui-1.13.2.min.js"></script>
    <script src="../../../Whizible2.0-new/bootstrap/js/bootstrap.bundle-5.2.2.min.js"></script>
    <script src="../../../Whizible2.0-new/dist/js/dataTables.bootstrap5.min.js"></script>
    <script src="../../../Whizible2.0-new/dist/js/jquery.dataTables.min.js"></script>
    <script src="../../../Whizible2.0-new/bootstrap/js/bootstrap-select-1.13.18.min.js"></script>
    <script src="../../../Whizible2.0-new/plugins/alertify/alertify.min.js"></script>
    <script src="../../../Whizible2.0-new/dist/js/loadingoverlay.min.js"></script>
    <script src="../../../Whizible2.0-new/dist/js/loadingoverlay_progress.js"></script>
    <script src="../../General/CommonValidations.js"></script>
    <script>

      
        var strUrl = '<%=System.Configuration.ConfigurationManager.AppSettings("WebAPIUrl_Invoice").ToString%>'
        var WebConfigSpecialCharacters = '<%=ConfigurationManager.AppSettings("SpecialCharactersList").ToString%>'
        var ProjectID;
        var UserID = '<%= Session("intUserID") %>';
        var UserName = '<%= Session("strUserName") %>';
        var LoginType = '<%= Session("LoginType") %>';
        ProjectID = '<%= Session("intProjectID") %>';
        alertify.set('notifier', 'position', 'top-right');
        var SelectedID = [];
        var GlobalApplyID = "";
        var GlobalQueryText = "";
        var savedFilterName = "";
        var GlobalFilterID = "0";
        var GlobalFilterName = "";
        var FilterID = "";
        var Flag = "";
        var GlobalFilterFlag = "0";
        var tbl_New;
        var IsFilterApply = 0;
        var FilterProjectID;
        var Flag = "";
       
        var GFromWhereProject = "";
        $(document).ready(function () {
            StartLoader('#bodyPreloader')
            if (document.getElementById('cboProject') != null) {
                document.getElementById('cboProject').insertBefore(new Option("Select Project", '0'), document.getElementById('cboProject').firstChild)
            }
            if (document.getElementById('cboProjectFilter') != null) {
                document.getElementById('cboProjectFilter').insertBefore(new Option("Select Project", '0'), document.getElementById('cboProjectFilter').firstChild)
            }
            if (ProjectID != "") {
                $("#cboProject").val(ProjectID);
                $("#cboProjectFilter").val(ProjectID);
            } else {
                $("#cboProject").val(0);
                $("#cboProjectFilter").val(0);
            }
         
            GetDefaultFilter();
            $('table').resize();
            $('#genTimsheetTbl, #viewTaskTbl, #editTaskName, .clr-filter-btn').hide();
            StopAjaxLoader('#bodyPreloader')
        });

        //For Project onchange
        function GetProjectTimesheet(Flag) {
            StartLoader('#bodyPreloader')
            GFromWhereProject = Flag;
            if (Flag == 'Main') {
               ProjectID = $("#cboProject").val();
            } else {
                ProjectID = $("#cboProjectFilter").val();
            }
            GetProjectTimesheetList(null, $("#cboProject").val());
            $('table').resize();
            StopAjaxLoader('#bodyPreloader')
        }

        //For Datepicker
        $(function () {
            var months = ["Jan", "Feb", "Mar", "Apr", "May", "Jun",
                "Jul", "Aug", "Sep", "Oct", "Nov", "Dec"];
            var uDatepicker = $.datepicker._updateDatepicker;
            $.datepicker._updateDatepicker = function () {
                var ret = uDatepicker.apply(this, arguments);
                var $sel = this.dpDiv.find('select');
                $sel.find('option').each(function (i) {
                    $(this).text(months[i]);
                });
                return ret;
            };


            //datepicker
            $('#txtfromDateFilter, #txttoDateFilter').datepicker({
                autoclose: true,
                changeMonth: true,
                changeYear: true,
                dateFormat: 'dd M yy'
            });

        });

        //For Apply Tooltip
        $(function () {
            $('[data-bs-toggle="tooltip"]').tooltip()
        })

      // For Modal pop up
        $('.modal').on('hidden.bs.modal', function () {
            $('.custmodal').load('.modal');
        });

        $("#AdvanceFilterIcon").on('click', function () {
            $('table').resize();
        });
     
        /*Added By Dipali V On 19th Aug 2023 For Project Timesheet List*/
        function GetProjectTimesheetList(QueryText,ProjectID)
        {
            var StrHTML = "";
            var Parameter = "";
            ClearMainFilter();
            if (QueryText == undefined || QueryText == '' || QueryText == null) {
                QueryText = "";
                $("#ClearAllFilter").hide();
                $(".filterpanel").removeClass('in');
                $(".filterpanel").removeClass('show');
                //ClearBasicFilter("Version");
                GlobalApplyID = ''

                var FromDate = $("#txtfromDateFilter").val().trim();
                var ToDate = $("#txttoDateFilter").val().trim();
                var ActualWork = $("#txtAW").val().trim();
                var TimesheetID = $("#txtTimesheetID").val().trim();
               
                //var Status = $("#cboStatus").val();
                if ($("#cboStatus option:selected").text() == "Select Status") {
                    var Status = '';
                }
                else {
                    var Status = $("#cboStatus option:selected").text().replace("'", "''");
                }
                //debugger;
                //if (GFromWhereProject == 'Main') {
                //    ProjectID = $("#cboProject").val();
                //} else {
                //    if ($("#cboProjectFilter option:selected").text() == "Select Project") {
                //       ProjectID = '';
                //    }
                //    else {
                //      ProjectID = $("#cboProjectFilter").val();
                //    }
                //}
                if (IsFilterApply == 1 && $("#cboProjectFilter").val() != 0) {
                    FilterProjectID = $('#cboProjectFilter').val()
                } else {
                    FilterProjectID = $("#cboProject").val();
                }

                
                var Parameters = {
                    ProjectID: encodeURI(FilterProjectID),
                    FromDate: encodeURI(FromDate),
                    ToDate: encodeURI(ToDate),
                    ActualWork: encodeURI(ActualWork),
                    TimesheetID: encodeURI(TimesheetID),
                    Status: encodeURI(Status)
                }
                var param = JSON.stringify(Parameters);

            } else {
                Parameter = QueryText.replace(new RegExp(/\"?\s*\+\s*form\s*\"?\s*\"?/g), '');
                var param = Parameter;
            }
           
           
            var strResult = AJAXCallWithResult("/api/PM_ProjectTimesheet/PM_ProjectTimesheetList", param, false);
            SelectedID = [];
            var Authenticated = "";
            $("#PTtbl").dataTable().fnDestroy();
            $("#TSBody").html('');
           
            for (var i = 0; i < strResult.length; i++) {
                //debugger
                Authenticated = strResult[i].Authenticated;
                TimesheetStatus = strResult[i].TimesheetStatus;
                StrHTML += '<tr>';
                StrHTML += '<td><a href="#" onclick="Edit_Timesheet(' + strResult[i].TimeSheetNo +')">' + strResult[i].TimeSheetNo +'</a></td>';
                StrHTML += '<td><a href="#" onclick="WSR_OnClick(' + strResult[i].TimeSheetNo +')">' + strResult[i].WSR + '</a></td>';
                StrHTML += ' <td>' + strResult[i].CreatedDate + '</td>';
                StrHTML += ' <td>' + strResult[i].FromDate +'</td>';
                StrHTML += ' <td>' + strResult[i].ToDate +'</td>';
                StrHTML += '<td>' + strResult[i].TotalTimeSheetHours +'</td>';
                StrHTML += '<td>' + strResult[i].TimesheetStatus + '</td>';

                if (TimesheetStatus != "Generated" && TimesheetStatus !="Re-Generated") {
                    if (Authenticated == "Y" || Authenticated == "R") {
                        StrHTML += '<td><a href="#" onclick="BillingInformation_Click(' + strResult[i].TimeSheetNo +')" class="text_underline">' + strResult[i].BillingInformation + '</a></td>';
                        StrHTML += '<td><a href="#" onclick="Print_Onclick(' + strResult[i].TimeSheetNo +')" class="text_underline">' + strResult[i].PrintReport + '</a></td>';
                        StrHTML += '<td><a href="#" class="text_underline" Onclick=GetProjectTimesheetComments(' + strResult[i].TimeSheetNo + ')>' + strResult[i].ViewComment + '</a></td>';
                    }
                    else if (Authenticated == "N") {
                        StrHTML += '<td><a href="#" onclick="BillingInformation_Click(' + strResult[i].TimeSheetNo +')" class="text_underline">' + strResult[i].BillingInformation + '</a></td>';
                        StrHTML += '<td><a href="#" onclick="Print_Onclick(' + strResult[i].TimeSheetNo +')" class="text_underline">' + strResult[i].PrintReport + '</a></td>';
                        StrHTML += '<td><a href="#">-</a></td>';
                    }
                    else {
                        StrHTML += '<td><a href="#">-</a></td>';
                        StrHTML += '<td><a href="#">-</a></td>';
                        StrHTML += '<td><a href="#" class="text_underline" Onclick=GetProjectTimesheetComments(' + strResult[i].TimeSheetNo + ')>' + strResult[i].ViewComment + '</a></td>';
                        }
                } else {
                    StrHTML += '<td><a href="#">-</a></td>';
                    StrHTML += '<td><a href="#">-</a></td>';
                    StrHTML += '<td><a href="#">-</a></td>';
                }
                
                StrHTML += "<td><div class='custom_chckbox'><input type='hidden' name='hdn_ParameterID' id='hdn_ParameterID' value= '" + strResult[i].TimeSheetNo + "'/><input id='" + strResult[i].TimeSheetNo + "' value='" + strResult[i].TimeSheetNo + "' onclick='checkUncheck();GetSelect(this);' name='ProjectTimesheet' class='chcktbl' type='checkbox'><label for='" + strResult[i].TimeSheetNo + "'></label></div></td>";
                StrHTML += '</tr>';

            }
            
           // 
            $("#TSBody").html(StrHTML);
           
            $.fn.DataTable.ext.pager.numbers_length = 5;
            tbl_New = $('#PTtbl').dataTable({
                "sScrollXInner": "100%",
                "sScrollY": (0.5 * $(window).height()),
                "scrollY": true,
                "scrollX": true,
                "paging": true,
                "pageLength": 10,
                "bLengthChange": false,
                "bFilter": false,
                "ordering": false,
                "responsive": true,
               // "destroy": false,
                "bFilter": false,
                "aoColumnDefs": [{ 'bSortable': false, 'aTargets': [0, 1, 2, 3, 4, 5, 6, 7, 8,9] }]
            });

            setTimeout(function () {
                $.fn.dataTable.tables({ visible: true, api: true }).columns.adjust();
            }, 0);

            $('table').resize();
           
        }
        //For Generate PK Token For Report
        var m_CurrentToken = '';
        function GenerateTokenForReport(m_intTimeSheetNo) {
            try {
                
                if (ProjectID != undefined) {
                    var generatedtoken = ajaxCall("PM_ProjectTimesheetlist.aspx/GeneratePK_TokenForReport", "POST", "application/json;charset=utf-8", "json", JSON.stringify({ m_intTimeSheetNo: m_intTimeSheetNo}));
                    if (generatedtoken != undefined) {
                        m_CurrentToken = generatedtoken.d;
                       
                    }
                }
                return m_CurrentToken
            }
            catch (ex) { }
        }

        //For Generate PK Token For Project Timesheet List Page
        function generatetoken() {
            try {

                if (ProjectID != undefined) {
                    var generatedtoken = ajaxCall("PM_ProjectTimesheetlist.aspx/GeneratePK_Token", "POST", "application/json;charset=utf-8", "json", JSON.stringify({ ProjectID: '<%= Session("intProjectID") %>', EmployeeID: UserID }));
                    if (generatedtoken != undefined) {
                        m_CurrentToken = generatedtoken.d;
                      
                    }
                }
                return m_CurrentToken
            }
            catch (ex) { }
        }


        //For Generate PK Token For BillingInformation
        function generatetokenForBillingInformation(intTimesheetNo) {
            try {

                if (ProjectID != undefined) {
                    var generatedtoken = ajaxCall("PM_ProjectTimesheetlist.aspx/generatetokenForBillingInformation", "POST", "application/json;charset=utf-8", "json",
                        JSON.stringify({ TimesheetID: intTimesheetNo }));
                    if (generatedtoken != undefined) {
                        m_CurrentToken = generatedtoken.d;

                    }
                }
                return m_CurrentToken
            }
            catch (ex) { }
        }

      
        //For Get WSR Report
        function WSR_OnClick(intTimesheetNo) {
             window.open("../../PM/PM_WeeklyStatusReport.aspx?FromWhere=Timesheet&TimeSheetNo=" + intTimesheetNo.toString(), "", "resizable=yes,scrollbars=yes,left=" + (window.screen.width - 750) / 2 + ",top=" + (window.screen.height - 500) / 2 + ",width=750,height=610");
        }

        //For Get Add TS
        function Add_NewTimesheet() {
            var Token  = generatetoken();
            window.location.href = "../../PM/PM_Timesheet.aspx?Mode=ADD_NEW&FromWhere=PM&PagingAlphabet=-1&SortBy=&SortOrder=&ParentTagID=0&FromCL=1&PagingNumber=1&PKToken=" + Token.toString() + "";

        }
         //For Get Edit TS
        function Edit_Timesheet(intTimesheetNo) {
            var Token = generatetoken();
            window.location.href = "../../PM/PM_Timesheet.aspx?TimeSheetNo=" + intTimesheetNo.toString() + "&PKToken=" + Token.toString() + "&MasterTagID=1049&FromWhere=PM&PagingAlphabet=-1&SortBy=&SortOrder=&ParentTagID=0&FromCL=1&PagingNumber=1";
        }
        //For Print Report
        function Print_Onclick(intTimesheetNo) {
            window.open("../../CRW/CRW_ReportUIBuilder.aspx?ReportID=1889&UniqueID=" + intTimesheetNo.toString() + "&MasterTagID=1049", "", "resizable=yes,scrollbars=yes,left=" + (window.screen.width - 150) / 2 + ",top=" + (window.screen.height - 300) / 2 + ",width=400,height=300");
        }

         //For Billing Information
        function BillingInformation_Click(intTimesheetNo) {
            var Token = generatetokenForBillingInformation(intTimesheetNo);
            window.open("../../PM/PM_ResourceBillingInfo.aspx?TimesheetID=" + intTimesheetNo + "&PKToken=" + Token + "&UserID=" + UserID + "&TagID=1049&ParentTagID=0", "", "resizable=yes,scrollbars=yes,left=" + (window.screen.width - 750) / 2 + ",top=" + (window.screen.height - 500) / 2 + ",width=750,height=500");
        }

      
        var ajaxResult = "";
        function AJAXCallWithResult(url, param, async) {
            $.ajax({
                url: encodeURI(strUrl) + url,
                type: "POST",
                data: param,
                async: async,
                dataType: "json",
                contentType: "application/json;charset-utf=8",
                beforeSend: function (xhr) {
                    //alert(sessionStorage.getItem("access_token_Invoice"));
                    xhr.setRequestHeader('Authorization', 'bearer ' + sessionStorage.getItem("access_token_invoice"));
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
                    //alert(err.responseText);
                    //window.location.href = "../../General/ErrorPage.aspx?Mode=AJAXError&Error=" + err + ""
                }
            });
            return ajaxResult;
        }


        function ajaxCall(url, type, contentType, dataType, data) {
            var ajaxResult;

            $.ajax({
                url: url,
                type: "POST",
                data: data,
                async: false,
                dataType: "json",
                contentType: "application/json;charset-utf=8",

                success: function (data) {

                    ajaxResult = data;
                },
                error: function (err) {

                    console.log(err);
                    window.location.href = "../../General/ErrorPage.aspx?Mode=AJAXError&Error=" + err + "";
                }
            });
            return ajaxResult;
        }


        //for Loader Start
        function StartLoader(bodyID) {
            var progress2 = new LoadingOverlayProgress({
                bar: {
                    "background": "#ddd",
                    "top": "50px",
                    "height": "30px",
                    "border-radius": "15px",
                    "background": " url('../../../Whizible2.0/dist/img/KloaderImage.gif') rgba( 255, 255, 255, .8 ) 100% 100% no-repeat"
                },

            });
            $(bodyID).LoadingOverlay("show", {
                custom: progress2.Init()
            });
        }

        //for Loader Stop
        function StopAjaxLoader(bodyID) {
            // This gets executed when the content is loaded
            $(bodyID).LoadingOverlay("hide", {

            });

        }

        //for restrict Alphabets
        function restrictAlphabets(e) {
            var x = e.which || e.keycode;
            if ((x >= 48 && x <= 57) || x == 8 ||
                (x >= 35 && x <= 40) || x == 46)
                return true;
            else
                return false;
        }

      

        //For Select All Checkbox of Grid
        $(".chckHead").change(function () {
            var allPages = tbl_New.fnGetNodes();
            if (allPages.length > 0) {
                var checked = $(this).is(':checked');
                if (checked) {
                    $('input[type="checkbox"]', allPages).prop('checked', true);
                    var rows = $("#PTtbl").dataTable().fnGetNodes();
                    for (var i = 0; i < rows.length; i++) {
                        SelectedID.push(parseInt($(rows[i]).find("#hdn_ParameterID").val()));
                    }

                } else {
                    $('input[type="checkbox"]', allPages).prop('checked', false);
                    SelectedID = [];
                }
            }
        });

        //For Select CheckBox
        function GetSelect(currentObject) {
            var row = $(currentObject).closest("tr");
            if (row.find('input[type="checkbox"]').is(':checked')) {
                SelectedID.push(parseInt(row.find('#hdn_ParameterID').val()));
            }
            else {
                if (SelectedID != 'undefined' && SelectedID.length > 0) {
                    var removeIns = row.find('#hdn_ParameterID').val();
                    SelectedID.remove(parseInt(removeIns));
                }
            }

        }
        Array.prototype.remove = function () {
            var what, a = arguments, L = a.length, ax;
            while (L && this.length) {
                what = a[--L];
                while ((ax = this.indexOf(what)) !== -1) {
                    this.splice(ax, 1);
                }
            }
            return this;
        };

        //Check Select All check or unchecked
        function checkUncheck() {
            if (tbl_New.$('input:checked').length == tbl_New.fnGetNodes().length) {
                $(".chckHead").prop("checked", true);
            } else {
                $(".chckHead").prop("checked", false);
            }
        }

        //For Delete Timesheet
        function DeleteDetails() {
            //debugger;
            if (tbl_New.$('input:checked').length == 0) {
                alertify.error('<%= MyBase.GetResourceString("C_AtLeastRecord")%>');
                return false;
            } else {
                $("#deleteinfomodal").modal('show');
            }
        }

        //For Get Project Timesheet Comments
        function GetProjectTimesheetComments(TimesheetNo) {
            var Parameters = {
                TimesheetNo: encodeURI(TimesheetNo)
            }
            var param = JSON.stringify(Parameters)
            var strResult = AJAXCallWithResult("/api/PM_ProjectTimesheet/GetProjectTimesheetComments", param, false);
            if (strResult.length != 0) {
                for (var i = 0; i < strResult.length; i++) {
                    $("#viewcomment").modal('show');
                    $("#txtComments").text(strResult[i].comments);
                    $("#txtComments").val(strResult[i].comments);
                }
               
            }
        }


         //For Check SpecialCharacter
        function checkSpecialCharacter(value, WebConfigSpecialCharacters) {
            if (WebConfigSpecialCharacters != '') {
                var regularExpression = WebConfigSpecialCharacters;
                regularExpression += '"';
                var isSpecialCharacter = 0;
                for (var i = 0; i < regularExpression.length; i++) {
                    if (value.indexOf(regularExpression[i]) != -1) {
                        isSpecialCharacter = 1
                    }
                }
                if (isSpecialCharacter == 1) {
                    return true;
                }
                else {
                    return false;
                }
            }
            else {
                return false;
            }
        }

        //For Delete Action 
        function DeleteData(DeleteAction) {
            //debugger;
            if (DeleteAction == "1") { /*--Action Yes*/
                var isSelectedID = SelectedID.toString();
                if (isSelectedID.length > 0) {
                    var Parameters = {
                        UniqueIDs: encodeURI(isSelectedID),
                        ProjectID: encodeURI(ProjectID)
                    }

                    var param = JSON.stringify(Parameters)
                    var strResult = AJAXCallWithResult("/api/PM_ProjectTimesheet/DeleteProjectTimesheetDetails", param, false);
                    if (strResult.length != 0) {
                        if (strResult[0].ack == "success") {
                            if (strResult[0].strResult.indexOf("deleted successfully") != -1) {
                                alertify.success(strResult[0].strResult);
                                if (IsFilterApply == 1 && $("#cboProjectFilter").val() != 0) {
                                    FilterProjectID = $('#cboProjectFilter').val()
                                } else {
                                    FilterProjectID = $("#cboProject").val();
                                }
                                GetProjectTimesheetList(null, FilterProjectID);
                                $(".chckHead").prop("checked", false);
                            } else {
                                alertify.error(strResult[0].strResult);

                            }

                        }
                    }
                    $(".chckHead").prop("checked", false);
                    $(".chcktbl").prop("checked", false);
                    //To Clear Filter
                    var allPages = tbl.fnGetNodes();
                    if (allPages.length > 0) {
                        $('input[type="checkbox"]', allPages).prop('checked', false);
                    }
                }
            } else {
                /*--Action No*/
                $(".chckHead").prop("checked", false);
                $(".chcktbl").prop("checked", false);
                //To Clear Filter
                var allPages = tbl.fnGetNodes();
                if (allPages.length > 0) {
                    $('input[type="checkbox"]', allPages).prop('checked', false);
                }

            }
            SelectedID = [];
            isSelectedID = "";
            // GetDetails();
        }

       
        //For Apply Filter
        function ApplyFilter() {
            var QueryText = "";
            if ($('#cboProjectFilter').val() == 0 && $('#txtfromDateFilter').val().trim() == "" && $('#txttoDateFilter').val().trim() == "" && $('#txtAW').val().trim() == "" && $('#txtTimesheetID').val().trim() == "" && $('#cboStatus').val() == 0) {
                alertify.set('notifier', 'position', 'top-right');
                alertify.error("<%= MyBase.GetResourceString("A_SelectFilter")%>", 'error');
                $('#cboProjectFilter').focus();
                return;
            }
            else {
                StartLoader("#bodyPreloader");
                IsFilterApply = 1;
                if (IsFilterApply == 1 && $("#cboProjectFilter").val() != 0) {
                    FilterProjectID = $('#cboProjectFilter').val()
                } else {
                    FilterProjectID =  $("#cboProject").val();
                }
                GetProjectTimesheetList(null, FilterProjectID);
                // $("#filterpanel").removeClass("in");
                $("#AdvanceFilterIcon").addClass("activefilter");
                $(".clearalllink").css("display", "inline-block");
                $(".filter .fa-filter").css("color", "#1359a6");
                $(".filter button").css("background", "#1359a6");
                $(".fa-filter").css("color", "#FFFFFF");
                $(".filterpanel").removeClass('show');
                
                StopAjaxLoader("#bodyPreloader");
                alertify.success("<%= MyBase.GetResourceString("A_FilterApplied") %>");
            }
        }

        //For Saved Filter
        function btnSaveAndApplyFilter_Onclick() {
            if ($('#cboProjectFilter').val() == 0 && $('#txtfromDateFilter').val().trim() == "" && $('#txttoDateFilter').val().trim() == "" && $('#txtAW').val().trim() == "" && $('#txtTimesheetID').val().trim() == "" && $('#cboStatus').val() == 0) 
             {
                alertify.set('notifier', 'position', 'top-right');
                alertify.error('<%= MyBase.GetResourceString("A_SelectFilter")%>', 'error');
                $('#cboProjectFilter').focus();
                return;
            }
            else {
                $("#saveAndApplyFilter").modal('show');
                $(".canclesaveasbtn").click(function () {
                    $("#txtFilterName").val('');
                });
            }
        }

        //For Duplicated Filter
        function checkDuplicateFilter(Flag, FilterID, filtername, TagID) {
            var isFilterExists = 0;
            if (FilterID == "" || Flag == 0) {
                FilterID = "0";
                Flag = "0";
            }
            var Parameters = {
                Flag: encodeURI(Flag),
                FilterID: encodeURI(FilterID),
                FilterName: encodeURI(filtername),
                TagID: encodeURI(1049),
                UserID: UserID
            }
            var param = JSON.stringify(Parameters);
            var data = AJAXCallWithResult("/api/PM_ProjectTimesheet/chkFilterExists", param, false);
            if (data != "") {
                if (data == 0) {
                    isFilterExists = 0;
                }
                else if (data == 1) {
                    alertify.set('notifier', 'position', 'top-right');
                    alertify.error("<%= MyBase.GetResourceString("A_FNameAlredyExist") %>");
                    $("#txtFilterName").focus();
                    isFilterExists = 1;
                }
            } else {
                window.location.href = "../../General/CommonPage.aspx?MasterTagID=1836";
            }
            return isFilterExists;
        }

        //Function to save the filter and Apply the filter 
        function SaveFilterValidation() {
            var FilterName = $("#txtFilterName").val().trim();
            FilterID = GlobalFilterID;
            if (FilterName != GlobalFilterName) {
                FilterID = 0;
                FilterId = 0;
            }
            FilterName = FilterName.replace(/'/g, "''");
            if (FilterName != "" && FilterName != null) {
                if (checkSpecialCharacter(FilterName, WebConfigSpecialCharacters) == true) {
                    alertify.set('notifier', 'position', 'top-right');
                    alertify.error('Filter name should not contain any of these ' + WebConfigSpecialCharacters + ' characters.');
                    $("#txtFilterName").focus();
                }
                else {
                    var filterExists = 0;
                    if (savedFilterName == "") {
                        filterExists = checkDuplicateFilter(GlobalFilterFlag, GlobalFilterID, FilterName, 1049);
                    }
                    if (filterExists == 0) {
                        StartLoader("#bodyPreloader");
                        SavedFilters(FilterName);
                        IsFilterApply = 1;
                        $("#txtFilterName").val("");
                        $("#saveAndApplyFilter").modal('hide');
                        StopAjaxLoader("#bodyPreloader");
                    }
                }
            }
            else {
                alertify.set('notifier', 'position', 'top-right');
                alertify.error("<%= MyBase.GetResourceString("A_FilterNameBlank") %>");
                $("#txtFilterName").focus();
            }
        }

        //SaveAndApply Filter Functionality
        function SavedFilters(FilterName) {
            //debugger;
            if (FilterName != GlobalFilterName && FilterID == "0") {
                Flag = 0;
            }
            else {
                Flag = 1;
            }

            var FromDate = $("#txtfromDateFilter").val().trim();
            var ToDate = $("#txttoDateFilter").val().trim();
            var ActualWork = $("#txtAW").val().replace("'", "''").trim();
            var TimesheetID = $("#txtTimesheetID").val().trim();
            var FilterProjectID = $("#cboProjectFilter").val();

            if ($("#cboStatus option:selected").text() == "Select Status") {
                var Status = '';
            }
            else {
                var Status = $("#cboStatus option:selected").text().replace("'", "''");
            }

         
            var Parameter = {
                ProjectID: FilterProjectID,
                FromDate: FromDate,
                ToDate: ToDate,
                ActualWork: ActualWork,
                TimesheetID: TimesheetID,
                Status: Status
            }
            var param = JSON.stringify(Parameter);
            var QueryText = param;
            if (QueryText != '') {
                Parameter = {
                    TagID: 1049,
                    UserID: encodeURI(UserID),
                    FilterName: encodeURI(FilterName),
                    LoginType: encodeURI(LoginType),
                    QueryText: encodeURI(QueryText),
                    UserName: encodeURI(UserName),
                    Flag: encodeURI(Flag),
                    FilterID: encodeURI(FilterID)
                }
                var param = JSON.stringify(Parameter);
                var strResult = AJAXCallWithResult("/api/PM_ProjectTimesheet/SavedFilters", param, false);
                if (strResult != null || strResult != "") {
                    GlobalFilterID = strResult;
                    GlobalApplyID = strResult;
                    GlobalApplyID = "Apply" + GlobalApplyID
                    $('.filterpanel').removeClass('show');
                    ApplyCheckFilter(GlobalApplyID);
                    alertify.success("<%= MyBase.GetResourceString("A_FilterApplied") %>");
                    $(".clearalllink").css("display", "inline-block");
                    $(".filter .fa-filter").css("color", "#1359a6");
                    $(".filter button").css("background", "#1359a6");
                    $(".fa-filter").css("color", "#FFFFFF");
                    $("#filterpanel").removeClass("in");
                    $("#AdvanceFilterIcon").removeClass("activefilter");
                    $(".filterpanel").removeClass('show');
                } else {
                    window.location.href = "../../General/CommonPage.aspx?MasterTagID=1836";
                }
            }
        }

        //Clear Project Main Filter
        function ClearMainFilter() {
            if (IsFilterApply == 1 && $("#cboProjectFilter").val() != 0) {
                $("#cboProject").val("0");
            } else {
                $("#cboProject").val(ProjectID);
            }

        }

        // Getting QueryText From Perticular FilterID
        function ApplyCheckFilter(ApplyID) {
            if (GlobalApplyID == "") {
                GlobalApplyID = ApplyID;
            }
            else if (GlobalApplyID != ApplyID) {
                GlobalApplyID = ApplyID;
            }
            else {
                ApplyID = GlobalApplyID;
            }
            var FilterID = ApplyID.replace("Apply", "");
            if (FilterID != undefined) {
                StartLoader("#bodyPreloader");
                var Parameter = {
                    FilterID: encodeURI(FilterID),
                    UserID: encodeURI(UserID)
                }
                var param = JSON.stringify(Parameter);
                var result = AJAXCallWithResult("/api/PM_ProjectTimesheet/EditFilterData", param, false);
                if (result != "") {
                    for (var i = 0; i < result.length; i++) {
                        var QueryText = result[i]["WhereClause"];
                        //var NewQueryText = result[i]["WhereClause"];
                        GlobalFilterName = result[i]["FilterName"];
                        IsFilterApply = 1;
                    }
                    if (QueryText != null) {
                        QueryText = QueryText.toString().replace(/'/g, "''");
                        $("#txtFilterName").val(GlobalFilterName);
                        var filterValues = jQuery.parseJSON(QueryText);
                    }

                    GlobalQueryText = QueryText;
                    if (IsFilterApply == 1 && filterValues.ProjectID != 0) {
                        $('#cboProjectFilter').val(filterValues.ProjectID);
                        FilterProjectID = $('#cboProjectFilter').val()
                    } else {
                        FilterProjectID = $("#cboProject").val();
                    }
                    GetProjectTimesheetList(QueryText, FilterProjectID)
                    var sibling = $('label[id^="Apply"]')
                    if ($("#" + ApplyID).parent().find("input").prop("checked") == true) {
                        $("#" + ApplyID).parent().find("input").prop("checked", true);
                        $("#" + ApplyID).removeAttr("data-original-title", "");
                        $("#" + ApplyID).attr("data-original-title", "Applied Filter");
                    }
                    else if ($("#" + ApplyID).parent().find("input").prop("checked") == false) {
                        $(sibling).each(function () {
                            var IsApplyFilter = 0;
                            var id = this.id;
                            if (ApplyID == this.id) {
                                IsApplyFilter = 1;
                                $("#" + id).parent().find("input").prop("checked", true);
                                $("#" + ApplyID).removeAttr("data-original-title", "");
                                $("#" + ApplyID).attr("data-original-title", "Applied Filter");
                            }

                            else if ("Default" + ApplyID == this.id) {
                                if (IsApplyFilter != 1) {
                                    $("#" + id).parent().find("input").prop("checked", true);
                                    $("#" + ApplyID).removeAttr("data-original-title", "");
                                    $("#" + ApplyID).attr("data-original-title", "Applied Filter");
                                }
                            }
                            else {
                                $("#" + id).parent().find("input").prop("checked", false);
                                $("#" + ApplyID).removeAttr("data-original-title", "");
                                $("#" + ApplyID).attr("data-original-title", "Applied Filter");
                            }
                        });
                    }
                    $(".filter button[aria-expanded='true'] .fa-filter").css("color", "#1359a6");
                    $(".filter .fa-filter").css("color", "#1359a6");

                    //$("#AdvanceFilterIcon").addClass("activefilter");
                    //$(".clearalllink").css("display", "inline-block");
                    //$(".filter button").css("background", "#1359ac");
                    //$(".fa-filter").css("color", "#ffffff");
                    //$(".filterpanel").removeClass('show');


                    //$(".filter button[aria-expanded='true'] .fa-filter").css("color", "#1359a6");
                    //$(".filter .fa-filter").css("color", "#1359a6");

                    $("#AdvanceFilterIcon").addClass("activefilter");
                    $(".clearalllink").css("display", "inline-block");
                    $(".filter button").css("background", "#1359ac");
                    $(".fa-filter").css("color", "#ffffff");
                    StopAjaxLoader("#bodyPreloader");
                }
                else {
                    window.location.href = "../../General/CommonPage.aspx?MasterTagID=1836";
                }
            }
        }


        //Edit Filter 
        function EditFilter(EditID) {
            StartLoader("#bodyPreloader");
            Flag = 1;
            FilterID = EditID.replace("Edit", "");
            if (FilterID != "") {
                GlobalFilterID = FilterID;
                GlobalFilterFlag = 1;
                var Parameter = {
                    FilterID: encodeURI(FilterID),
                    UserID: encodeURI(UserID)
                }
                var param = JSON.stringify(Parameter);
                var result = AJAXCallWithResult("/api/PM_ProjectTimesheet/EditFilterData", param, false);
                if (result != "") {
                    //debugger;
                    for (var i = 0; i < result.length; i++) {
                        var QueryText = result[i].WhereClause;
                        GlobalFilterName = result[i].FilterName;
                    }
                    //BindBasicFilters(QueryText, "Filter");

                    var filterValues = jQuery.parseJSON(QueryText);
                    $("#txtFilterName").val(GlobalFilterName);
                    $("#txtfromDateFilter").val(filterValues.FromDate);
                    $("#txttoDateFilter").val(filterValues.ToDate);
                    $("#txtAW").val(filterValues.ActualWork);
                    $("#cboStatus").val(filterValues.Status);
                    $("#txtTimesheetID").val(filterValues.TimesheetID);
                    $("#cboProjectFilter").val(filterValues.ProjectID);
                    $(".filterpanel").addClass("in");
                    $(".filterpanelbody").addClass("active");
                    $('.nav-tabs li:last-child').addClass('active');
                    $('#basicfilters').addClass('active');
                  
                }
                else {
                    window.location.href = "../../General/CommonPage.aspx?MasterTagID=1836";
                }
            }
            StopAjaxLoader("#bodyPreloader");
        }

        // List Of All Saved Filters
        function AllMyFilters() {
            $(".tooltip").remove();
            Parameter = {
                TagID: 1049,
                LoginType: encodeURI(LoginType),
                UserID: encodeURI(UserID)
            }
            var param = JSON.stringify(Parameter);
            var strResult = AJAXCallWithResult("/api/PM_ProjectTimesheet/AllMyFilters", param, false);
            if (strResult.Error != "") {
                MyFiltersList(strResult);
            }
            else {
                window.location.href = "../../General/CommonPage.aspx?MasterTagID=1836";
            }
        }

        // Plotting Filter In My Filter DropDown
        function MyFiltersList(result) {
            var strHTML = "";
            for (var i = 0; i < result.length; i++) {
                var FilterID = result[i]["FilterId"];
                var FilterName = result[i]["FilterName"];
                var QueryText = result[i]["QueryText"];

                strHTML += ' <li>'
                if (result[i].SetDefault == true) {
                    strHTML += '<label class="customradio">'
                    strHTML += '<input class="myfilter_selectprocheckbox" data-toggle="tooltip" data-placement="bottom" id="Default' + FilterID + '" type="radio" name="project2" checked="checked" onclick="SetDefaultFilter(this.id,&quot;default&quot;)">'
                    strHTML += '<span data-bs-toggle="tooltip" data-bs-placement="right" title="Set Default Filter" class="checkmark"></span>'
                    strHTML += '</label>'
                    strHTML += '<label class="">'
                    strHTML += '<span for="project2" class="radiotextsty filtername">' + FilterName + '</span>'
                    strHTML += '</label>'
                    strHTML += '<div class="issfilter_actiondropdown">'
                    strHTML += '<div class="custom_chckbox_markblue">'
                    strHTML += '<input id="ModuleselproOne" checked="" type="checkbox" name="">'
                    strHTML += '<label data-bs-toggle="tooltip" data-bs-container="body" data-bs-placement="bottom" title="Apply filter" for="IssueselproOne" id="Apply' + FilterID + '" onclick="ApplyCheckFilter(this.id)" class="filterid"></label>'
                    strHTML += '</div>'
                    strHTML += '<span><i data-bs-toggle="tooltip" data-bs-container="body" data-bs-placement="bottom" title="Edit Filter" class="fas fa-pencil-alt" id="Edit' + FilterID + '" onclick="EditFilter(this.id)"></i></span>'
                    strHTML += '<span><i data-bs-toggle="tooltip" data-bs-container="body" data-bs-placement="bottom" title="Delete Filter" class="far fa-trash-alt" id="Default' + FilterID + '" onclick="DefaultDeleteFilter(this.id)"></i></span>'
                }
                else {
                    strHTML += '<label class="customradio">'
                    strHTML += '<input class="myfilter_selectprocheckbox" data-bs-toggle="tooltip" data-bs-placement="bottom" id="Default' + FilterID + '" type="radio" name="project2" onclick="SetDefaultFilter(this.id)">'
                    strHTML += '<span data-bs-toggle="tooltip" data-bs-placement="right" title="Set Default Filter" class="checkmark"></span>'
                    strHTML += '</label>'
                    strHTML += '<label class="">'
                    strHTML += '<span for="project2" class="radiotextsty filtername">' + FilterName + '</span>'
                    strHTML += '</label>'
                    strHTML += '<div class="issfilter_actiondropdown">'
                    strHTML += '<div class="custom_chckbox_markblue">'
                    strHTML += '<input id="ModuleselproOne" type="checkbox" name="">'
                    strHTML += '<label data-bs-toggle="tooltip" data-container="body" data-placement="bottom" title="Apply Filter" for="IssueselproOne" id="Apply' + FilterID + '" onclick="ApplyCheckFilter(this.id)" class="filterid"></label>'
                    strHTML += '</div>'
                    strHTML += '<span><i data-bs-toggle="tooltip" data-bs-container="body" data-bs-placement="bottom" title="Edit Filter" class="fas fa-pencil-alt" id="Edit' + FilterID + '" onclick="EditFilter(this.id)"></i></span>'
                    strHTML += '<span><i data-bs-toggle="tooltip" data-bs-container="body" data-bs-placement="bottom" title="Delete Filter" class="far fa-trash-alt" id="' + FilterID + '" onclick="DefaultDeleteFilter(this.id)"></i></span>'
                }
                strHTML += '</div>'
                strHTML += '</li>'
            }
            $("#MyFiltersdropdown").html(strHTML);
            $('[data-bs-toggle="tooltip"]').tooltip();
            if (GlobalApplyID != null && GlobalApplyID != "") {
                ApplyCheckFilter(GlobalApplyID);
            }
            else {
                ClearFilterApplied();
            }
        }

        //To clear the applied filter arrow after click on clear filter button
        function ClearFilterApplied() {
            $('table').resize();
            var sibling = $('label[id^="Apply"]');
            $(sibling).each(function () {
                var id = this.id;
                if ($("#" + id).parent().find("input").prop("checked") == true) {
                    $("#" + id).parent().find("input").prop("checked", false);
                    $("#" + id).removeAttr("data-original-title", "");
                    $("#" + id).attr("data-original-title", "Apply Filter");
                }
            });
        }

        //Delete Filter 
        function DefaultDeleteFilter(DefaultID)
        {
            StartLoader("#bodyPreloader");
            //debugger;
            var NewDeleteFilterID = DefaultID.replace("Default", "");
            NewDeleteFilterID = DefaultID.replace("Apply", "");

            if (NewDeleteFilterID == DefaultID) {
                GlobalApplyID = '';
            }
            GlobalQueryText = null;
            if (DefaultID.indexOf("Default") > -1) {
                var FilterID = DefaultID.replace("Default", "");
                DeleteFilter(FilterID);
                if (IsFilterApply == 1 && $("#cboProjectFilter").val() != 0) {
                    FilterProjectID = $('#cboProjectFilter').val()
                } else {
                    FilterProjectID = $("#cboProject").val();
                }
                GetProjectTimesheetList(null, FilterProjectID);
                $(".filterpanel").removeClass('show');
            }
            else {
                DeleteFilter(DefaultID);
                GetDefaultFilter();
            }
            StopAjaxLoader("#bodyPreloader");
        }
        $(document).on("click", function () {
            $(".tooltip").remove();
        });

         //Delete Filter 
        function DeleteFilter(FilterID) {
            if (FilterID != undefined) {
                Parameter = {
                    FilterID: encodeURI(FilterID),
                    UserID: encodeURI(UserID)
                }
                var param = JSON.stringify(Parameter);
                var strResult = AJAXCallWithResult("/api/PM_ProjectTimesheet/DeleteFilter", param, false);
                if (strResult == "0" || strResult == 0) {
                    alertify.success("<%= MyBase.GetResourceString("A_FilterDelete") %>");
                   
                    ClearBasicFilter();
                    AllMyFilters();
                    $("#txtFilterName").val('');
                }
                else {
                    window.location.href = "../../General/CommonPage.aspx?MasterTagID=1836";
                }
                $("button.filter").css("background", "none");
                $(".fa-filter").css("color", "#464a4c");
            }
        }

        //Get the default filter
        function GetDefaultFilter() {
            var Parameter = {
                TagID: 1049,
                LoginType: encodeURI(LoginType),
                UserID: encodeURI(UserID),
            }
            var param = JSON.stringify(Parameter);
            var strResult = AJAXCallWithResult("/api/PM_ProjectTimesheet/GetDefaultFilter", param, false);
            if (strResult.Error != "Error") {
                //debugger;
                FilterID = strResult.FilterID;
                var QueryText = strResult.QueryText;
                if (QueryText != null) {
                    GlobalApplyID = "Apply" + FilterID;
                    QueryText = QueryText.toString().replace(/'/g, "''");
                    GlobalQueryText = QueryText;
                    $(".filterpanel").removeClass('in');
                    $(".filterpanel").removeClass('show');
                    $(".filter").css("color", "transperent");
                    $(".clearalllink").css("display", "inline-block");
                    $(".filter .fa-filter").css("color", "#1359a6");
                    $(".filter button").css("background", "#1359a6");
                    $(".fa-filter").css("color", "#FFFFFF");
                    //$(".filter button").css("background", "#1359a6");
                    $(".fa-filter").css("color", "#FFFFFF");
                    $(".filter button").addClass("activfltr");

                }
                else {
                    $(".clearalllink").css({ "display": "none" });
                    $(".filter").css("color", "transperent");
                    $(".filter .fa-filter").css("color", "#464a4c");
                    $(".filter button").css("background", "none");
                }
                if (IsFilterApply == 1 && $("#cboProjectFilter").val() != 0) {
                    FilterProjectID = $('#cboProjectFilter').val()
                } else {
                    FilterProjectID = $("#cboProject").val();
                }
                GetProjectTimesheetList(QueryText, FilterProjectID);
            }
            else {
                window.location.href = "../../General/CommonPage.aspx?MasterTagID=1836";
            }
        }

        var AllFields = ["txtfromDateFilter", "txttoDateFilter", "txtAW", "cboStatus", "txtTimesheetID", "cboProjectFilter"];

        function ClearAll() {
            StartLoader("#bodyPreloader");
            IsFilterApply = 0;
            ClearBasicFilter();
            ClearMainFilter();
            $("#cboProjectFilter").val(ProjectID);
            GetProjectTimesheetList(null, ProjectID);
            GlobalApplyID = "";
            GlobalQueryText = "";
            savedFilterName = "";
            GlobalFilterID = "0";
            GlobalFilterName = "";
            FilterID = "";
            $('table').resize();
            $(".clearalllink").css({ "display": "none" });
            $(".filter").css("color", "transperent");
            $(".filter .fa-filter").css("color", "#464a4c");
            $(".filter button").css("background", "none");
            $("#filterpanel").removeClass('show');
            //$("#filterpanel").removeClass('show');
           // $("#filterpanel").css({ "display": "none" });
            StopAjaxLoader("#bodyPreloader");
        }

        //Clear Applied Filter
        function ClearBasicFilter() {
            for (var i = 0; i < AllFields.length; i++) {
                if (AllFields[i].indexOf('cbo') != -1) {
                    $('#' + AllFields[i]).val('0');
                }
                else {
                    $('#' + AllFields[i]).val('');
                }
                $("#cboProjectFilter").val('<%= Session("intProjectID") %>');
                $(".tooltip").remove();
            }
        }

        //SetDefault Filter 
        var flag = 0;
        function SetDefaultFilter(DefaultFilterID, flag) {
            //debugger;
            var removeDefault = 0;
            if (flag == "default") {
                removeDefault = 1;
            }
            var FilterID = DefaultFilterID.replace("Default", "");
            if (FilterID != undefined) {
                Parameter = {
                    LoginType: encodeURI(LoginType),
                    UserID: encodeURI(UserID),
                    TagID: 1049,
                    FilterID: encodeURI(FilterID),
                    Flag: removeDefault
                }
                var param = JSON.stringify(Parameter);
                var strResult = AJAXCallWithResult("/api/PM_ProjectTimesheet/SetDefaultFilter", param, false);
                if (strResult == 0) {
                    if (removeDefault == 0) {
                        FilterID = "Apply" + FilterID;
                        ApplyCheckFilter(FilterID);
                        alertify.success("<%= MyBase.GetResourceString("A_SetdefaultFilter") %>");
                        $(".clearalllink").css("display", "inline-block");
                        $(".filter button").css("background", "#1359ac");
                        $(".fa-filter").css("color", "#ffffff");
                    } else {
                        FilterID = "Apply" + FilterID;
                        ApplyCheckFilter(FilterID);
                        GlobalQueryText = null;
                        IsFilterApply = 0;
                        //if (IsFilterApply == 1 && $("#cboProjectFilter").val() != 0) {
                        //    FilterProjectID = $('#cboProjectFilter').val()
                        //} else {
                        //    FilterProjectID = $("#cboProject").val();
                        //}
                        $('#cboProjectFilter').val('<%= Session("intProjectID") %>')
                        GetProjectTimesheetList(null, $("#cboProject").val());
                        alertify.success("<%= MyBase.GetResourceString("A_RemovedDefaultFilter") %>");
                        $(".clearalllink").css({ "display": "none" });
                        $(".filter button").css("background", "none");
                        $(".fa-filter").css("color", "#464a4c");
                    }
                }
                else {
                    window.location.href = "../../General/CommonPage.aspx?MasterTagID=1836";
                }
            }
        }



    </script>

</body>

</html>