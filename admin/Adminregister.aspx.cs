using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Footwear.admin
{
    
    public partial class Adminregister : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;
        string fnm;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        void clear()
        {
            txtunm.Text = "";
            txtpass.Text = "";
            txtemail.Text = " ";
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            if (Button1.Text == "Register")
            {
                getcon();

                cmd = new SqlCommand("insert into AdminRegister(UserName,Password,Email) values('" + txtunm.Text + "' , '" + txtpass.Text + "','"+txtemail.Text+"' )", con);
                cmd.ExecuteNonQuery();
                clear();
                Response.Redirect("Adminlogin.aspx");
            }
        }
    }
}