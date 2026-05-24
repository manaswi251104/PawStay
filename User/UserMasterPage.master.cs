using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class User_UserMasterPage : System.Web.UI.MasterPage
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadUserDetails();
        }
    }

    private void LoadUserDetails()
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Login.aspx");
            return;
        }

        int userId = Convert.ToInt32(Session["UserId"]);

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            con.Open();

            using (SqlCommand cmd = new SqlCommand(
                "SELECT FullName, Photo FROM Users WHERE UserId = @UserId", con))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblOwnerName.Text = dr["FullName"].ToString();

                    if (dr["Photo"] != DBNull.Value && dr["Photo"].ToString() != "")
                    {
                        imgUserPhoto.ImageUrl = "~/Uploads/Users/" + dr["Photo"].ToString();
                    }
                    else
                    {
                        imgUserPhoto.ImageUrl = "~/Assets/no-user.png"; // fallback image
                    }
                }
            }
        }
    }
}
