using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class Admin_Report : System.Web.UI.Page
{
    private string con = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    void LoadReport(string query)
    {
        SqlDataAdapter da = new SqlDataAdapter(query, con);
        DataTable dt = new DataTable();
        da.Fill(dt);

        GridView1.DataSource = dt;
        GridView1.DataBind();
    }

    // ---------------- USERS REPORT ------------------
    protected void btnUsers_Click(object sender, EventArgs e)
    {
        LoadReport("SELECT UserId, FullName, Email, Phone, Location, Role, CreatedAt, IsVerified FROM Users");
    }

    // ---------------- CARETAKERS REPORT ------------------
    protected void btnCaretakers_Click(object sender, EventArgs e)
    {
        LoadReport("SELECT CaretakerId, Name, Email, Mobile, Experience, Rating, IsApproved FROM Caretakers");
    }

    // ---------------- BOOKINGS REPORT ------------------
    protected void btnBookings_Click(object sender, EventArgs e)
    {
        LoadReport(@"
            SELECT 
                h.HireId,
                u.FullName AS UserName,
                c.Name AS CaretakerName,
                h.ServiceName,
                h.HireStatus,
                h.DateCreated,
                h.TotalPayment
            FROM HireCaretaker h
            LEFT JOIN Users u ON h.UserId = u.UserId
            LEFT JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
            ORDER BY h.DateCreated DESC
        ");
    }

    // ---------------- PAYMENTS REPORT ------------------
    protected void btnPayments_Click(object sender, EventArgs e)
    {
        LoadReport(@"
            SELECT 
                h.HireId,
                u.FullName AS UserName,
                c.Name AS CaretakerName,
                h.ServiceName,
                h.HireStatus,
                h.DateCreated AS PaymentDate,
                h.TotalPayment AS PaidAmount
            FROM HireCaretaker h
            LEFT JOIN Users u ON h.UserId = u.UserId
            LEFT JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
            WHERE h.TotalPayment IS NOT NULL
            ORDER BY h.DateCreated DESC
        ");
    }

    // ---------------- PETS REPORT ------------------
    protected void btnPets_Click(object sender, EventArgs e)
    {
        LoadReport("SELECT PetId, UserId, Name, Breed, Age, CreatedAt FROM Pets");
    }
}
