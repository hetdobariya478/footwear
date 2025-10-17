using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
namespace Footwear.admin
{
    public partial class AddProduct1 : System.Web.UI.Page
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
            FillGrid();
        }

        void getcon()
        {
            con = new SqlConnection(s);
            con.Open();
        }
        void imgupload()
        {
            if (mainImage.HasFile)
            {
                fnm = "images/" + mainImage.FileName;
                mainImage.SaveAs(Server.MapPath(fnm));
            }
        }
        void FillGrid()
        {
            getcon();
            da = new SqlDataAdapter("select * from Products", con);
            ds = new DataSet();
            da.Fill(ds);

            GridView1.DataSource = ds;
            GridView1.DataBind();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "cmd_remove")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                getcon();
                cmd = new SqlCommand("DELETE FROM Products WHERE id = '" + ViewState["id"] + "' ", con);
                cmd.ExecuteNonQuery();


            }
            else if (e.CommandName == "cmd_edit")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["id"] = id;
                btnsvprod.Text = "Update";
                select();
            }
        }
        void select()
        {
            getcon();
            da = new SqlDataAdapter("Select * from Products where Id = '" + ViewState["id"] + "'", con);
            ds = new DataSet();
            da.Fill(ds);

            productName.Text = ds.Tables[0].Rows[0][1].ToString();
            productPrice.Text = ds.Tables[0].Rows[0][3].ToString();
            productStock.Text = ds.Tables[0].Rows[0][4].ToString();
            productDescription.Text = ds.Tables[0].Rows[0][5].ToString();
            productCategory.SelectedValue = ds.Tables[0].Rows[0][2].ToString();
        }
        void clear()
        {
            productName.Text = " ";
            productPrice.Text = " ";
            productStock.Text = " ";
            productDescription.Text = " ";

        }
        protected void btnsvprod_Click(object sender, EventArgs e)
        {
            if(btnsvprod.Text == "Save Product")
            {
                getcon();
                imgupload();
                cmd = new SqlCommand("insert into Products(ProductName,Category,Price,Stock,Description,MainImage) Values ('" + productName.Text + "','" + productCategory.SelectedValue + "','" + productPrice.Text + "','" + productStock.Text + "','" + productDescription.Text + "','" + fnm + "')", con);
                cmd.ExecuteNonQuery();
                clear();
            }
            else
            {
                cmd = new SqlCommand("update Products set ProductName='" + productName.Text + "','Catagory='"+productCategory.SelectedValue+"','Price='"+productPrice.Text+"','Stock='"+productStock.Text+"','Description='"+productDescription.Text+"'", con);
                cmd.ExecuteNonQuery();
                clear();
                FillGrid();
                btnsvprod.Text = "Save Product";
            }
        }
    }
}