using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace WebApplication1.User
{
    public partial class UpdateUserProfile : System.Web.UI.Page
    {
        string CS = ConfigurationManager.ConnectionStrings["ABC"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Name"] == null || Session["UserType"]?.ToString() != "User")
            {
                Response.Cache.SetCacheability(HttpCacheability.NoCache);
                Response.Cache.SetNoStore();
            }
            if (!IsPostBack)
            {
                LoadUserDetails();
            }
            
        }
        void LoadUserDetails()
        {
            SqlConnection con = new SqlConnection(CS);
            string query = "SELECT * FROM Registration WHERE Name=@Name";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Name", Session["Name"].ToString());
            con.Open();
            SqlDataReader reader1 = cmd.ExecuteReader();
            if (reader1.Read())
            {
                Name.Text = reader1["Name"].ToString();
                Email.Text = reader1["Email"].ToString();
                Mobile.Text = reader1["Mobile"].ToString();
                DropDownList1.Text = reader1["Gender"].ToString();
                //RadioButtonList1.Text = reader1["UserType"].ToString();
            }
            else
            {
                Response.Write("<script>alert('No user found with the provided Name.')</script>");
            }
        }

        protected void Update_Click(object sender, EventArgs e)
        {
            SqlConnection con = new SqlConnection(CS);
            string query = "update Registration set Email=@Email, Mobile=@Mobile, Gender=@Gender where Name=@Name";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@Name", Name.Text);
            cmd.Parameters.AddWithValue("@Email", Email.Text);
            cmd.Parameters.AddWithValue("@Mobile", Mobile.Text);
            cmd.Parameters.AddWithValue("@Gender", DropDownList1.SelectedItem.Value);
            //cmd.Parameters.AddWithValue("UserType", RadioButtonList1.Text);
            con.Open();
            int rowsAffected = cmd.ExecuteNonQuery();
            if (rowsAffected > 0)
            {
                Response.Write("<script>alert('Data Updated')</script>");

            }
            else
            {
                Response.Write("<script>alert('Failed to Updated')</script>");
            }
            con.Close();
            //Session.Abandon();
        }
    }
}