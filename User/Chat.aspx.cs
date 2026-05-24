using System;
using System.Configuration;
using System.Data.SqlClient;

public partial class User_Chat : System.Web.UI.Page
{
    string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    int bookingId;
    int caretakerId;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!int.TryParse(Request.QueryString["BookingId"], out bookingId) ||
            !int.TryParse(Request.QueryString["CaretakerId"], out caretakerId))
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

        int userId = Convert.ToInt32(Session["UserId"]);

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"INSERT INTO ChatMessages
                        (BookingId, SenderId, SenderRole, ReceiverId, Message)
                        VALUES (@b, @sid, 'User', @rid, @m)";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@b", bookingId);
            cmd.Parameters.AddWithValue("@sid", userId);
            cmd.Parameters.AddWithValue("@rid", caretakerId);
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
ORDER BY SentOn
";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@b", bookingId);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            rptChat.DataSource = dr;
            rptChat.DataBind();
        }
    }
}