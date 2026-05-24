using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Admin_AdminReports : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // Check if admin is logged in (adjust session name as needed)
            if (Session["Admin_id"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            lblReportDate.Text = DateTime.Now.ToString("dd-MMM-yyyy hh:mm tt");
            LoadAllReports();
        }
    }

    private void LoadAllReports()
    {
        LoadStatistics();
        LoadRecentBookings();
        LoadTopCaretakers();
        LoadMonthlyRevenue();
    }

    private void LoadStatistics()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            con.Open();

            // Total Users
            SqlCommand cmdUsers = new SqlCommand("SELECT COUNT(*) FROM Users WHERE Role = 'User' OR Role IS NULL", con);
            lblTotalUsers.Text = cmdUsers.ExecuteScalar().ToString();

            // Total Caretakers
            SqlCommand cmdCaretakers = new SqlCommand("SELECT COUNT(*) FROM Caretakers", con);
            lblTotalCaretakers.Text = cmdCaretakers.ExecuteScalar().ToString();

            // Total Pets
            SqlCommand cmdPets = new SqlCommand("SELECT COUNT(*) FROM Pets", con);
            lblTotalPets.Text = cmdPets.ExecuteScalar().ToString();

            // Total Bookings
            SqlCommand cmdBookings = new SqlCommand("SELECT COUNT(*) FROM HireCaretaker", con);
            lblTotalBookings.Text = cmdBookings.ExecuteScalar().ToString();

            // Total Revenue
            SqlCommand cmdRevenue = new SqlCommand(@"
                SELECT ISNULL(SUM(TotalPayment), 0) 
                FROM HireCaretaker 
                WHERE PaymentStatus = 'Paid' OR PaymentStatus = 'Completed'", con);
            object revenue = cmdRevenue.ExecuteScalar();
            lblTotalRevenue.Text = revenue != DBNull.Value ? Convert.ToDecimal(revenue).ToString("N0") : "0";

            // Pending Bookings
            SqlCommand cmdPending = new SqlCommand(@"
                SELECT COUNT(*) FROM HireCaretaker 
                WHERE HireStatus = 'Pending' OR HireStatus IS NULL", con);
            lblPendingBookings.Text = cmdPending.ExecuteScalar().ToString();

            // Completed Bookings
            SqlCommand cmdCompleted = new SqlCommand(@"
                SELECT COUNT(*) FROM HireCaretaker 
                WHERE HireStatus = 'Completed' OR HireStatus = 'Approved'", con);
            lblCompletedBookings.Text = cmdCompleted.ExecuteScalar().ToString();
        }
    }

    private void LoadRecentBookings()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = @"
                SELECT TOP 20
                    h.HireId,
                    u.FullName AS UserName,
                    c.Name AS CaretakerName,
                    h.ServiceName,
                    ISNULL(h.PackageType, 'Daily') AS PackageType,
                    h.TotalPayment,
                    ISNULL(h.DateCreated, GETDATE()) AS DateCreated,
                    ISNULL(h.HireStatus, 'Pending') AS HireStatus,
                    ISNULL(h.PaymentStatus, 'Pending') AS PaymentStatus
                FROM HireCaretaker h
                INNER JOIN Users u ON h.UserId = u.UserId
                INNER JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
                ORDER BY h.HireId DESC";

            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvRecentBookings.DataSource = dt;
            gvRecentBookings.DataBind();
        }
    }

    private void LoadTopCaretakers()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = @"
                SELECT 
                    c.CaretakerId,
                    c.Name,
                    c.Email,
                    c.Mobile,
                    ISNULL(c.Experience, 'N/A') AS Experience,
                    ISNULL(c.Rating, 0) AS Rating,
                    CASE WHEN c.IsApproved = '1' THEN 'Approved' ELSE 'Pending' END AS IsApproved,
                    COUNT(h.HireId) AS TotalBookings
                FROM Caretakers c
                LEFT JOIN HireCaretaker h ON c.CaretakerId = h.CaretakerId
                GROUP BY c.CaretakerId, c.Name, c.Email, c.Mobile, c.Experience, c.Rating, c.IsApproved
                ORDER BY c.Rating DESC, TotalBookings DESC";

            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvTopCaretakers.DataSource = dt;
            gvTopCaretakers.DataBind();
        }
    }

    private void LoadMonthlyRevenue()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = @"
                SELECT 
                    DATENAME(MONTH, ISNULL(DateCreated, GETDATE())) AS Month,
                    YEAR(ISNULL(DateCreated, GETDATE())) AS Year,
                    COUNT(*) AS TotalBookings,
                    SUM(TotalPayment) AS TotalRevenue,
                    SUM(CASE WHEN PaymentStatus = 'Pending' OR PaymentStatus IS NULL THEN TotalPayment ELSE 0 END) AS PendingAmount,
                    SUM(CASE WHEN PaymentStatus = 'Paid' OR PaymentStatus = 'Completed' THEN TotalPayment ELSE 0 END) AS CompletedAmount
                FROM HireCaretaker
                GROUP BY YEAR(ISNULL(DateCreated, GETDATE())), MONTH(ISNULL(DateCreated, GETDATE())), DATENAME(MONTH, ISNULL(DateCreated, GETDATE()))
                ORDER BY YEAR(ISNULL(DateCreated, GETDATE())) DESC, MONTH(ISNULL(DateCreated, GETDATE())) DESC";

            SqlDataAdapter da = new SqlDataAdapter(query, con);
            DataTable dt = new DataTable();
            da.Fill(dt);

            gvMonthlyRevenue.DataSource = dt;
            gvMonthlyRevenue.DataBind();
        }
    }

    protected void btnFilter_Click(object sender, EventArgs e)
    {
        string reportType = ddlReportType.SelectedValue;
        DateTime? fromDate = string.IsNullOrEmpty(txtFromDate.Text) ? (DateTime?)null : Convert.ToDateTime(txtFromDate.Text);
        DateTime? toDate = string.IsNullOrEmpty(txtToDate.Text) ? (DateTime?)null : Convert.ToDateTime(txtToDate.Text);

        if (reportType == "All" && fromDate == null && toDate == null)
        {
            LoadAllReports();
            return;
        }

        LoadFilteredReports(reportType, fromDate, toDate);
    }

    private void LoadFilteredReports(string reportType, DateTime? fromDate, DateTime? toDate)
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string dateFilter = "";

            if (fromDate.HasValue && toDate.HasValue)
            {
                dateFilter = string.Format(" WHERE CAST(h.DateCreated AS DATE) BETWEEN '{0}' AND '{1}'",
                    fromDate.Value.ToString("yyyy-MM-dd"),
                    toDate.Value.ToString("yyyy-MM-dd"));
            }
            else if (fromDate.HasValue)
            {
                dateFilter = string.Format(" WHERE CAST(h.DateCreated AS DATE) >= '{0}'",
                    fromDate.Value.ToString("yyyy-MM-dd"));
            }
            else if (toDate.HasValue)
            {
                dateFilter = string.Format(" WHERE CAST(h.DateCreated AS DATE) <= '{0}'",
                    toDate.Value.ToString("yyyy-MM-dd"));
            }

            if (reportType == "Bookings" || reportType == "All")
            {
                string query = @"
                    SELECT 
                        h.HireId,
                        u.FullName AS UserName,
                        c.Name AS CaretakerName,
                        h.ServiceName,
                        ISNULL(h.PackageType, 'Daily') AS PackageType,
                        h.TotalPayment,
                        ISNULL(h.DateCreated, GETDATE()) AS DateCreated,
                        ISNULL(h.HireStatus, 'Pending') AS HireStatus,
                        ISNULL(h.PaymentStatus, 'Pending') AS PaymentStatus
                    FROM HireCaretaker h
                    INNER JOIN Users u ON h.UserId = u.UserId
                    INNER JOIN Caretakers c ON h.CaretakerId = c.CaretakerId" +
                    dateFilter + " ORDER BY h.HireId DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvRecentBookings.DataSource = dt;
                gvRecentBookings.DataBind();
            }

            // Reload statistics
            LoadStatistics();

            if (reportType == "Caretakers" || reportType == "All")
            {
                LoadTopCaretakers();
            }

            LoadMonthlyRevenue();
        }
    }

    // Simple Excel Export using built-in .NET (no packages needed!)
    protected void btnExportExcel_Click(object sender, EventArgs e)
    {
        Response.Clear();
        Response.Buffer = true;
        Response.AddHeader("content-disposition", "attachment;filename=AdminReport_" + DateTime.Now.ToString("yyyyMMdd") + ".xls");
        Response.Charset = "";
        Response.ContentType = "application/vnd.ms-excel";

        System.IO.StringWriter sw = new System.IO.StringWriter();
        System.Web.UI.HtmlTextWriter hw = new System.Web.UI.HtmlTextWriter(sw);

        // Write Statistics
        hw.Write("<h2>Admin Dashboard Report</h2>");
        hw.Write("<p>Generated on: " + DateTime.Now.ToString("dd-MMM-yyyy hh:mm tt") + "</p>");
        hw.Write("<br/>");

        hw.Write("<h3>Statistics Overview</h3>");
        hw.Write("<table border='1' cellpadding='5'>");
        hw.Write("<tr><td><b>Metric</b></td><td><b>Value</b></td></tr>");
        hw.Write("<tr><td>Total Users</td><td>" + lblTotalUsers.Text + "</td></tr>");
        hw.Write("<tr><td>Total Caretakers</td><td>" + lblTotalCaretakers.Text + "</td></tr>");
        hw.Write("<tr><td>Total Pets</td><td>" + lblTotalPets.Text + "</td></tr>");
        hw.Write("<tr><td>Total Bookings</td><td>" + lblTotalBookings.Text + "</td></tr>");
        hw.Write("<tr><td>Total Revenue</td><td>₹" + lblTotalRevenue.Text + "</td></tr>");
        hw.Write("<tr><td>Pending Bookings</td><td>" + lblPendingBookings.Text + "</td></tr>");
        hw.Write("<tr><td>Completed Bookings</td><td>" + lblCompletedBookings.Text + "</td></tr>");
        hw.Write("</table><br/><br/>");

        // Recent Bookings
        hw.Write("<h3>Recent Bookings</h3>");
        gvRecentBookings.RenderControl(hw);
        hw.Write("<br/><br/>");

        // Top Caretakers
        hw.Write("<h3>Top Caretakers</h3>");
        gvTopCaretakers.RenderControl(hw);
        hw.Write("<br/><br/>");

        // Monthly Revenue
        hw.Write("<h3>Monthly Revenue</h3>");
        gvMonthlyRevenue.RenderControl(hw);

        Response.Output.Write(sw.ToString());
        Response.Flush();
        Response.End();
    }

    public override void VerifyRenderingInServerForm(Control control)
    {
        // Required for Excel export
    }
}