using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QueryStringDemo
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            //IDTextBox1.Text = Request.QueryString[0];
            //NAMETextBox2.Text = Request.QueryString[1];
            //AGETextBox3.Text = Request.QueryString[2];
            //                    OR
            IDTextBox1.Text = Request.QueryString["id"];
            NAMETextBox2.Text = Request.QueryString["Name"];
            AGETextBox3.Text = Request.QueryString["Age"];
        }
    }
}