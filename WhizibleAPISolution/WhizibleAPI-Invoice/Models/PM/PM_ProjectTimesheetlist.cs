using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data;

namespace WhizibleAPI.Models.PM
{
    public class ProjectTimesheet
    {
        public int ProjectID { get; set; }
        public int TimesheetNo { get; set; }
        public string UniqueIDs { get; set; }
        public string FromDate { get; set; }
        public string ToDate { get; set; }
        public string ActualWork { get; set; }
        public string TimesheetID { get; set; }
        public string Status { get; set; }
        public string FilterName { get; set; }
        public string LoginType { get; set; }
        public string QueryText { get; set; }
        public string UserName { get; set; }
        public int TagID { get; set; }
        public int UserID { get; set; }
        public int Flag { get; set; }
        public int FilterID { get; set; }
    }



    public class FilterQuery
    {
        public string FilterName { get; set; }
        public int FilterID { get; set; }
        public string QueryText { get; set; }
        public string SQL { get; set; }
        public int ControlID { get; set; }
        public string ControlValue { get; set; }
        public string Error { get; set; }
    }
}