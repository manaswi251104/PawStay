using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class User_UserDashboard : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString
    );

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int userId = Convert.ToInt32(Session["UserId"]);
            LoadDashboard(userId);
        }
    }

    void LoadDashboard(int userId)
    {
        // TOTAL CARETAKERS
        lblTotalCaretakers.Text = GetCount(
            "SELECT COUNT(*) FROM Caretakers"
        );

        // TOTAL PETS (USER)
        lblTotalPets.Text = GetCount(
            "SELECT COUNT(*) FROM Pets WHERE UserId=" + userId
        );

        // TOTAL BOOKINGS (HIRES)
        lblTotalBookings.Text = GetCount(
            "SELECT COUNT(*) FROM HireCaretaker WHERE UserId=" + userId
        );

        // TOTAL HIRES
        lblTotalHires.Text = GetCount(
            "SELECT COUNT(*) FROM HireCaretaker WHERE UserId=" + userId
        );

        // HIRE STATUS
        lblHirePending.Text = GetCount(
            "SELECT COUNT(*) FROM HireCaretaker WHERE UserId=" + userId + " AND HireStatus='Pending'"
        );

        lblHireAccepted.Text = GetCount(
            "SELECT COUNT(*) FROM HireCaretaker WHERE UserId=" + userId + " AND HireStatus='Accepted'"
        );

        lblHireRejected.Text = GetCount(
            "SELECT COUNT(*) FROM HireCaretaker WHERE UserId=" + userId + " AND HireStatus='Rejected'"
        );

        // TOTAL DATES
        totaldates.Text = GetCount(@"
            SELECT COUNT(*) 
            FROM HireCaretakerDates d
            INNER JOIN HireCaretaker h ON d.HireId = h.HireId
            WHERE h.UserId=" + userId
        );

        // DATE STATUS COUNTS
        lblDatePending.Text = GetCount(@"
            SELECT COUNT(*) 
            FROM HireCaretakerDates d
            INNER JOIN HireCaretaker h ON d.HireId = h.HireId
            WHERE h.UserId=" + userId + @"
            AND (d.Status='Pending' OR d.Status='Scheduled')
        ");

        lblDateCompleted.Text = GetCount(@"
            SELECT COUNT(*) 
            FROM HireCaretakerDates d
            INNER JOIN HireCaretaker h ON d.HireId = h.HireId
            WHERE h.UserId=" + userId + @"
            AND d.Status='Completed'
        ");

        lblDateCancelled.Text = GetCount(@"
            SELECT COUNT(*) 
            FROM HireCaretakerDates d
            INNER JOIN HireCaretaker h ON d.HireId = h.HireId
            WHERE h.UserId=" + userId + @"
            AND d.Status='Cancelled'
        ");

        // TOTAL PAYMENT
        lblTotalPayment.Text = GetSum(
            "SELECT SUM(TotalPayment) FROM HireCaretaker WHERE UserId=" + userId
        );
    }

    string GetCount(string query)
    {
        SqlCommand cmd = new SqlCommand(query, con);
        con.Open();
        object result = cmd.ExecuteScalar();
        con.Close();

        return (result == null || result == DBNull.Value) ? "0" : result.ToString();
    }

    string GetSum(string query)
    {
        SqlCommand cmd = new SqlCommand(query, con);
        con.Open();
        object result = cmd.ExecuteScalar();
        con.Close();

        if (result == null || result == DBNull.Value)
            return "0.00";

        return Convert.ToDecimal(result).ToString("0.00");
    }
}
