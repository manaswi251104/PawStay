using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class CareTaker_ChangePassword : System.Web.UI.Page
{
    // Assuming caretaker is logged in and their CaretakerId is saved in Session["CaretakerId"]
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["CaretakerId"] == null)
        {
            // Redirect to login if not logged in
            Response.Redirect("~/CareTaker/Login.aspx");
        }
    }

    protected void btnChangePassword_Click(object sender, EventArgs e)
    {
        lblMessage.Text = "";
        lblMessage.CssClass = "";

        string currentPwd = txtCurrentPassword.Text.Trim();
        string newPwd = txtNewPassword.Text.Trim();
        string confirmPwd = txtConfirmPassword.Text.Trim();

        if (string.IsNullOrEmpty(currentPwd) || string.IsNullOrEmpty(newPwd) || string.IsNullOrEmpty(confirmPwd))
        {
            lblMessage.Text = "Please fill in all fields.";
            lblMessage.CssClass = "error";
            return;
        }

        if (newPwd != confirmPwd)
        {
            lblMessage.Text = "New password and confirm password do not match.";
            lblMessage.CssClass = "error";
            return;
        }

        int caretakerId = Convert.ToInt32(Session["CaretakerId"]);

        // Check if current password is correct
        if (!IsCurrentPasswordCorrect(caretakerId, currentPwd))
        {
            lblMessage.Text = "Current password is incorrect.";
            lblMessage.CssClass = "error";
            return;
        }

        // Update password
        if (UpdatePassword(caretakerId, newPwd))
        {
            lblMessage.Text = "Password changed successfully.";
            lblMessage.CssClass = "success";
            ClearFields();
        }
        else
        {
            lblMessage.Text = "An error occurred. Please try again later.";
            lblMessage.CssClass = "error";
        }
    }

    private bool IsCurrentPasswordCorrect(int caretakerId, string currentPwd)
    {
        bool isValid = false;
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT Password FROM Caretakers WHERE CaretakerId = @CaretakerId";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@CaretakerId", caretakerId);
            conn.Open();
            object result = cmd.ExecuteScalar();
            if (result != null)
            {
                string storedPwd = result.ToString();
                // If password is stored hashed, you need to hash currentPwd here before comparison
                isValid = (storedPwd == currentPwd);
            }
        }
        return isValid;
    }

    private bool UpdatePassword(int caretakerId, string newPwd)
    {
        bool isUpdated = false;
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "UPDATE Caretakers SET Password = @NewPassword WHERE CaretakerId = @CaretakerId";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@NewPassword", newPwd); // If hashing is needed, hash before passing here
            cmd.Parameters.AddWithValue("@CaretakerId", caretakerId);
            conn.Open();
            int rows = cmd.ExecuteNonQuery();
            isUpdated = (rows > 0);
        }
        return isUpdated;
    }

    private void ClearFields()
    {
        txtCurrentPassword.Text = "";
        txtNewPassword.Text = "";
        txtConfirmPassword.Text = "";
    }
}
