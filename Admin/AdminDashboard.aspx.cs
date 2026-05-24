using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Admin_Dashboard : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadDashboardStats();
        }
    }

    private void LoadDashboardStats()
    {
        try
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // Total Users
                lblTotalUsers.Text = GetCount(con, "SELECT COUNT(*) FROM Users");

                // Total Caretakers
                lblTotalCaretakers.Text = GetCount(con, "SELECT COUNT(*) FROM Caretakers");

                // Total Bookings
                lblTotalBookings.Text = GetCount(con, "SELECT COUNT(*) FROM HireCaretaker");

                // Total Pets
                lblTotalPets.Text = GetCount(con, "SELECT COUNT(*) FROM Pets");

                // Total Reviews
                lblTotalReviews.Text = GetCount(con, "SELECT COUNT(*) FROM Reviews");

                // Pending Caretakers (awaiting approval)
                lblPendingCaretakers.Text = GetCount(con,
                    "SELECT COUNT(*) FROM Caretakers WHERE IsApproved = '0' OR IsApproved IS NULL");

                // Approved Caretakers
                lblApprovedCaretakers.Text = GetCount(con,
                    "SELECT COUNT(*) FROM Caretakers WHERE IsApproved = '1'");

                // Total Services
                lblTotalServices.Text = GetCount(con, "SELECT COUNT(*) FROM CaretakerServices");

                // Total Revenue (sum of all payments)
                string revenueQuery = "SELECT ISNULL(SUM(TotalPayment), 0) FROM HireCaretaker WHERE PaymentStatus = 'Paid'";
                using (SqlCommand cmd = new SqlCommand(revenueQuery, con))
                {
                    object result = cmd.ExecuteScalar();
                    lblTotalRevenue.Text = Convert.ToInt32(result).ToString("N0");
                    lblTotalPayments.Text = Convert.ToInt32(result).ToString("N0");
                }

                // Today's Bookings
                string todayQuery = "SELECT COUNT(*) FROM HireCaretaker WHERE CAST(DateCreated AS DATE) = CAST(GETDATE() AS DATE)";
                lblTodayBookings.Text = GetCount(con, todayQuery);
            }
        }
        catch (Exception ex)
        {
            // Log error or display message
            System.Diagnostics.Debug.WriteLine("Error loading dashboard: " + ex.Message);
        }
    }

    private string GetCount(SqlConnection con, string query)
    {
        try
        {
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                object result = cmd.ExecuteScalar();
                return result != null ? result.ToString() : "0";
            }
        }
        catch
        {
            return "0";
        }
    }
}