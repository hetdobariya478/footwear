using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Footwear
{
    public partial class Product1 : System.Web.UI.Page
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

        }

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }

        protected void lbpev_Click(object sender, EventArgs e)
        {
            int currentPage = Convert.ToInt32(ViewState["Id"]);
            currentPage--;
            ViewState["Id"] = currentPage;
            filllist();
        }

        protected void lbnxt_Click(object sender, EventArgs e)
        {
            int currentPage = Convert.ToInt32(ViewState["Id"]);
            currentPage++;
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

                int mid = Convert.ToInt32(e.CommandArgument.ToString());
                da = new SqlDataAdapter("select * from Movies where Id='" + mid + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                string title = ds.Tables[0].Rows[0][1].ToString();
                string genre = ds.Tables[0].Rows[0][2].ToString();
                string duration = ds.Tables[0].Rows[0][3].ToString();
                string synosis = ds.Tables[0].Rows[0][7].ToString();
                string poster = ds.Tables[0].Rows[0][8].ToString();
                string status = ds.Tables[0].Rows[0][10].ToString();

                cmd = new SqlCommand("inser into Watchlist (UserId,MovieId,Title,Genre,Duration,Synopsis,PosterUrl,Status) Values ('" + uid + "','" + mid + "','" + title + "','" + genre + "','" + duration + "','" + synosis + "','" + poster + "','" + status + "')", con);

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