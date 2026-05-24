using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public partial class User_RateCaretaker : System.Web.UI.Page
{
    SqlConnection con = new SqlConnection(
        ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadCompletedBookings();
        }
    }
    //protected void btnViewHistory_Click(object sender, EventArgs e)
    //{
    //    Response.Redirect("~/User/ViewRating.aspx");
    //}
    private void LoadCompletedBookings()
    {
        int userId = Convert.ToInt32(Session["UserId"]);

        string query = @"SELECT h.HireId,
                                c.Name + ' - ' + h.ServiceName AS BookingInfo
                         FROM HireCaretaker h
                         INNER JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
                         WHERE h.UserId=@UserId
                         AND h.HireStatus='Approved'
                         AND h.PaymentStatus='Done'";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@UserId", userId);

        con.Open();
        ddlBooking.DataSource = cmd.ExecuteReader();
        ddlBooking.DataTextField = "BookingInfo";
        ddlBooking.DataValueField = "HireId";
        ddlBooking.DataBind();
        con.Close();

        ddlBooking.Items.Insert(0, "-- Select Booking --");
    }

    protected void ddlBooking_SelectedIndexChanged(object sender, EventArgs e)
    {
        if (ddlBooking.SelectedIndex > 0)
        {
            hfHireId.Value = ddlBooking.SelectedValue;
            LoadCaretakerName();
        }
    }

    private void LoadCaretakerName()
    {
        string query = @"SELECT c.Name
                         FROM HireCaretaker h
                         INNER JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
                         WHERE h.HireId=@HireId";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@HireId", hfHireId.Value);

        con.Open();
        lblCaretaker.Text = "Caretaker: " + cmd.ExecuteScalar().ToString();
        con.Close();
    }

    protected void btnSubmit_Click(object sender, EventArgs e)
    {
        if (hfHireId.Value == "" || rblRating.SelectedValue == "")
        {
            lblMessage.Text = "Please select booking and rating.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            return;
        }

        int hireId = Convert.ToInt32(hfHireId.Value);
        int userId = Convert.ToInt32(Session["UserId"]);
        int rating = Convert.ToInt32(rblRating.SelectedValue);
        string review = txtReview.Text;

        con.Open();

        // 🔹 CHECK IF ALREADY RATED
        string checkQuery = @"SELECT COUNT(*) 
                          FROM CaretakerRatings 
                          WHERE HireId=@HireId AND UserId=@UserId";

        SqlCommand checkCmd = new SqlCommand(checkQuery, con);
        checkCmd.Parameters.AddWithValue("@HireId", hireId);
        checkCmd.Parameters.AddWithValue("@UserId", userId);

        int count = Convert.ToInt32(checkCmd.ExecuteScalar());

        if (count > 0)
        {
            lblMessage.Text = "You have already rated this booking.";
            lblMessage.ForeColor = System.Drawing.Color.Red;
            con.Close();
            return;
        }

        // 🔹 INSERT RATING
        string insertQuery = @"INSERT INTO CaretakerRatings
                           (HireId, UserId, Rating, Review, RatedOn)
                           VALUES (@HireId, @UserId, @Rating, @Review, GETDATE())";

        SqlCommand cmd = new SqlCommand(insertQuery, con);
        cmd.Parameters.AddWithValue("@HireId", hireId);
        cmd.Parameters.AddWithValue("@UserId", userId);
        cmd.Parameters.AddWithValue("@Rating", rating);
        cmd.Parameters.AddWithValue("@Review", review);

        cmd.ExecuteNonQuery();
        con.Close();

        UpdateCaretakerAverageRating(hireId);

        lblMessage.Text = "Thank you! Rating submitted successfully.";
        lblMessage.ForeColor = System.Drawing.Color.Green;

        rblRating.ClearSelection();
        txtReview.Text = "";
    }
    private void UpdateCaretakerAverageRating(int hireId)
    {
        string query = @"
        UPDATE Caretakers
        SET Rating = (
            SELECT AVG(CAST(Rating AS DECIMAL(3,2)))
            FROM CaretakerRatings cr
            INNER JOIN HireCaretaker h ON cr.HireId = h.HireId
            WHERE h.CaretakerId = Caretakers.CaretakerId
        )
        WHERE CaretakerId = (
            SELECT CaretakerId FROM HireCaretaker WHERE HireId=@HireId
        )";

        SqlCommand cmd = new SqlCommand(query, con);
        cmd.Parameters.AddWithValue("@HireId", hireId);

        con.Open();
        cmd.ExecuteNonQuery();
        con.Close();
    }
}