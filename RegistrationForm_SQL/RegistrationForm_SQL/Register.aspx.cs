using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;

namespace RegistrationForm_SQL
{
    public partial class Register : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["dbcs2"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void SignupButton_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(cs);
            string query = "insert into signup Values(@fname,@lname,@gender,@email,@address,@username,@password)";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@fname", FirstnameTextBox.Text);
            cmd.Parameters.AddWithValue("@lname", LastnameTextBox.Text);
            cmd.Parameters.AddWithValue("@gender", DropDownList1.SelectedItem.Value);
            cmd.Parameters.AddWithValue("@email", EmailTextBox.Text);
            cmd.Parameters.AddWithValue("@address", AddTextBox.Text);
            cmd.Parameters.AddWithValue("@username", UserTextBox.Text);
            cmd.Parameters.AddWithValue("@password", PasswordTextBox.Text);
            con.Open();

            int a = cmd.ExecuteNonQuery();

            if (a > 0)
            {
                ClientScript.RegisterStartupScript(typeof(Page), "script", "alert('Signup Successfull...Username is:" + UserTextBox.Text + " and Password is:" + PasswordTextBox.Text + "');", true);
                ClearControls();
            }
            else
            {
                Page.ClientScript.RegisterStartupScript(this.GetType(), "scripts", "<script>alert('Signup Failed !!')</script>");
            }
            con.Close();
        }
        void ClearControls()
            {
            FirstnameTextBox.Text = LastnameTextBox.Text = EmailTextBox.Text = AddTextBox.Text = UserTextBox.Text = PasswordTextBox.Text = ConPassTextBox.Text = "";
            DropDownList1.ClearSelection();
            }

    }
}