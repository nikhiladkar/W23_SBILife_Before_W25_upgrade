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

namespace WhizibleMSPAddinsServer
{
    public partial class ProjectName : System.Web.UI.Page
    {
        String SQLConnectionString = General.BuildConnectionString(System.Configuration.ConfigurationManager.AppSettings.Get("ConnectionString"));

        protected void Page_Load(object sender, EventArgs e)
        {
            String ProjectID = (new StreamReader(HttpContext.Current.Request.InputStream)).ReadToEnd();
            SqlConnection Connection = new SqlConnection(SQLConnectionString);

            Connection.Open();

            SqlCommand Command = new SqlCommand("usp_Sel_ProjectName_Addins_NextGen '" + ProjectID + "'", Connection);
            string strProjectName = Convert.ToString(Command.ExecuteScalar());

            //respond back to client
            StreamWriter Response = new StreamWriter(Context.Response.OutputStream);
            Response.Write(strProjectName);
            Response.Close();
            Context.Response.OutputStream.Close();
        }
    }
}
