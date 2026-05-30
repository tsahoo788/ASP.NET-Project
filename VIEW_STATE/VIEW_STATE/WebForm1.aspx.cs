using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace VIEW_STATE
{
    public partial class WebForm1 : System.Web.UI.Page
    {
       
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void TextBox1_TextChanged(object sender, EventArgs e)
        {

        }

        protected void ResButton_Click(object sender, EventArgs e)
        {
            if (ViewState["user"] != null)
            {
                UserTextBox.Text = ViewState["user"].ToString();
            }
            if (ViewState["pass"] != null)
            {
                PassTextBox.Text = ViewState["pass"].ToString();
            }
        }

        protected void SubButton_Click(object sender, EventArgs e)
        {
            ViewState["user"] = UserTextBox.Text;
            ViewState["pass"] = PassTextBox.Text;

            UserTextBox.Text=string.Empty;
            PassTextBox.Text=string.Empty;
        }
    }
}