using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class CareTaker_BookingDetails : System.Web.UI.Page
{
    string conStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["hireId"] == null)
            {
                Response.Write("<h3>Error: hireId missing.</h3>");
                return;
            }

            int hireId = Convert.ToInt32(Request.QueryString["hireId"]);
            ViewState["BookingId"] = hireId;
            LoadMainBooking(hireId);
            LoadBookedDates(hireId);
            LoadDailyUpdates(hireId);
            LoadUserPets();
        }
    }
    protected void btnReject_Click(object sender, EventArgs e)
    {
        int hireId;

        if (!int.TryParse(lblHireId.Text, out hireId))
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alertInvalid",
                "alert('Invalid Hire ID.');", true);
            return;
        }

        try
        {
            using (SqlConnection con = new SqlConnection(conStr))
            {
                con.Open();

                // 🔹 Check current status first
                string checkQuery = "SELECT HireStatus FROM HireCaretaker WHERE HireId=@HireId";
                SqlCommand checkCmd = new SqlCommand(checkQuery, con);
                checkCmd.Parameters.AddWithValue("@HireId", hireId);

                string status = checkCmd.ExecuteScalar()?.ToString();

                // 🚫 If already approved
                if (status == "Approved")
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertApproved",
                        "alert('Booking already approved. You cannot reject it.');", true);
                    return;
                }

                // 🔹 Reject booking
                string query = "UPDATE HireCaretaker SET HireStatus='Rejected' WHERE HireId=@HireId";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@HireId", hireId);

                int rowsAffected = cmd.ExecuteNonQuery();

                if (rowsAffected > 0)
                {
                    lblStatus.Text = "Rejected";
                    lblStatus.CssClass = "status Cancelled";

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "alertSuccess",
                        "alert('Booking rejected successfully.');", true);
                }
            }
        }
        catch (Exception ex)
        {
            ScriptManager.RegisterStartupScript(this, this.GetType(), "alertError",
                "alert('Error: " + ex.Message.Replace("'", "\\'") + "');", true);
        }
    }
    // ===============================
    // 1. Load main booking details
    // ===============================
    private void LoadMainBooking(int hireId)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = @"
                SELECT 
                    h.HireId, h.UserId, h.ServiceName, h.HireStatus, h.TotalPayment, h.DateCreated,
                    u.FullName AS UserName, u.Phone AS UserMobile,
                    c.Name AS CaretakerName, c.Mobile AS CaretakerMobile
                FROM HireCaretaker h
                INNER JOIN Users u ON h.UserId = u.UserId
                INNER JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
                WHERE h.HireId = @HireId";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@HireId", hireId);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                Session["Booking_UserId"] = dr["UserId"];

                lblHireId.Text = dr["HireId"]?.ToString() ?? "";
                lblUserName.Text = dr["UserName"]?.ToString() ?? "";
                lblUserMobile.Text = dr["UserMobile"]?.ToString() ?? "";
                lblCaretakerName.Text = dr["CaretakerName"]?.ToString() ?? "";
                lblCaretakerMobile.Text = dr["CaretakerMobile"]?.ToString() ?? "";
                lblServiceName.Text = dr["ServiceName"]?.ToString() ?? "";
                lblStatus.Text = dr["HireStatus"]?.ToString() ?? "";

                // ✅ SAFE TotalPayment
                lblTotalPayment.Text = dr["TotalPayment"] != DBNull.Value
                    ? "₹" + Convert.ToDecimal(dr["TotalPayment"]).ToString("0.00")
                    : "₹0.00";

                // ✅ SAFE DateCreated
                lblDateCreated.Text = dr["DateCreated"] != DBNull.Value
                    ? Convert.ToDateTime(dr["DateCreated"]).ToString("dd MMM yyyy")
                    : "Not Available";

                ApplyStatusColor(lblStatus.Text);
            }
            else
            {
                Response.Write("<h3>No booking found.</h3>");
            }
        }
    }

    private void ApplyStatusColor(string status)
    {
        if (status == "Pending")
            lblStatus.CssClass = "status Pending";
        else if (status == "Approved")
            lblStatus.CssClass = "status Accepted";
        else if (status == "Completed")
            lblStatus.CssClass = "status Completed";
        else if (status == "Cancelled")
            lblStatus.CssClass = "status Cancelled";
    }

    // ===============================
    // 2. Load booking dates + time
    // ===============================
    private void LoadBookedDates(int hireId)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = @"
                SELECT HireDate, HireTime
                FROM HireCaretakerDates
                WHERE HireId = @HireId
                ORDER BY HireDate";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@HireId", hireId);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            rptDates.DataSource = dr;
            rptDates.DataBind();
        }
    }

    // ===============================
    // 3. Load caretaker updates
    // ===============================
    private void LoadDailyUpdates(int hireId)
    {
        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = @"
                SELECT HireDate, HireTime, Status, Notes
                FROM HireCaretakerDates
                WHERE HireId = @HireId
                ORDER BY HireDate DESC";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@HireId", hireId);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            rptUpdates.DataSource = dr;
            rptUpdates.DataBind();
        }
    }

    // ===============================
    // 4. Load all pets of user
    // ===============================
    private void LoadUserPets()
    {
        if (Session["Booking_UserId"] == null)
            return;

        int userId = Convert.ToInt32(Session["Booking_UserId"]);

        using (SqlConnection con = new SqlConnection(conStr))
        {
            string query = @"SELECT Name, Breed, Age FROM Pets WHERE UserId = @UserId";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@UserId", userId);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            rptPets.DataSource = dr;
            rptPets.DataBind();
        }
    }

    // ===============================
    // 5. Approve Booking
    // ===============================
    protected void btnApprove_Click(object sender, EventArgs e)
    {
        int hireId = Convert.ToInt32(Request.QueryString["hireId"]);

        using (SqlConnection con = new SqlConnection(conStr))
        {
            con.Open();

            // 1) Update main HireCaretaker status
            string q1 = "UPDATE HireCaretaker SET HireStatus = 'Approved' WHERE HireId = @HireId";
            SqlCommand cmd1 = new SqlCommand(q1, con);
            cmd1.Parameters.AddWithValue("@HireId", hireId);
            cmd1.ExecuteNonQuery();

            //// 2) Update all date rows to Approved
            //string q2 = "UPDATE HireCaretakerDates SET Status = 'Approved' WHERE HireId = @HireId";
            //SqlCommand cmd2 = new SqlCommand(q2, con);
            //cmd2.Parameters.AddWithValue("@HireId", hireId);
            //cmd2.ExecuteNonQuery();
        }

        lblStatus.Text = "Approved";
        ApplyStatusColor("Approved");
        ClientScript.RegisterStartupScript(this.GetType(), "msg", "alert('Booking Approved Successfully');", true);

    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/CareTaker/BookingUpdates.aspx?hireId=" + Request.QueryString["hireId"].ToString());
    }

    protected void btnChat_Click(object sender, EventArgs e)
    {
        int bookingId = 0;
        int userId = 0;

        // SAFELY parse BookingId
        if (!int.TryParse(lblHireId.Text, out bookingId))
        {
            lblStatus.Text = "Booking ID not found.";
            return;
        }

        // ✅ GET UserId from SESSION (CORRECT SOURCE)
        if (Session["Booking_UserId"] == null ||
            !int.TryParse(Session["Booking_UserId"].ToString(), out userId))
        {
            lblStatus.Text = "User ID not found.";
            return;
        }

        Response.Redirect(
            "~/CareTaker/Chat.aspx?BookingId=" + bookingId + "&UserId=" + userId,
            true
        );
    }


}
