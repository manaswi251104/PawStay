using System;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;

public partial class User_EditProfile : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
            }

            LoadUserDetails();
        }
    }

    private void LoadUserDetails()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        string query = "SELECT FullName, Email, Phone, Location, Photo FROM Users WHERE UserId = @UserId";

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        using (SqlCommand cmd = new SqlCommand(query, con))
        {
            cmd.Parameters.AddWithValue("@UserId", userId);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                txtFullName.Text = dr["FullName"].ToString();
                txtEmail.Text = dr["Email"].ToString();
                txtPhone.Text = dr["Phone"].ToString();
                txtLocation.Text = dr["Location"].ToString();

                string photoFileName = dr["Photo"].ToString();

                if (string.IsNullOrWhiteSpace(photoFileName))
                {
                    imgPreview.ImageUrl = "~/Images/default-user.png";
                    HiddenPhoto.Value = "";  // no photo saved
                }
                else
                {
                    imgPreview.ImageUrl = "~/Uploads/Users/" + photoFileName;
                    HiddenPhoto.Value = photoFileName;
                }
            }
        }
    }

    protected void btnUpdate_Click(object sender, EventArgs e)
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        string fullName = txtFullName.Text.Trim();
        string phone = txtPhone.Text.Trim();
        string location = txtLocation.Text.Trim();

        string photoFileName;

        string folderPath = "~/Uploads/Users/";
        string physicalFolderPath = Server.MapPath(folderPath);

        // ======== IMAGE UPLOAD ========
        if (filePhoto.HasFile)
        {
            string ext = Path.GetExtension(filePhoto.FileName).ToLower();
            if (ext != ".jpg" && ext != ".jpeg" && ext != ".png")
            {
                Response.Write("<script>alert('Only JPG, JPEG, PNG images allowed');</script>");
                return;
            }

            if (!Directory.Exists(physicalFolderPath))
                Directory.CreateDirectory(physicalFolderPath);

            // Compose new filename
            photoFileName = "USER_" + userId + ext;
            string savePath = Path.Combine(physicalFolderPath, photoFileName);

            // Delete old photo file if exists and is not default
            if (!string.IsNullOrEmpty(HiddenPhoto.Value))
            {
                string oldPhotoPath = Path.Combine(physicalFolderPath, HiddenPhoto.Value);
                if (File.Exists(oldPhotoPath))
                {
                    try
                    {
                        File.Delete(oldPhotoPath);
                    }
                    catch (Exception ex)
                    {
                        // Log error or ignore
                    }
                }
            }

            // Save new photo
            filePhoto.SaveAs(savePath);
        }
        else
        {
            // No new upload, keep old photo filename
            photoFileName = HiddenPhoto.Value;
        }

        // ======== UPDATE DATABASE ========
        string updateQuery = @"
        UPDATE Users SET
            FullName = @FullName,
            Phone = @Phone,
            Location = @Location,
            Photo = @Photo
        WHERE UserId = @UserId";

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        using (SqlCommand cmd = new SqlCommand(updateQuery, con))
        {
            cmd.Parameters.AddWithValue("@FullName", fullName);
            cmd.Parameters.AddWithValue("@Phone", phone);
            cmd.Parameters.AddWithValue("@Location", location);
            cmd.Parameters.AddWithValue("@Photo", photoFileName);
            cmd.Parameters.AddWithValue("@UserId", userId);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        Response.Write("<script>alert('Profile updated successfully!'); window.location='EditProfile.aspx';</script>");
    }
}
