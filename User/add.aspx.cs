using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class User_add : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            lblMessage.Text = "";
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        string photoFileName = "";
        if (fuPhoto.HasFile)
        {
            photoFileName = DateTime.Now.Ticks + "_" + fuPhoto.FileName;
            fuPhoto.SaveAs(Server.MapPath("~/Uploads/Petimg/" + photoFileName));
        }

        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand("INSERT INTO Pets (UserId, Name, Breed, Age, Diet, MedicalHistory, Photo) VALUES (@UserId, @Name, @Breed, @Age, @Diet, @MedicalHistory, @Photo)", con);

            cmd.Parameters.AddWithValue("@UserId", Session["UserId"]); // Make sure session UserId is set!
            cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@Breed", txtBreed.Text.Trim());
            cmd.Parameters.AddWithValue("@Age", txtAge.Text.Trim());
            cmd.Parameters.AddWithValue("@Diet", txtDiet.Text.Trim());
            cmd.Parameters.AddWithValue("@MedicalHistory", txtMedicalHistory.Text.Trim());
            cmd.Parameters.AddWithValue("@Photo", photoFileName);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        lblMessage.Text = "Pet added successfully!";

        // Clear form
        txtName.Text = "";
        txtBreed.Text = "";
        txtAge.Text = "";
        txtDiet.Text = "";
        txtMedicalHistory.Text = "";
    }
}
