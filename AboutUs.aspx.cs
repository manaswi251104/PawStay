using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class AboutUs : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadHomeReviews();
        }
    }

    private void LoadHomeReviews()
    {
        string query = @"
    SELECT TOP 6 
        u.FullName,
        c.Name AS CaretakerName,
        cr.Rating,
        cr.Review
    FROM CaretakerRatings cr
    INNER JOIN Users u ON cr.UserId = u.UserId
    INNER JOIN HireCaretaker h ON cr.HireId = h.HireId
    INNER JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
    WHERE h.HireStatus='Approved'
    AND h.PaymentStatus='Done'
    ORDER BY cr.RatedOn DESC";

        SqlCommand cmd = new SqlCommand(query, con);

        con.Open();
        rptHomeReviews.DataSource = cmd.ExecuteReader();
        rptHomeReviews.DataBind();
        con.Close();
    }
    protected string GetStars(int rating)
    {
        string stars = "";
        for (int i = 0; i < rating; i++)
            stars += "⭐";

        return stars;
    }
}