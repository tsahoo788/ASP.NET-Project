using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace VALIDATIONMY
{
    public partial class RegisratrationFrom : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Page.ClientScript.RegisterStartupScript(this.GetType(),"Scripts","<script>alert('YOUR FORM HAS BEEN SUBMITTED')</script>");
        }

        protected void Gender_ServerValidate(object source, ServerValidateEventArgs args)
        {
            if (MALERadioButton.Checked || FEMALERadioButton.Checked || TRANSRadioButton.Checked) 
            {
                args.IsValid = true;
            }
            else
            {
                args.IsValid = false;
            }
        }
    }
}