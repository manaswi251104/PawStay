using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;

public partial class Admin_ChangePassword : System.Web.UI.Page
{
    string conn = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    private void ShowPopup(string message, string icon)
    {
        string script = "Swal.fire('" + message + "', '', '" + icon + "');";
        ScriptManager.RegisterStartupScript(this, this.GetType(), "popup", script, true);
    }

    protected void btnChangePassword_Click(object sender, EventArgs e)
    {
        string oldpassword = txtCurrentPassword.Text.Trim();
        string newpassword = txtNewPassword.Text.Trim();
        string confirmpassword = txtConfirmPassword.Text.Trim();

        string adminId = Session["Admin_id"].ToString();

        if (adminId == null)
        {
            ShowPopup("Session expired! Please login again.", "warning");
            return;
        }

        if (newpassword != confirmpassword)
        {
            ShowPopup("New password and Confirm password does not match!", "error");
            return;
        }

        using (SqlConnection con = new SqlConnection(conn))
        {
            con.Open();

            // Check old password
            string checkQuery = "SELECT Password FROM Admin_Login WHERE Admin_id = @id";
            using (SqlCommand cmd = new SqlCommand(checkQuery, con))
            {
                cmd.Parameters.AddWithValue("@id", adminId);

                string dbPassword = Convert.ToString(cmd.ExecuteScalar());

                if (dbPassword != oldpassword)
                {
                    ShowPopup("Current password is incorrect!", "error");
                    return;
                }
            }

            // Update new password
            string updateQuery = "UPDATE Admin_Login SET Password = @newpass WHERE Admin_id = @id";

            using (SqlCommand cmd1 = new SqlCommand(updateQuery, con))
            {
                cmd1.Parameters.AddWithValue("@newpass", newpassword);
                cmd1.Parameters.AddWithValue("@id", adminId);

                int r = cmd1.ExecuteNonQuery();

                if (r > 0)
                {
                    ShowPopup("Password updated successfully!", "success");
                }
                else
                {
                    ShowPopup("Error updating password.", "error");
                }
            }
        }
    }
}