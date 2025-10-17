using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Footwear.user
{
    public partial class Product : System.Web.UI.Page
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
            filllist();
        }
        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        protected void lbnxt_Click(object sender, EventArgs e)
        {
            int currentPage = Convert.ToInt32(ViewState["Id"]);
            currentPage++;
            ViewState["Id"] = currentPage;
            filllist();
        }

        protected void lbpev_Click(object sender, EventArgs e)
        {
            int currentPage = Convert.ToInt32(ViewState["Id"]);
            currentPage--;
            ViewState["Id"] = currentPage;
            filllist();
        }

        protected void DataList1_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "cmd_view")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                Response.Redirect("ViewDetail.aspx?id=" + id);
            }
            else if (e.CommandName == "cmd_cart")
            {
                getcon();
                da = new SqlDataAdapter("Select * from register where Email='" + Session["user"] + "'", con);
                ds = new DataSet();
                da.Fill(ds);
                int uid = Convert.ToInt16(ds.Tables[0].Rows[0][0]);

                int prodid = Convert.ToInt32(e.CommandArgument.ToString());
                da = new SqlDataAdapter("Select * from Products where Id = '" + prodid + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                string prod_name = ds.Tables[0].Rows[0][1].ToString();
                string prod_price = ds.Tables[0].Rows[0][3].ToString();
                string img = ds.Tables[0].Rows[0][6].ToString();

                int quantity = 1;

                cmd = new SqlCommand("Insert into cart_tbl(User_Cart_Id, Prod_Cart_Id,Prod_Image, Prod_Name, Prod_price, Prod_Quantity) values ('" + uid + "','" + prodid + "', '" + img + "','" + prod_name + "','" + prod_price + "','" + quantity + "')", con);
                cmd.ExecuteNonQuery();
            }
        }

        void filllist()
        {
            getcon();
            da = new SqlDataAdapter("select * from Products", con);
            ds = new DataSet();
            da.Fill(ds);

            row = ds.Tables[0].Rows.Count;
            pg = new PagedDataSource();

            pg.AllowPaging = true;
            pg.PageSize = 2;
            pg.CurrentPageIndex = Convert.ToInt32(ViewState["Id"]);

            pg.DataSource = ds.Tables[0].DefaultView;

            lbnxt.Enabled = !pg.IsLastPage;
            lbpev.Enabled = !pg.IsFirstPage;
            DataList1.DataSource = pg;
            DataList1.DataBind();
        }
    }
}