using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;

public partial class ForgotPassword : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            pnlSuccess.Visible = false;
            pnlError.Visible = false;
        }
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        string email = txtEmail.Text.Trim();

        if (email == "")
        {
            ShowError("Email is required");
            return;
        }

        string password = "";

        // USER
        if (rbUser.Checked)
        {
            password = GetUserPassword(email);

            if (password == "")
            {
                ShowError("User email not found");
                return;
            }

            SendPasswordMail(email, password, "User");
        }
        // CARETAKER
        else if (rbCaretaker.Checked)
        {
            password = GetCaretakerPassword(email);

            if (password == "")
            {
                ShowError("Caretaker email not found");
                return;
            }

            SendPasswordMail(email, password, "Caretaker");
        }

        ShowSuccess("Password has been sent to your email");
        txtEmail.Text = "";
    }

    // GET USER PASSWORD
    private string GetUserPassword(string email)
    {
        string password = "";

        using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            using (SqlCommand cmd = new SqlCommand(
                "SELECT Password FROM Users WHERE Email = @Email", con))
            {
                cmd.Parameters.AddWithValue("@Email", email);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    password = dr["Password"].ToString();
                }

                dr.Close();
            }
        }

        return password;
    }

    // GET CARETAKER PASSWORD
    private string GetCaretakerPassword(string email)
    {
        string password = "";

        using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            using (SqlCommand cmd = new SqlCommand(
                "SELECT Password FROM Caretakers WHERE Email = @Email", con))
            {
                cmd.Parameters.AddWithValue("@Email", email);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    password = dr["Password"].ToString();
                }

                dr.Close();
            }
        }

        return password;
    }

    // SEND EMAIL
    private void SendPasswordMail(string toEmail, string password, string role)
    {
        string subject = "PetCare Account Password";

        string body =
            "Hello " + role + "\n\n" +
            "As requested, your account password is below.\n\n" +
            "Password:\n" +
            password + "\n\n" +
            "Please keep your password safe.\n\n" +
            "PetCare Support Team";

        MailMessage mail = new MailMessage();
        mail.From = new MailAddress("mycollegeproject02@gmail.com");
        mail.To.Add(toEmail);
        mail.Subject = subject;
        mail.Body = body;

        SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587);
        smtp.Credentials = new NetworkCredential(
            "mycollegeproject02@gmail.com",
            "khbn zjfy nwie aigk"
        );
        smtp.EnableSsl = true;
        smtp.Send(mail);
    }

    private void ShowSuccess(string message)
    {
        pnlSuccess.Visible = true;
        pnlError.Visible = false;
        lblSuccess.Text = message;
    }

    private void ShowError(string message)
    {
        pnlError.Visible = true;
        pnlSuccess.Visible = false;
        lblError.Text = message;
    }
}
