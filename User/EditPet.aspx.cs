using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.IO;

public partial class User_EditPet : System.Web.UI.Page
{
    string conStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
            BindPets();
    }

    private void BindPets()
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        DataTable dt = new DataTable();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "SELECT PetId, Name, Breed, Age,MedicalHistory, Diet, Photo  FROM Pets WHERE UserId = @UserId";
    
        using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@UserId", userId);

                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }
        }

        if (dt.Rows.Count > 0)
        {
            rptPets.DataSource = dt;
            rptPets.DataBind();
            lblNoPets.Visible = false;
        }
        else
        {
            lblNoPets.Text = "No pets found.";
            lblNoPets.Visible = true;
            rptPets.DataSource = null;
            rptPets.DataBind();
        }

        pnlEdit.Visible = false;
    }

    protected void rptPets_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "EditPet")
        {
            int petId = Convert.ToInt32(e.CommandArgument);
            LoadPetForEdit(petId);
        }
    }

    private void LoadPetForEdit(int petId)
    {
        DataTable dt = new DataTable();

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = "SELECT PetId, Name, Breed, Age,MedicalHistory, Diet, Photo FROM Pets WHERE PetId = @PetId and UserId=@Userid ";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Userid", Session["UserId"].ToString());

                cmd.Parameters.AddWithValue("@PetId", petId);
                using (SqlDataAdapter da = new SqlDataAdapter(cmd))
                {
                    da.Fill(dt);
                }
            }
        }

        if (dt.Rows.Count > 0)
        {
            DataRow pet = dt.Rows[0];
            hfPetId.Value = pet["PetId"].ToString();
            txtName.Text = pet["Name"].ToString();
            txtBreed.Text = pet["Breed"].ToString();
            txtAge.Text = pet["Age"].ToString();
            txtDiet.Text = pet["Diet"].ToString();
            txtmedihistory.Text = pet["MedicalHistory"].ToString();
            // Show current photo
            string photoFile = pet["Photo"] != DBNull.Value ? pet["Photo"].ToString() : "";
            if (!string.IsNullOrEmpty(photoFile))
            {
                imgCurrentPhoto.ImageUrl = ResolveUrl("~/Uploads/Petimg/" + photoFile);
                imgCurrentPhoto.Visible = true;
            }
            else
            {
                imgCurrentPhoto.Visible = false;
            }

            pnlEdit.Visible = true;
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        int petId = int.Parse(hfPetId.Value);
        string name = txtName.Text.Trim();
        string breed = txtBreed.Text.Trim();

        int age;
        if (!int.TryParse(txtAge.Text.Trim(), out age))
            age = 0;

        string diet = txtDiet.Text.Trim();

        string photoFileName = null;
        string previousPhotoFile = null;

        // First get the previous photo filename from DB
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string getPhotoQuery = "SELECT Photo FROM Pets WHERE PetId = @PetId and UserId=@Userid";
            using (SqlCommand cmd = new SqlCommand(getPhotoQuery, con))
            {
                cmd.Parameters.AddWithValue("@Userid", Session["UserId"].ToString());

                cmd.Parameters.AddWithValue("@PetId", petId);
                con.Open();
                object result = cmd.ExecuteScalar();
                if (result != null && result != DBNull.Value)
                    previousPhotoFile = result.ToString();
                con.Close();
            }
        }

        if (fileUploadPhoto.HasFile)
        {
            string folderPath = Server.MapPath("~/Uploads/Petimg/");

            // Delete previous photo if exists
            if (!string.IsNullOrEmpty(previousPhotoFile))
            {
                string oldFilePath = Path.Combine(folderPath, previousPhotoFile);
                if (File.Exists(oldFilePath))
                    File.Delete(oldFilePath);
            }

            // Save new photo with name pet_<PetId>.<ext>
            string ext = Path.GetExtension(fileUploadPhoto.FileName);
            photoFileName = $"pet_{petId}{ext}";

            string savePath = Path.Combine(folderPath, photoFileName);
            fileUploadPhoto.SaveAs(savePath);
        }
        else
        {
            photoFileName = previousPhotoFile; // keep old photo if no new upload
        }

        // Update pet details including photo filename
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = @"UPDATE Pets 
                             SET Name=@Name, Breed=@Breed, Age=@Age, Diet=@Diet, Photo=@Photo 
                             WHERE PetId=@PetId and UserId=@userid";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@userid", Session["UserId"].ToString());
                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Breed", breed);
                cmd.Parameters.AddWithValue("@Age", age);
                cmd.Parameters.AddWithValue("@Diet", diet);
                cmd.Parameters.AddWithValue("@Photo", photoFileName ?? (object)DBNull.Value);
                cmd.Parameters.AddWithValue("@PetId", petId);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        pnlEdit.Visible = false;
        BindPets();
    }

    protected void btnCancel_Click(object sender, EventArgs e)
    {
        pnlEdit.Visible = false;
    }

    private int GetCurrentUserId()
    {
        // Replace with your actual logged-in user id retrieval logic
        return 6;
    }
}
