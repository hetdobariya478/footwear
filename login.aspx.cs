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

namespace Footwear
{
    public partial class login : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;
        int i;
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        void getcon()
        {
            if (con != null)
            {
                con.Close();
                con.Dispose();
            }
            con = new SqlConnection(s);
            con.Open();
        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            if (txteml.Text != null && txtpw != null)
            {


                getcon();
                cmd = new SqlCommand("select count(*) from register where Email = '" + txteml.Text + "' and Password='" + txtpw.Text + "'", con);
                i = Convert.ToInt32(cmd.ExecuteScalar());


                if (i > 0)
                {
                    Session["user"] = txteml.Text;
                    Response.Redirect("user/userdaseboard.aspx");
                }
                else
                {
                    Response.Write("<script> alrt('Invalid User')</script>");
                }
            }
        }
    }
}