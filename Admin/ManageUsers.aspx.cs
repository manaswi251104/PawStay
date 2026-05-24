using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Admin_ManageUsers : System.Web.UI.Page
{
    private string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadUsers();
        }
    }

    private void LoadUsers()
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT UserId, FullName, Email, Phone, Location,Photo, Role, CreatedAt, IsVerified FROM Users ORDER BY CreatedAt DESC";
            SqlDataAdapter da = new SqlDataAdapter(query, conn);
            DataTable dt = new DataTable();
            da.Fill(dt);

            rptUsers.DataSource = dt;
            rptUsers.DataBind();
        }
    }

    protected void rptUsers_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ToggleVerify")
        {
            int userId = Convert.ToInt32(e.CommandArgument);

            bool currentStatus = GetUserVerificationStatus(userId);
            bool newStatus = !currentStatus;

            UpdateUserVerificationStatus(userId, newStatus);

            LoadUsers();
            string msg = newStatus ? "User Verified Successfully" : "User Unverified Successfully";
            ShowPopup(msg);
        }
    }
    private void ShowPopup(string message)
    {
        ScriptManager.RegisterStartupScript(this, this.GetType(), "popup",
            "alert('" + message + "');", true);
    }

    private bool GetUserVerificationStatus(int userId)
    {
        bool isVerified = false;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT IsVerified FROM Users WHERE UserId = @UserId";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@UserId", userId);
            conn.Open();
            object result = cmd.ExecuteScalar();
            if (result != null)
            {
                string val = result.ToString();
                isVerified = val.Equals("Checked", StringComparison.OrdinalIgnoreCase);
            }

        }
        return isVerified;
    }

    private bool IsUserVerified(int userId)
    {
        bool isVerified = false;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "SELECT IsVerified FROM Users WHERE UserId = @UserId";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@UserId", userId);
            conn.Open();
            object result = cmd.ExecuteScalar();
            if (result != null && result != DBNull.Value)
            {
                string val = result.ToString();
                isVerified = val.Equals("Checked", StringComparison.OrdinalIgnoreCase);
            }
        }
        return isVerified;
    }

    private void UpdateUserVerificationStatus(int userId, bool isVerified)
    {
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            string query = "UPDATE Users SET IsVerified = @IsVerified WHERE UserId = @UserId";
            SqlCommand cmd = new SqlCommand(query, conn);
            cmd.Parameters.AddWithValue("@IsVerified", isVerified ? "Checked" : "");
            cmd.Parameters.AddWithValue("@UserId", userId);
            conn.Open();
            cmd.ExecuteNonQuery();
        }
    }

}
