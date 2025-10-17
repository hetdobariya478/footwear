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

namespace Footwear.user
{
    public partial class userdaseboard : System.Web.UI.Page
    {
        string s = ConfigurationManager.ConnectionStrings["constr"].ConnectionString;
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        String fnm;

        PagedDataSource pg;
        int p, row;
        protected void Page_Load(object sender, EventArgs e)
        {

            getcon();
            if (Session["user"].ToString() != " ")
            {
                getcon();
                da = new SqlDataAdapter("Select * from register where Email='" + Session["user"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                int uid = Convert.ToInt16(ds.Tables[0].Rows[0][0]);
                string s = ds.Tables[0].Rows[0][1].ToString();
            }
            else
            {
                Response.Redirect("../login.aspx");
            }
        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
    }
}