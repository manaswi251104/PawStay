using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.IO;
using System.Linq;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


public partial class UserRegistration : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnRegister_Click(object sender, EventArgs e)
    {
        lblMessage.ForeColor = System.Drawing.Color.Red;

        try
        {
            string fullName = txtFullName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string password = txtPassword.Text;
            string location = txtLocation.Text.Trim();

            string isVerified = "No"; // default
            DateTime createdAt = DateTime.Now;
            string photoFileName = "";

            if (string.IsNullOrEmpty(fullName) ||
                string.IsNullOrEmpty(email) ||
                string.IsNullOrEmpty(phone) ||
                string.IsNullOrEmpty(password) ||
                string.IsNullOrEmpty(location))
            {
                lblMessage.Text = "Please fill in all required fields.";
                return;
            }

            // Hash the password
          //  string passwordHash = ComputeSha256Hash(password);

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
            {
                con.Open();

                // Step 0: Check if email already exists
                using (SqlCommand checkCmd = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Email = @Email", con))
                {
                    checkCmd.Parameters.AddWithValue("@Email", email);

                    int count = Convert.ToInt32(checkCmd.ExecuteScalar());
                    if (count > 0)
                    {
                        lblMessage.Text = "Email already registered. Please use another email.";
                        return;
                    }
                }

                // Step 1: Insert user WITHOUT photo and get inserted UserID
                using (SqlCommand cmd = new SqlCommand(@"
                INSERT INTO Users (FullName, Email, Password, Phone, Location, Role, CreatedAt, IsVerified, Photo)
                VALUES (@FullName, @Email, @Password, @Phone, @Location, @Role, @CreatedAt, @IsVerified, NULL);
                SELECT SCOPE_IDENTITY();", con))
                {
                    cmd.Parameters.AddWithValue("@FullName", fullName);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Password", txtPassword.Text);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    cmd.Parameters.AddWithValue("@Location", location);
                    cmd.Parameters.AddWithValue("@Role", "User");
                    cmd.Parameters.AddWithValue("@CreatedAt", createdAt);
                    cmd.Parameters.AddWithValue("@IsVerified", isVerified);

                    object result = cmd.ExecuteScalar();
                    int newUserId = Convert.ToInt32(result);

                    // Step 2: Save photo with USER_UserId.ext if file uploaded
                    if (fuPhoto.HasFile)
                    {
                        string ext = Path.GetExtension(fuPhoto.PostedFile.FileName).ToLower();

                        // Optional: Validate extension here if needed
                        if (ext != ".jpg" && ext != ".jpeg" && ext != ".png")
                        {
                            lblMessage.Text = "Only JPG, JPEG, PNG images allowed.";
                            return;
                        }

                        photoFileName = "USER_" + newUserId + ext;

                        string savePath = Server.MapPath("~/Uploads/Users/" + photoFileName);
                        fuPhoto.SaveAs(savePath);

                        // Step 3: Update user record with photo filename only
                        using (SqlCommand updateCmd = new SqlCommand("UPDATE Users SET Photo = @Photo WHERE UserId = @UserId", con))
                        {
                            updateCmd.Parameters.AddWithValue("@Photo", photoFileName);
                            updateCmd.Parameters.AddWithValue("@UserId", newUserId);
                            updateCmd.ExecuteNonQuery();
                        }
                    }
                }
            }

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Registration successful! Your account is pending after approval you can login .";
            ClearForm();
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error: " + ex.Message;
        }
    }
    protected void btnVerifyOTP_Click(object sender, EventArgs e)
    {
        if (Session["UserOTP"] == null)
        {
            lblMessage.Text = "Please request OTP first.";
            return;
        }

        if (txtOTP.Text.Trim() == Session["UserOTP"].ToString())
        {
            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "OTP Verified Successfully!";
            Session["OTPVerified"] = true;
        }
        else
        {
            lblMessage.ForeColor = System.Drawing.Color.Red;
            lblMessage.Text = "Invalid OTP!";
        }
    }
    protected void btnSendOTP_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(txtEmail.Text))
        {
            lblMessage.Text = "Please enter email first.";
            return;
        }

        string otp = GenerateOTP();
        Session["UserOTP"] = otp;   // Store OTP in session

        try
        {
            MailMessage mail = new MailMessage();
            mail.To.Add(txtEmail.Text.Trim());
            mail.Subject = "Your Registration OTP";
            mail.Body = "Your OTP is: " + otp;
            mail.IsBodyHtml = false;

            SmtpClient smtp = new SmtpClient();
            smtp.Send(mail);

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "OTP sent to your email successfully.";
        }
        catch (Exception ex)
        {
            lblMessage.Text = "Error sending OTP: " + ex.Message;
        }
    }
    // Generate Random 6 Digit OTP
    private string GenerateOTP()
    {
        Random rnd = new Random();
        return rnd.Next(100000, 999999).ToString();
    }
    private void ClearForm()
    {
        txtFullName.Text = "";
        txtEmail.Text = "";
        txtPhone.Text = "";
        txtPassword.Text = "";
        txtLocation.Text = "";
        // No ddlRole now, so no reset needed
        // FileUpload clears automatically on page reload or can be reset via JavaScript if needed
    }

    //private static string ComputeSha256Hash(string rawData)
    //{
    //    using (SHA256 sha256Hash = SHA256.Create())
    //    {
    //        byte[] bytes = sha256Hash.ComputeHash(Encoding.UTF8.GetBytes(rawData));
    //        StringBuilder builder = new StringBuilder();
    //        foreach (byte b in bytes)
    //            builder.Append(b.ToString("x2"));
    //        return builder.ToString();
    //    }
    //}

}