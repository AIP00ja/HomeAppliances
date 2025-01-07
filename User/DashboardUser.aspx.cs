using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Data;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;

namespace WebApplication1.User
{
    public partial class DashboardUser : System.Web.UI.Page
    {
        string CS = ConfigurationManager.ConnectionStrings["ABC"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Name"] == null || Session["UserType"]?.ToString() != "User")
            {
                Response.Redirect("~/Login1.aspx");
            }
            if (!IsPostBack)
            {
                BindGridView();
            }
            Response.Cache.SetCacheability(HttpCacheability.NoCache);
            Response.Cache.SetNoStore();
        }
        void BindGridView()
        {
            if (Session["Name"] != null)
            {
                SqlConnection con = new SqlConnection(CS);
                
                string query = "SELECT * FROM Registration WHERE UserType != 'Admin' AND Name = @Name";

                SqlDataAdapter sda = new SqlDataAdapter(query, con);
                
                sda.SelectCommand.Parameters.AddWithValue("@Name", Session["Name"].ToString());

                DataTable data = new DataTable();
                sda.Fill(data);

         
                GridView1.DataSource = data;
                GridView1.DataBind();
            }
        }
        protected void LogOut_Click(object sender, EventArgs e)
        {
            Session.Abandon();
            Response.Redirect("~/Login1.aspx");
        }
        protected void CheckDetails_Click(object sender, EventArgs e)
        {
            Response.Redirect("UserProfile.aspx");
        }
    }
}