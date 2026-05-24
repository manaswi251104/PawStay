using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

public partial class CareTaker_EditProfile : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["CaretakerId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int caretakerId = Convert.ToInt32(Session["CaretakerId"]);
            hfCaretakerId.Value = caretakerId.ToString();
            LoadProfile(caretakerId);
        }
    }

    private void LoadProfile(int caretakerId)
    {
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT Name, Email, Mobile, Address,Experience, Photo FROM Caretakers WHERE CaretakerId=@id";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@id", caretakerId);
            con.Open();

            var dr = cmd.ExecuteReader();
            if (dr.Read())
            {
                txtName.Text = dr["Name"].ToString();
                txtEmail.Text = dr["Email"].ToString();
                txtMobile.Text = dr["Mobile"].ToString();
                txtAddress.Text = dr["Address"].ToString();
                txtexp.Text = dr["Experience"].ToString();

                string photo = dr["Photo"] as string;
                imgPhoto.ImageUrl = !string.IsNullOrEmpty(photo)
                    ? ResolveUrl("~/Uploads/Caretakers/" + photo)
                    : ResolveUrl("~/Uploads/Caretakers/Photo/default.png");
            }
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        int caretakerId = Convert.ToInt32(hfCaretakerId.Value);
        string name = txtName.Text.Trim();
        string mobile = txtMobile.Text.Trim();
        string address = txtAddress.Text.Trim();
        string uploadFolder = Server.MapPath("~/Uploads/Caretakers/");

        string newPhotoFile = null;

        // ---------------------
        // 1️⃣ If new photo uploaded → delete old one → save new one
        // ---------------------
        if (fuPhoto.HasFile)
        {
            string ext = Path.GetExtension(fuPhoto.FileName).ToLower();
            if (ext != ".jpg" && ext != ".jpeg" && ext != ".png")
            {
                lblPhotoError.Text = "Only JPG/JPEG/PNG allowed";
                return;
            }

            // Get old photo name from DB
            string oldPhoto = GetOldPhoto(caretakerId);

            // Delete old file if exists and not default
            if (!string.IsNullOrEmpty(oldPhoto))
            {
                string oldPath = Path.Combine(uploadFolder, oldPhoto);
                if (File.Exists(oldPath))
                {
                    File.Delete(oldPath);
                }
            }

            // Save new photo
            newPhotoFile = "photo_" + caretakerId + ext;
            fuPhoto.SaveAs(Path.Combine(uploadFolder, newPhotoFile));
        }

        // ---------------------
        // 2️⃣ Update database
        // ---------------------
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "UPDATE Caretakers SET Name=@name, Mobile=@mobile, Address=@address";
            SqlCommand cmd = new SqlCommand();
            cmd.Connection = con;

            cmd.Parameters.AddWithValue("@name", name);
            cmd.Parameters.AddWithValue("@mobile", mobile);
            cmd.Parameters.AddWithValue("@address", address);

            if (newPhotoFile != null)
            {
                query += ", Photo=@photo";
                cmd.Parameters.AddWithValue("@photo", newPhotoFile);
            }

            query += " WHERE CaretakerId=@id";
            cmd.Parameters.AddWithValue("@id", caretakerId);

            cmd.CommandText = query;
            con.Open();

            if (cmd.ExecuteNonQuery() > 0)
            {
                lblMessage.ForeColor = System.Drawing.Color.Green;
                lblMessage.Text = "Profile updated successfully.";
                LoadProfile(caretakerId);

                Response.Redirect("~/CareTaker/EditProfile.aspx");
            }
            else
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Update failed.";
            }
        }
    }

    // -------------------------
    // Helper function to get old photo name
    // -------------------------
    private string GetOldPhoto(int caretakerId)
    {
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = "SELECT Photo FROM Caretakers WHERE CaretakerId=@id";
            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@id", caretakerId);
            con.Open();
            object result = cmd.ExecuteScalar();

            return result != DBNull.Value ? result.ToString() : null;
        }
    }
}
