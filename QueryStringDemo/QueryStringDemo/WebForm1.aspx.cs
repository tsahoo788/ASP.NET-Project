using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace QueryStringDemo
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void SENDButton_Click(object sender, EventArgs e)
        {
            //Response.Redirect("WebForm2.aspx?id=" + IDTextBox.Text + "&Name=" + NAMETextBox.Text + "&Age=" +AGETextBox.Text);
                                                    //OR
            Response.Redirect("WebForm2.aspx?id=" + Server.UrlEncode(IDTextBox.Text) + "&Name=" + Server.UrlEncode(NAMETextBox.Text) + "&Age=" + (AGETextBox.Text));
                                                       //OR
            //Response.Redirect("WebForm2.aspx?id=" + IDTextBox.Text.Replace("&","%26") + "&Name=" + NAMETextBox.Text.Replace("&","%26") + "&Age=" + AGETextBox.Text.Replace("&","%26"));
        }

    }
}