using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class CareTaker_Chat : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    int bookingId;
    int userId;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!int.TryParse(Request.QueryString["BookingId"], out bookingId) ||
            !int.TryParse(Request.QueryString["UserId"], out userId))
        {
            lblStatus.Text = "Invalid chat session.";
            return;
        }

        if (!IsPostBack)
        {
            LoadChat();
        }
    }

    protected void btnSend_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(txtMessage.Text))
            return;

        int caretakerId = Convert.ToInt32(Session["CaretakerId"]);

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"INSERT INTO ChatMessages
                (BookingId, SenderId, SenderRole, ReceiverId, Message, CreatedOn)
                VALUES (@b, @sid, 'Caretaker', @rid, @m, GETDATE())";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@b", bookingId);
            cmd.Parameters.AddWithValue("@sid", caretakerId);
            cmd.Parameters.AddWithValue("@rid", userId);
            cmd.Parameters.AddWithValue("@m", txtMessage.Text.Trim());

            con.Open();
            cmd.ExecuteNonQuery();
        }

        txtMessage.Text = "";
        LoadChat();
    }

    private void LoadChat()
    {
        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"SELECT 
                                SenderRole,
                                Message,
                                CONVERT(varchar, SentOn, 100) AS SentOn
                             FROM ChatMessages
                             WHERE BookingId = @b
                             ORDER BY SentOn";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@b", bookingId);

            con.Open();
            rptChat.DataSource = cmd.ExecuteReader();
            rptChat.DataBind();
        }
    }
}
