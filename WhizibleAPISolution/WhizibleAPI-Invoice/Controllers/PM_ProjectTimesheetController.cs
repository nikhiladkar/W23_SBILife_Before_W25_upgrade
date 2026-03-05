using System;
using System.Collections.Generic;
using System.Linq;
using System.Net;
using System.Net.Http;
using System.Web.Http;
using System.Data;
using System.Web;
using WhizibleAPI.Models.PM;

namespace WhizibleAPI.Controllers
{
    public class PM_ProjectTimesheetController : ApiController
    {
        //For Get ProjectTimesheetList
        [Authorize, App_Start.ValidateHeaders]
        [HttpPost]
        public DataTable PM_ProjectTimesheetList([FromBody] ProjectTimesheet Parameters)
        {
            DataTable result;
            string query = "";
            query = "EXEC usp_Whizible2_tbl_PM_TimeSheetInvoice " + HttpUtility.UrlDecode(Convert.ToString(Parameters.ProjectID)) + ",'" + HttpUtility.UrlDecode(Convert.ToString(Parameters.FromDate)) + "','" + HttpUtility.UrlDecode(Convert.ToString(Parameters.ToDate)) + "','" + HttpUtility.UrlDecode(Convert.ToString(Parameters.ActualWork)) + "','" + HttpUtility.UrlDecode(Convert.ToString(Parameters.TimesheetID)) + "','" + HttpUtility.UrlDecode(Convert.ToString(Parameters.Status)) + "'";
            result = CommonFunctions.Data.GetDataTable(query, true, CommonController.connectionString);
            return result;
        }

        //For Get DeleteTimesheetList
        [HttpPost]
        [Authorize, App_Start.ValidateHeaders]
        public DataTable DeleteProjectTimesheetDetails([FromBody] ProjectTimesheet Parameters)
        {
            DataTable dt = CommonFunctions.Data.GetDataTable("USP_Whizible2_Del_tbl_PM_ProjectTimesheet '" + HttpUtility.UrlDecode(Parameters.UniqueIDs) + "'," + HttpUtility.UrlDecode(Convert.ToString(Parameters.ProjectID)) + "", true, CommonController.connectionString);
            return dt;
        }

        //For Get ProjectTimesheetApproveReject Comments
        [HttpPost]
        [Authorize, App_Start.ValidateHeaders]
        public DataTable GetProjectTimesheetComments([FromBody] ProjectTimesheet Parameters)
        {
            DataTable dt = CommonFunctions.Data.GetDataTable("USP_Whizible2_tbl_PM_TimeSheetInvoicecomments " + HttpUtility.UrlDecode(Convert.ToString(Parameters.TimesheetNo)) + "", true, CommonController.connectionString);
            return dt;
        }

        // For Check Filter Name Exists or not
        [Authorize, App_Start.ValidateHeaders]
        [HttpPost]
        public object chkFilterExists([FromBody] ProjectTimesheet Parameters)
        {
            string Flag;
            string strSQL = "Exec usp_Whizible2_chk_FilterName_Exists_ForWBS '"
            + HttpUtility.UrlDecode(Convert.ToString(Parameters.Flag)) + "','"
            + HttpUtility.UrlDecode(Convert.ToString(Parameters.FilterID)) + "','"
            + HttpUtility.UrlDecode(Parameters.FilterName).Replace("'", "''").Replace("\r\n", "\n").Replace("\r", "\n").Replace("\n", "\r\n") + "', "
            + HttpUtility.UrlDecode(Convert.ToString(Parameters.TagID)) + ",0,"
            + HttpUtility.UrlDecode(Convert.ToString(Parameters.UserID));
            Flag = Convert.ToString(CommonFunctions.Data.CheckIsDBNull(CommonFunctions.Data.GetDataScalar(strSQL, true, CommonController.connectionString), ""));
            return Flag;
        }

        // For Check Saved Filter
        [HttpPost]
        [Authorize, App_Start.ValidateHeaders]
        public object SavedFilters([FromBody] ProjectTimesheet Parameters)
        {
            string strSQL = "";
            strSQL = "Exec usp_Whizible2_Ins_tbl_Whizible2_Filter_Query " + Parameters.TagID + ",0,"
                                                            + HttpUtility.UrlDecode(Convert.ToString(Parameters.UserID)) + ", '"
                                                            + HttpUtility.UrlDecode(Parameters.FilterName) + "', '"
                                                            + HttpUtility.UrlDecode(Parameters.LoginType) + "' ,'"
                                                            + HttpUtility.UrlDecode(Parameters.QueryText) + "','"
                                                            + HttpUtility.UrlDecode(Parameters.UserName) + "',"
                                                            + HttpUtility.UrlDecode(Convert.ToString(Parameters.Flag)) + ","
                                                            + HttpUtility.UrlDecode(Convert.ToString(Parameters.FilterID));

            object dt = CommonFunctions.Data.GetDataScalar(strSQL, true, CommonController.connectionString);
            return dt;
        }

        // For Check Edit Filter
        [HttpPost]
        [Authorize, App_Start.ValidateHeaders]
        public object EditFilterData([FromBody] ProjectTimesheet Parameters)
        {
            string strSQL;
            strSQL = "Exec usp_sel_ByFilterID_tbl_Whizible2_Filter_Query " + HttpUtility.UrlDecode(Convert.ToString(Parameters.FilterID));
            System.Data.DataTable dt = CommonFunctions.Data.GetDataTable(strSQL, true, CommonController.connectionString);
            return dt;
        }


        // For Get All My Save Filter

        [HttpPost]
        [Authorize, App_Start.ValidateHeaders]
        public object AllMyFilters([FromBody] ProjectTimesheet Parameters)
        {
            string strSQL = "";
            strSQL = "Exec usp_sel_tbl_Whizible2_Filter_Query 0,"
            + Parameters.TagID + ",'"
            + HttpUtility.UrlDecode(Parameters.LoginType) + "' ,"
            + HttpUtility.UrlDecode(Convert.ToString(Parameters.UserID));
            DataTable dt = new DataTable();
            dt = CommonFunctions.Data.GetDataTable(strSQL, true, CommonController.connectionString);
            return dt;
        }

        // For Delete Filter
        [HttpPost]
        [Authorize, App_Start.ValidateHeaders]
        public object DeleteFilter([FromBody] ProjectTimesheet Parameters)
        {
            string strSQL = "";
            strSQL = "Exec usp_Whizible2_del_tbl_Whizible2_Filter_Query " + HttpUtility.UrlDecode(Convert.ToString(Parameters.FilterID));
            DataTable dt = new DataTable();
            dt = CommonFunctions.Data.GetDataTable(strSQL, true, CommonController.connectionString);
            return dt;
        }

        // To Set Default Applied Filter
        [HttpPost]
        [Authorize, App_Start.ValidateHeaders]
        public object SetDefaultFilter([FromBody] ProjectTimesheet Parameters)
        {
            string strSQL = "";
            strSQL = "Exec usp_Whizible2_Upd_tbl_Whizible2_Filter_Query_SetDefaultFilter 0,'"
            + HttpUtility.UrlDecode(Parameters.LoginType) + "' ,"
            + HttpUtility.UrlDecode(Convert.ToString(Parameters.UserID)) + ","
            + Parameters.TagID + ","
            + HttpUtility.UrlDecode(Convert.ToString(Parameters.FilterID)) + ","
            + HttpUtility.UrlDecode(Convert.ToString(Parameters.Flag));
            DataTable dt = new DataTable();
            dt = CommonFunctions.Data.GetDataTable(strSQL, true, CommonController.connectionString);
            return dt;
        }

        // For Get Default Applied Filter
        [Authorize, App_Start.ValidateHeaders]
        [HttpPost]
        public FilterQuery GetDefaultFilter([FromBody] ProjectTimesheet Parameter)
        {
            string strSQL = "";
            IDataReader DefaultQueryFilter;
            FilterQuery DefaultQuery = new FilterQuery();

            strSQL = "Exec usp_Sel_tbl_Whizible2_Filter_Query_GetDefaultFilter 0,"
            + Parameter.TagID + ",'"
            + HttpUtility.UrlDecode(Parameter.LoginType) + "' ,"
            + HttpUtility.UrlDecode(Convert.ToString(Parameter.UserID));

            DefaultQueryFilter = CommonFunctions.Data.GetDataReader(strSQL, true, CommonController.connectionString);
            if (DefaultQueryFilter.Read())
            {
                DefaultQuery.FilterID = Convert.ToInt32(DefaultQueryFilter["FilterID"]);
                DefaultQuery.FilterName = Convert.ToString(DefaultQueryFilter["FilterName"]);
                DefaultQuery.QueryText = Convert.ToString(DefaultQueryFilter["QueryText"]);
                DefaultQuery.Error = Convert.ToString("ok");
            }
            return DefaultQuery;
        }

    }
}
