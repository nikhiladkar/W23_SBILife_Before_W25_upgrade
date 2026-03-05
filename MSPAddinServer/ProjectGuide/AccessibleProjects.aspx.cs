using System;
using System.Data;
using System.Configuration;
using System.Collections;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.WebControls.WebParts;
using System.Web.UI.HtmlControls;
using System.Data.SqlClient;
using System.IO;
using CommonFunctions;

namespace WhizibleMSPAddinsServer.ProjectGuide
{
    public partial class AccessibleProjects : System.Web.UI.Page
    {
        String SQLConnectionString = General.BuildConnectionString(System.Configuration.ConfigurationManager.AppSettings.Get("ConnectionString"));

        protected void Page_Load(object sender, EventArgs e)
        {
            String LoginID = (new StreamReader(HttpContext.Current.Request.InputStream)).ReadToEnd();
            SqlConnection Connection = new SqlConnection(SQLConnectionString);

            Connection.Open();

            SqlCommand Command = new SqlCommand("dbo.usp_Sel_AccessibleProjects_Addins_NextGen_ProjectGuide '" + LoginID + "'", Connection);
            SqlDataReader ProjectList = Command.ExecuteReader(CommandBehavior.CloseConnection);

            String strProjectList = "<TABLE><TR><TD>Select</TD><TD>Project Name</TD></TR>";
            while (ProjectList.Read())
            {
                strProjectList += "<TR><TD>";
                strProjectList += "<INPUT Type='Radio' Name='ProjectID' value='" + ProjectList["ProjectID"].ToString() + "'></TD><TD>";
                strProjectList += ProjectList["ProjectName"].ToString();
                strProjectList += "</TD></TR>";
            }
            strProjectList += "</TABLE>";

            //respond back to client
            StreamWriter Response = new StreamWriter(Context.Response.OutputStream);
            Response.Write(strProjectList);
            Response.Close();
            Context.Response.OutputStream.Close();
        }
    }
}
