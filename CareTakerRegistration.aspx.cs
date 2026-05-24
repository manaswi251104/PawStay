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

public partial class CareTakerRegistration : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    protected void btnVerifyOTP_Click(object sender, EventArgs e)
    {
        if (Session["UserOTP"] == null)
        {
            lblMsg.Text = "Please request OTP first.";
            return;
        }

        if (txtOTP.Text.Trim() == Session["UserOTP"].ToString())
        {
            lblMsg.ForeColor = System.Drawing.Color.Green;
            lblMsg.Text = "OTP Verified Successfully!";
            Session["OTPVerified"] = true;
        }
        else
        {
            lblMsg.ForeColor = System.Drawing.Color.Red;
            lblMsg.Text = "Invalid OTP!";
        }
    }
    protected void btnSendOTP_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrEmpty(txtEmail.Text))
        {
            lblMsg.Text = "Please enter email first.";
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

            lblMsg.ForeColor = System.Drawing.Color.Green;
            lblMsg.Text = "OTP sent to your email successfully.";
        }
        catch (Exception ex)
        {
            lblMsg.Text = "Error sending OTP: " + ex.Message;
        }
    }
    // Generate Random 6 Digit OTP
    private string GenerateOTP()
    {
        Random rnd = new Random();
        return rnd.Next(100000, 999999).ToString();
    }

    private bool IsAnyFieldEmpty()
    {
        return string.IsNullOrWhiteSpace(txtName.Text)
            || string.IsNullOrWhiteSpace(txtEmail.Text)
            || string.IsNullOrWhiteSpace(txtMobile.Text)
            || string.IsNullOrWhiteSpace(txtAddress.Text)
            || string.IsNullOrWhiteSpace(txtexp.Text)
            || string.IsNullOrWhiteSpace(txtpassword.Text)
            || !fuPhoto.HasFile
            || !fuId.HasFile
            || !fuCertificate.HasFile;
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (IsAnyFieldEmpty())
        {
            ClientScript.RegisterStartupScript(
                this.GetType(),
                "required",
                "alert('All fields are required!');",
                true
            );
            return;
        }
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string passwordhash = txtpassword.Text;
            conn.Open();

            // Duplicate check
            string checkQuery = @"SELECT COUNT(*) FROM Caretakers 
                              WHERE Email = @Email OR Mobile = @Mobile";

            SqlCommand checkCmd = new SqlCommand(checkQuery, conn);
            checkCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
            checkCmd.Parameters.AddWithValue("@Mobile", txtMobile.Text.Trim());

            int exists = (int)checkCmd.ExecuteScalar();

            if (exists > 0)
            {
                ClientScript.RegisterStartupScript(this.GetType(), "popup",
                "alert('Email or Mobile already exists!');", true);
                return;
            }
            string passwordHash = ComputeSha256Hash(passwordhash);

            // 1️⃣ Insert caretaker FIRST (without files)
            string insert = @"INSERT INTO Caretakers
                         (Name, Email, Mobile, Address,Experience, Rating,Password,Role, IsApproved)
                         VALUES (@Name, @Email, @Mobile, @Address,@exp, 0,@password,@Role, 0);
                         SELECT SCOPE_IDENTITY();";

            SqlCommand cmd = new SqlCommand(insert, conn);
            cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
            cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
            cmd.Parameters.AddWithValue("@Mobile", txtMobile.Text.Trim());
            cmd.Parameters.AddWithValue("@Address", txtAddress.Text.Trim());
            cmd.Parameters.AddWithValue("@exp", txtexp.Text.Trim());
            //cmd.Parameters.AddWithValue("@Lng", txtLng.Text.Trim());
            cmd.Parameters.AddWithValue("@Role", "Caretaker");
            cmd.Parameters.AddWithValue("@password", passwordhash);

            // 2️⃣ Get new CaretakerId
            int caretakerId = Convert.ToInt32(cmd.ExecuteScalar());

            // 3️⃣ Save files using caretakerId
            string photoName = SaveFile(fuPhoto, "photo_", caretakerId);
            string idName = SaveFile(fuId, "idproof_", caretakerId);
            string certName = SaveFile(fuCertificate, "certificate_", caretakerId);

            // 4️⃣ Update DB with real file names
            string update = @"UPDATE Caretakers 
                          SET Photo=@Photo, Idproof=@Id, Certificate=@Cert
                          WHERE CaretakerId=@Cid";

            SqlCommand upd = new SqlCommand(update, conn);
            upd.Parameters.AddWithValue("@Cid", caretakerId);
            upd.Parameters.AddWithValue("@Photo", (object)photoName ?? DBNull.Value);
            upd.Parameters.AddWithValue("@Id", (object)idName ?? DBNull.Value);
            upd.Parameters.AddWithValue("@Cert", (object)certName ?? DBNull.Value);

            upd.ExecuteNonQuery();

            ClientScript.RegisterStartupScript(this.GetType(), "pop",
            "alert('Caretaker Registered Successfully!');", true);

            clear();
        }
    }
    private static string ComputeSha256Hash(string rawData)
    {
        using (SHA256 sha256Hash = SHA256.Create())
        {
            byte[] bytes = sha256Hash.ComputeHash(Encoding.UTF8.GetBytes(rawData));
            StringBuilder builder = new StringBuilder();
            foreach (byte b in bytes)
                builder.Append(b.ToString("x2"));
            return builder.ToString();
        }
    }

    private string SaveFile(FileUpload fu, string prefix, int id)
    {
        if (!fu.HasFile) return null;

        string ext = Path.GetExtension(fu.FileName);
        string fileName = prefix + id + ext;

        string folder = Server.MapPath("~/Uploads/Caretakers/");
        if (!Directory.Exists(folder)) Directory.CreateDirectory(folder);

        fu.SaveAs(Path.Combine(folder, fileName));

        return fileName;
    }

    private void clear()
    {
        txtMobile.Text = "";
        txtName.Text = "";
        txtAddress.Text = "";
        txtEmail.Text = "";
        txtexp.Text="";
    }
}
    
       

