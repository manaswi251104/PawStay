using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class CareTaker_Caretakerdashboard : System.Web.UI.Page
{
    string conStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["CaretakerId"] != null)
            {
                int caretakerId = Convert.ToInt32(Session["CaretakerId"]);
                LoadDashboardCounts(caretakerId);
            }
        }
    }

    private void LoadDashboardCounts(int caretakerId)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            con.Open();

            // ----------- HireCaretaker Counts ---------------
            string query1 = @"
            SELECT 
                (SELECT COUNT(*) FROM HireCaretaker WHERE CaretakerId = @Cid) AS TotalHires,
                (SELECT COUNT(*) FROM HireCaretaker WHERE CaretakerId = @Cid AND HireStatus = 'Pending') AS PendingHires,
                (SELECT COUNT(*) FROM HireCaretaker WHERE CaretakerId = @Cid AND HireStatus = 'Approved') AS AcceptedHires,
                (SELECT COUNT(*) FROM HireCaretaker WHERE CaretakerId = @Cid AND HireStatus = 'Cancelled') AS CancelledHires,
                (SELECT COUNT(*) FROM HireCaretaker WHERE CaretakerId = @Cid AND HireStatus = 'Completed') AS CompletedHires";

            SqlCommand cmd1 = new SqlCommand(query1, con);
            cmd1.Parameters.AddWithValue("@Cid", caretakerId);

            SqlDataReader dr1 = cmd1.ExecuteReader();
            if (dr1.Read())
            {
                lblTotalHires.Text = dr1["TotalHires"].ToString();
                lblPending.Text = dr1["PendingHires"].ToString();
                lblAccepted.Text = dr1["AcceptedHires"].ToString();
                lblCancelled.Text = dr1["CancelledHires"].ToString();
                lblCompleted.Text = dr1["CompletedHires"].ToString();
            }
            dr1.Close();

            // ----------- HireCaretakerDates Counts ---------------
            string query2 = @"
            SELECT
                (SELECT COUNT(*) 
                    FROM HireCaretakerDates d
                    INNER JOIN HireCaretaker h ON d.HireId = h.HireId
                    WHERE h.CaretakerId = @Cid AND d.Status = 'Pending') AS PendingDates,
                (SELECT COUNT(*) 
                    FROM HireCaretakerDates d
                    INNER JOIN HireCaretaker h ON d.HireId = h.HireId
                    WHERE h.CaretakerId = @Cid AND d.Status = 'Completed') AS CompletedDates";

            SqlCommand cmd2 = new SqlCommand(query2, con);
            cmd2.Parameters.AddWithValue("@Cid", caretakerId);

            SqlDataReader dr2 = cmd2.ExecuteReader();
            if (dr2.Read())
            {
                lblPendingDates.Text = dr2["PendingDates"].ToString();
                lblCompletedDates.Text = dr2["CompletedDates"].ToString();
            }
            dr2.Close();

            // ----------- Total Earnings ---------------
            string query3 = @"
          SELECT ISNULL(SUM(TotalPayment), 0) AS TotalEarnings
FROM HireCaretaker
WHERE CaretakerId = @Cid 
  AND PaymentStatus = 'Done'";

            SqlCommand cmd3 = new SqlCommand(query3, con);
            cmd3.Parameters.AddWithValue("@Cid", caretakerId);

            object result = cmd3.ExecuteScalar();
            lblTotalEarnings.Text = Convert.ToDecimal(result).ToString("0.00");
        }
    }
}
