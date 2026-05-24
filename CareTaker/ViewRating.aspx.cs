using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class CareTaker_ViewRating : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadRatings();
            LoadSummary();
        }
    }

    private void LoadRatings()
    {
        int caretakerId = Convert.ToInt32(Session["CaretakerId"]);

        string query = @"
    SELECT u.FullName AS UserName,
           cr.Rating,
           cr.Review,
           cr.RatedOn AS DateCreated
    FROM CaretakerRatings cr
    INNER JOIN HireCaretaker h ON cr.HireId = h.HireId
    INNER JOIN Users u ON cr.UserId = u.UserId
    WHERE h.CaretakerId = @CaretakerId
    ORDER BY cr.RatedOn DESC";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@CaretakerId", caretakerId);

        con.Open();
        rptReviews.DataSource = cmd.ExecuteReader();
        rptReviews.DataBind();
        con.Close();
    }
    private void LoadSummary()
    {
        int caretakerId = Convert.ToInt32(Session["CaretakerId"]);

        string query = @"
    SELECT 
        COUNT(cr.Rating) AS TotalReviews,
        ISNULL(AVG(CAST(cr.Rating AS DECIMAL(3,2))),0) AS AvgRating
    FROM CaretakerRatings cr
    INNER JOIN HireCaretaker h ON cr.HireId = h.HireId
    WHERE h.CaretakerId = @CaretakerId";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@CaretakerId", caretakerId);

        con.Open();
        SqlDataReader dr = cmd.ExecuteReader();

        if (dr.Read())
        {
            decimal avg = Convert.ToDecimal(dr["AvgRating"]);
            int total = Convert.ToInt32(dr["TotalReviews"]);

            lblAverage.Text = avg.ToString("0.0");
            lblTotal.Text = total + " Reviews";
            litStars.Text = GenerateStarDisplay(avg);
        }

        con.Close();
    }
    protected string GetStars(int rating)
    {
        string stars = "";
        for (int i = 0; i < rating; i++)
            stars += "★";

        for (int i = rating; i < 5; i++)
            stars += "☆";

        return stars;
    }

    private string GenerateStarDisplay(decimal rating)
    {
        int fullStars = (int)Math.Floor(rating);
        string stars = "";

        for (int i = 0; i < fullStars; i++)
            stars += "★";

        for (int i = fullStars; i < 5; i++)
            stars += "☆";

        return stars;
    }
}