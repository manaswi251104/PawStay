using System;
using System.Data.SqlClient;
using System.Configuration;

public partial class User_ViewRating : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadRatings();
        }
    }

    void LoadRatings()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            string query = @"SELECT 
                        r.HireId,
                        c.Name AS CaretakerName,
                        r.Rating,
                        r.Review,
                        r.RatedOn
                        FROM CaretakerRatings r
                        INNER JOIN HireCaretaker h ON r.HireId = h.HireId
                        INNER JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
                        WHERE r.UserId = @UserId
                        ORDER BY r.RatedOn DESC";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@UserId", Session["UserId"]);

            con.Open();
            rptRatings.DataSource = cmd.ExecuteReader();
            rptRatings.DataBind();
        }
    }
}