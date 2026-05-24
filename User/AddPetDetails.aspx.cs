using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class User_AddPetDetails : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            BindPetsGrid();
    }

    private string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    private void BindPetsGrid()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        DataTable dt = new DataTable();

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT PetId, Name, Breed, Age, MedicalHistory, Diet,Photo FROM Pets WHERE UserId=@UserId";
            using (SqlCommand cmd = new SqlCommand(query, conn))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }
        }
        gvPets.DataSource = dt;
        gvPets.DataBind();
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        int age = 0;
        int.TryParse(txtAge.Text.Trim(), out age);

        int newPetId = 0;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string insertQuery = @"INSERT INTO Pets (UserId, Name, Breed, Age, MedicalHistory, Diet, CreatedAt)
                               VALUES (@UserId, @Name, @Breed, @Age, @MedicalHistory, @Diet, GETDATE());
                               SELECT CAST(scope_identity() AS int)";

            using (SqlCommand cmd = new SqlCommand(insertQuery, conn))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);
                cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@Breed", txtBreed.Text.Trim());
                cmd.Parameters.AddWithValue("@Age", age);
                cmd.Parameters.AddWithValue("@MedicalHistory", txtMedicalHistory.Text.Trim());
                cmd.Parameters.AddWithValue("@Diet", txtDiet.Text.Trim());

                conn.Open();
                newPetId = (int)cmd.ExecuteScalar();
                conn.Close();
            }
        }

        // Save photo if uploaded
        if (fuPhoto.HasFile)
        {
            string photoPath = SavePhoto(fuPhoto, newPetId);
            if (!string.IsNullOrEmpty(photoPath))
            {
                using (SqlConnection conn = new SqlConnection(connStr))
                {
                    string updatePhotoQuery = "UPDATE Pets SET Photo = @Photo WHERE PetId = @PetId";
                    using (SqlCommand cmd = new SqlCommand(updatePhotoQuery, conn))
                    {
                        cmd.Parameters.AddWithValue("@Photo", photoPath);
                        cmd.Parameters.AddWithValue("@PetId", newPetId);
                        conn.Open();
                        cmd.ExecuteNonQuery();
                        conn.Close();
                    }
                }
            }
        }

        lblMessage.Text = "Pet added successfully!";
        ClearForm();
        BindPetsGrid();
    }

    private void ClearForm()
    {
        txtName.Text = "";
        txtBreed.Text = "";
        txtAge.Text = "";
        txtMedicalHistory.Text = "";
        txtDiet.Text = "";
    }

    // GridView Edit mode
    protected void gvPets_RowEditing(object sender, GridViewEditEventArgs e)
    {
        gvPets.EditIndex = e.NewEditIndex;
        BindPetsGrid();
    }

    protected void gvPets_RowCancelingEdit(object sender, GridViewCancelEditEventArgs e)
    {
        gvPets.EditIndex = -1;
        BindPetsGrid();
    }

    protected void gvPets_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        int petId = Convert.ToInt32(gvPets.DataKeys[e.RowIndex].Value);
        GridViewRow row = gvPets.Rows[e.RowIndex];

        string name = ((TextBox)row.Cells[1].Controls[0]).Text.Trim();
        string breed = ((TextBox)row.Cells[2].Controls[0]).Text.Trim();
        int age = 0;
        int.TryParse(((TextBox)row.Cells[3].Controls[0]).Text.Trim(), out age);
        string medicalHistory = ((TextBox)row.Cells[4].Controls[0]).Text.Trim();
        string diet = ((TextBox)row.Cells[5].Controls[0]).Text.Trim();

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string updateQuery = @"UPDATE Pets SET 
                                Name=@Name, 
                                Breed=@Breed, 
                                Age=@Age, 
                                MedicalHistory=@MedicalHistory, 
                                Diet=@Diet 
                              WHERE PetId=@PetId";

            using (SqlCommand cmd = new SqlCommand(updateQuery, conn))
            {
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Breed", breed);
                cmd.Parameters.AddWithValue("@Age", age);
                cmd.Parameters.AddWithValue("@MedicalHistory", medicalHistory);
                cmd.Parameters.AddWithValue("@Diet", diet);
                cmd.Parameters.AddWithValue("@PetId", petId);

                conn.Open();
                cmd.ExecuteNonQuery();
            }
        }

        gvPets.EditIndex = -1;
        lblMessage.Text = "Pet updated successfully!";
        BindPetsGrid();
    }
    private string SavePhoto(FileUpload fu, int petId)
    {
        if (fu.HasFile)
        {
            string ext = System.IO.Path.GetExtension(fu.FileName);
            string filename = "pet_" + petId.ToString() + ext;   // Only filename
            string folderPath = Server.MapPath("~/Uploads/Petimg/");

            if (!System.IO.Directory.Exists(folderPath))
                System.IO.Directory.CreateDirectory(folderPath);

            string fullPath = System.IO.Path.Combine(folderPath, filename);
            fu.SaveAs(fullPath);

            return filename;   // ✔ Only filename stored in DB
        }
        return null;
    }

    protected void gvPets_RowDeleting(object sender, GridViewDeleteEventArgs e)
    {
        int petId = Convert.ToInt32(gvPets.DataKeys[e.RowIndex].Value);

        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string deleteQuery = "DELETE FROM Pets WHERE PetId=@PetId";

            using (SqlCommand cmd = new SqlCommand(deleteQuery, conn))
            {
                cmd.Parameters.AddWithValue("@PetId", petId);

                conn.Open();
                cmd.ExecuteNonQuery();
                conn.Close();
            }
        }

        lblMessage.Text = "Pet deleted successfully!";
        BindPetsGrid();
    }
}
