using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;

namespace WhizibleAPI.Models
{

    /// <summary>
    /// Data transfer object for Support Engineer Dashboard API operations
    /// </summary>
    public class SupportEngineerDashModel
    {
        /// <summary>
        /// Name of the customer
        /// </summary>
        public string CustomerName { get; set; }

        /// <summary>
        /// Name of the assignee
        /// </summary>
        public string AssignToName { get; set; }

        /// <summary>
        /// Identifier for STR query result
        /// </summary>
        public string STRResultQueryId { get; set; }

        /// <summary>
        /// Department name
        /// </summary>
        public string Department { get; set; }

        /// <summary>
        /// Customer identifier
        /// </summary>
        public string CustomerID { get; set; }

        /// <summary>
        /// Employee identifier
        /// </summary>
        public string EmployeeID { get; set; }

        /// <summary>
        /// Page number for pagination
        /// </summary>
        public string PageNo { get; set; }
        //Added by Riddhesh Patil on 24 Apr 2025 to control query performance optimization

        /// <summary>
        /// Flag to control query performance optimization
        /// </summary>
        public int Flag { get; set; }
        //End of Added by Riddhesh Patil on 24 Apr 2025 to control query performance optimization


    }
}