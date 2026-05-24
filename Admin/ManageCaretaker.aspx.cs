using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Admin_ManageCaretaker : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            BindCaretakers();
        }
    }

    // Fetch all caretakers from database
    private DataTable GetData()
    {
        DataTable dt = new DataTable();

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                SELECT CaretakerId, Name, Email, Mobile, Address, 
                       LocationLat, LocationLng, Rating,Experience,
                       Photo, Idproof, Certificate, IsApproved
                FROM Caretakers";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                con.Open();
                SqlDataAdapter da = new SqlDataAdapter(cmd);
                da.Fill(dt);
            }
        }

        return dt;
    }

    // Bind data to repeater
    private void BindCaretakers()
    {
        DataTable dt = GetData();
        rptCaretakers.DataSource = dt;
        rptCaretakers.DataBind();
    }

    // Toggle approval status for caretaker
    private void ToggleApproveStatus(int caretakerId)
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                UPDATE Caretakers
                SET IsApproved = CASE WHEN IsApproved = 1 THEN 0 ELSE 1 END
                WHERE CaretakerId = @id";

            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@id", caretakerId);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
    private void ShowPopup(string message)
    {
        ScriptManager.RegisterStartupScript(this, this.GetType(), "popup",
            "alert('" + message + "');", true);
    }

    // Handle approve/reject button click inside repeater
    protected void rptCaretakers_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ToggleApprove")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            ToggleApproveStatus(id);
            BindCaretakers();
            ShowPopup("Caretaker approval status updated successfully!");
        }
    }
}
