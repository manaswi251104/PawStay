using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class CareTakerMasterPage : System.Web.UI.MasterPage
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
        if (Session["CaretakerId"] == null)
        {
            Response.Redirect("~/Login.aspx");
            return;
        }

        int CaretakerId = Convert.ToInt32(Session["CaretakerId"]);

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            con.Open();

            using (SqlCommand cmd = new SqlCommand(
                "SELECT Name, Photo FROM Caretakers WHERE CaretakerId = @CaretakerId", con))
            {
                cmd.Parameters.AddWithValue("@CaretakerId", CaretakerId);

                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblname.Text = dr["Name"].ToString();

                    if (dr["Photo"] != DBNull.Value && dr["Photo"].ToString() != "")
                    {
                        imgCaretaker.ImageUrl = "~/Uploads/Caretakers/" + dr["Photo"].ToString();
                    }
                    else
                    {
                        imgCaretaker.ImageUrl = "~/Assets/no-user.png"; // fallback image
                    }
                }
            }
        }
    }

}
