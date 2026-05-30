using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace DROP_DOWN_LIST
{
    public partial class WebForm1 : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ListItem L1 = new ListItem("Mumbai", "1");
                ListItem L2 = new ListItem("Delhi", "2");
                ListItem L3 = new ListItem("Hyderbad", "3");
                ListItem L4 = new ListItem("pune", "4");

                DropDownList1.Items.Add(L1);
                DropDownList1.Items.Add(L2);
                DropDownList1.Items.Add(L3);
                DropDownList1.Items.Add(L4);
                DropDownList1.Items[2].Selected = true;
            }
        }
    }
}