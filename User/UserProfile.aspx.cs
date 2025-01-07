using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace WebApplication1.User
{
    public partial class UserProfile : System.Web.UI.Page
    {
        string CS = ConfigurationManager.ConnectionStrings["ABC"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Name"] == null || Session["UserType"]?.ToString() != "User")
            {
                //Response.Redirect("~/Login1.aspx");
            }
            if (!IsPostBack)
            {
                UserDetails();
            }
            
        }
        private void UserDetails()
        {
            SqlConnection con = new SqlConnection(CS);
            string query = "SELECT Name, Email, Password, Mobile, Gender, UserType FROM Registration where Name=@Name";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Name", Session["Name"].ToString());
            con.Open();
            SqlDataReader reader1 = cmd.ExecuteReader();
            if (reader1.Read())
            {
                Label1.Text = reader1["Name"].ToString();
                Label2.Text = reader1["Email"].ToString();
                Label3.Text = reader1["Password"].ToString();
                Label4.Text = reader1["Mobile"].ToString();
                Label5.Text = reader1["Gender"].ToString();
                Label6.Text = reader1["UserType"].ToString();
            }
            else
            {
                Label1.Text = "No user found with the provided ID.";
            }
        }

        protected void LogOut_Click(object sender, EventArgs e)
        {
            
            Response.Redirect("DashboardUser.aspx");
        }

        protected void ViewUser_Click(object sender, EventArgs e)
        {
            Response.Redirect("DashboardUser.aspx");
        }

        protected void ProfileUpdate_Click(object sender, EventArgs e)
        {
            Response.Redirect("UpdateUserProfile.aspx");
        }

        protected void ChangePassword_Click(object sender, EventArgs e)
        {
            Response.Redirect("ChangeUserPass.aspx?name=" + Server.UrlEncode(Session["Name"].ToString()));
        }
    }

}