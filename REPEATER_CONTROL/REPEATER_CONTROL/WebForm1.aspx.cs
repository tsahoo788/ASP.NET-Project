using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;

namespace REPEATER_CONTROL
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            DataTable dt = GetData();

            GridView1.DataSource = dt;
            GridView1.DataBind();

            Repeater1.DataSource = dt;
            Repeater1.DataBind();
        }
            DataTable GetData()
        {
            SqlConnection con = new SqlConnection(cs);
            string query = "Select * from EMP"; 
            SqlDataAdapter sda = new SqlDataAdapter(query, con);
            DataTable data = new DataTable();
            sda.Fill(data);
            return data;
        }
    }
}