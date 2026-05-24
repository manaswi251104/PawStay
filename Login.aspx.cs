using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web.UI;

public partial class Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnLogin_Click(object sender, EventArgs e)
    {
        lblMessage.Text = "";

        string email = txtEmail.Text.Trim();
        string password = txtPassword.Text.Trim();
        string role = ddlRole.SelectedValue;

        if (email == "" || password == "")
        {
            ShowPopup("Please enter email and password.");
            return;
        }

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            con.Open();

            /* ==========================================================
               LOGIN FOR ADMIN
            ========================================================== */
            if (role == "Admin")
            {
                string query = "SELECT Admin_id, Username FROM Admin_Login WHERE Username=@u AND Password=@p";
                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@u", email);
                    cmd.Parameters.AddWithValue("@p", password);

                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        Session["Admin_id"] = dr["Admin_id"].ToString();
                        Session["Username"] = dr["Username"].ToString();
                        Session["Role"] = "Admin";

                        Response.Redirect("~/Admin/AdminDashboard.aspx");
                        return;
                    }
                    else
                    {
                        ShowPopup("Invalid Admin credentials.");
                        return;
                    }
                }
            }

            /* ==========================================================
               LOGIN FOR USER
            ========================================================== */
            else if (role == "User")
            {
                string query = @"SELECT UserId, FullName,IsVerified FROM Users 
                                 WHERE Email=@e AND Password=@p ";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@e", email);
                    // HASH THE ENTERED PASSWORD
                    //string hash = ComputeSha256Hash(password);
                    cmd.Parameters.AddWithValue("@p", txtPassword.Text);

                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        // Block unapproved caretakers
                        if (dr["IsVerified"].ToString() == "No")
                        {
                            ShowPopup("Your caretaker account is not yet approved.");
                            return;
                        }

                        Session["UserId"] = dr["UserId"].ToString();
                        Session["FullName"] = dr["FullName"].ToString();
                        Session["Role"] = "User";

                        Response.Redirect("~/User/UserDashboard.aspx");
                        return;
                    }
                    else
                    {
                        ShowPopup("Invalid User credentials.");
                        return;
                    }
                }
            }

            /* ==========================================================
               LOGIN FOR CARETAKER
            ========================================================== */
            else if (role == "Caretaker")
            {
                string query = @"SELECT CaretakerId, Name, IsApproved 
                                 FROM Caretakers 
                                 WHERE Email=@e AND Password=@p";

                using (SqlCommand cmd = new SqlCommand(query, con))
                {
                    cmd.Parameters.AddWithValue("@e", email);
                    cmd.Parameters.AddWithValue("@p", password);

                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        // Block unapproved caretakers
                        if (dr["IsApproved"].ToString() != "1")
                        {
                            ShowPopup("Your caretaker account is not yet approved.");
                            return;
                        }

                        Session["CaretakerId"] = dr["CaretakerId"].ToString();
                        Session["FullName"] = dr["Name"].ToString();
                        Session["Role"] = "Caretaker";

                        Response.Redirect("~/CareTaker/CareTakerDashboard.aspx");
                        return;
                    }
                    else
                    {
                        ShowPopup("Invalid Caretaker credentials.");
                        return;
                    }
                }
            }
            else
            {
                ShowPopup("Invalid role selected.");
            }
        }
    }

    /* ==========================================================
       SIMPLE JAVASCRIPT POPUP FUNCTION
    ========================================================== */
    private void ShowPopup(string message)
    {
        string script = $"alert('{message.Replace("'", "\\'")}');";
        ScriptManager.RegisterStartupScript(this, GetType(), "Popup", script, true);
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
}
