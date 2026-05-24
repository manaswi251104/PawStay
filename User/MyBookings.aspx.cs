using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

public partial class User_MyBookings : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }
            LoadBookings();
        }
    }

    protected void rptUserBookings_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            string hireStatus = DataBinder.Eval(e.Item.DataItem, "HireStatus").ToString();

            // Delete button
            LinkButton btnDelete = (LinkButton)e.Item.FindControl("btnDeleteBooking");
            if (btnDelete != null)
                btnDelete.Visible = hireStatus.Equals("Rejected", StringComparison.OrdinalIgnoreCase);

            // Pay Now button
            LinkButton btnPayNow = (LinkButton)e.Item.FindControl("btnPayNow");
            if (btnPayNow != null)
            {
                if (hireStatus.Equals("Rejected", StringComparison.OrdinalIgnoreCase))
                {
                    btnPayNow.OnClientClick = "alert('❌ You cannot pay because this request is already rejected.'); return false;";
                }
                else
                {
                    // Remove the JS confirmation for now so postback works
                    btnPayNow.OnClientClick = "";
                }
            }

            // View Details link
            HtmlAnchor viewDetails = (HtmlAnchor)e.Item.FindControl("hlViewDetails");
            if (viewDetails != null)
            {
                bool isRejected = hireStatus.Equals("Rejected", StringComparison.OrdinalIgnoreCase);
                viewDetails.HRef = isRejected ? "#" : "BookingDetails.aspx?hid=" + DataBinder.Eval(e.Item.DataItem, "HireId");
                viewDetails.Attributes["class"] = isRejected ? viewDetails.Attributes["class"] + " disabled" : viewDetails.Attributes["class"].ToString().Replace(" disabled", "");
            }
        }
    }

    protected void rptUserBookings_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "UpdateStatus")
        {
            int hireId = Convert.ToInt32(e.CommandArgument);
            string newStatus = "Accepted"; // or "Rejected", depending on your logic
            string serviceName = "";

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
            {
                con.Open();

                // Update HireStatus and get UserId + ServiceName
                SqlCommand cmd = new SqlCommand(
                    "UPDATE HireCaretaker SET HireStatus=@status WHERE HireId=@hid; " +
                    "SELECT UserId, ServiceName FROM HireCaretaker WHERE HireId=@hid", con);
                cmd.Parameters.AddWithValue("@status", newStatus);
                cmd.Parameters.AddWithValue("@hid", hireId);

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    int userId = Convert.ToInt32(dr["UserId"]);
                    serviceName = dr["ServiceName"].ToString();
                    dr.Close();

                    // Get user email & name
                    SqlCommand cmdUser = new SqlCommand("SELECT UserEmail, UserName FROM Users WHERE UserId=@uid", con);
                    cmdUser.Parameters.AddWithValue("@uid", userId);

                    SqlDataReader drUser = cmdUser.ExecuteReader();
                    if (drUser.Read())
                    {
                        string userEmail = drUser["UserEmail"].ToString();
                        string userName = drUser["UserName"].ToString();

                        // Send email notification
                        SendBookingStatusEmail(userEmail, userName, hireId, serviceName, newStatus);
                    }
                    drUser.Close();
                }
                else
                {
                    dr.Close();
                }
            }

            // Reload bookings to reflect new status
            LoadBookings();
        }

        if (e.CommandName == "PayNow")
        {
            int hireId = Convert.ToInt32(e.CommandArgument);

            //Response.Write("PayNow Clicked<br>");
            //Response.Write("HireId: " + hireId + "<br>");
            //Response.Write("UserId: " + Session["UserId"]);
            //Response.End();
            //int hireId = Convert.ToInt32(e.CommandArgument);
            decimal totalAmount = 0;

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand("SELECT TotalPayment FROM HireCaretaker WHERE HireId=@id AND UserId=@uid", con);
                cmd.Parameters.AddWithValue("@id", hireId);
                cmd.Parameters.AddWithValue("@uid", Convert.ToInt32(Session["UserId"]));

                con.Open();
                object result = cmd.ExecuteScalar();

                if (result != null && decimal.TryParse(result.ToString(), out totalAmount))
                {
                    Response.Redirect("~/User/Pay.aspx?hid=" + hireId + "&amt=" + totalAmount.ToString("0.00"), false);
                    Context.ApplicationInstance.CompleteRequest();
                }
               else
                {
                    Response.Redirect("MyBookings.aspx");
                }
            }
        }
        if (e.CommandName == "DeleteBooking")

        {
            int hireId = Convert.ToInt32(e.CommandArgument);
            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
            {
                con.Open();
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = con;

                // Delete child table first
                cmd.CommandText = "DELETE FROM HireCaretakerDates WHERE HireId=@HireId";
                cmd.Parameters.AddWithValue("@HireId", hireId);
                cmd.ExecuteNonQuery();

                // Delete parent table
                cmd.CommandText = "DELETE FROM HireCaretaker WHERE HireId=@HireId AND HireStatus='Rejected'";
                int rows = cmd.ExecuteNonQuery();

                if (rows > 0)
                    ScriptManager.RegisterStartupScript(this, GetType(), "deleteAlert", "alert('Booking deleted successfully!');", true);
                else
                    ScriptManager.RegisterStartupScript(this, GetType(), "deleteAlert", "alert('Failed to delete booking.');", true);
            }
            LoadBookings();
        }
    }

    private void LoadBookings()
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        List<UserBooking> list = new List<UserBooking>();

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            con.Open();
            SqlCommand cmd = new SqlCommand(@"SELECT HireId, ServiceName, HireStatus, DateCreated, TotalPayment, PaymentStatus
                                              FROM HireCaretaker WHERE UserId=@uid ORDER BY DateCreated DESC", con);
            cmd.Parameters.AddWithValue("@uid", userId);

            using (SqlDataReader dr = cmd.ExecuteReader())
            {
                while (dr.Read())
                {
                    list.Add(new UserBooking
                    {
                        HireId = dr["HireId"] != DBNull.Value ? Convert.ToInt32(dr["HireId"]) : 0,

                        ServiceName = dr["ServiceName"] != DBNull.Value
                                        ? dr["ServiceName"].ToString()
                                        : "",

                        HireStatus = dr["HireStatus"] != DBNull.Value
                                        ? dr["HireStatus"].ToString()
                                        : "Pending",

                        DateCreated = dr["DateCreated"] != DBNull.Value
                                        ? Convert.ToDateTime(dr["DateCreated"])
                                        : DateTime.Now,   // default value

                        TotalPayment = dr["TotalPayment"] != DBNull.Value
                                        ? Convert.ToDecimal(dr["TotalPayment"])
                                        : 0,

                        PaymentStatus = dr["PaymentStatus"] != DBNull.Value
                                        ? dr["PaymentStatus"].ToString()
                                        : "Pending"
                    });
                }
            }
        }

        lblEmpty.Visible = list.Count == 0;
        rptUserBookings.DataSource = list;
        rptUserBookings.DataBind();
    }

    protected string GetStatusClass(string status)
    {
        switch (status.ToLower())
        {
            case "accepted": return "status-accepted";
            case "rejected": return "status-rejected";
            default: return "status-pending";
        }
    }

    protected string GetPaymentStatusClass(string paymentStatus)
    {
        switch (paymentStatus.ToLower())
        {
            case "completed":
            case "paid":
            case "done": return "payment-completed";
            default: return "payment-pending";
        }
    }
   
private void SendBookingStatusEmail(string userEmail, string userName, int hireId, string serviceName, string status)
{
    try
    {
        string subject = $"Your Booking #{hireId} is {status}";
            string body =
          "<h3>Hello " + userName + ",</h3>" +
          "<p>Your booking for <strong>" + serviceName + "</strong> has been <strong>" + status + "</strong>.</p>" +
          "<p>Booking ID: " + hireId + "</p>" +
          "<p>If you have any questions, please contact support.</p>" +
          "<br/>" +
          "<p>Thanks,<br/>PetCare Team</p>";
            MailMessage mail = new MailMessage();
        mail.From = new MailAddress("noreply@petcare.com", "PetCare");
        mail.To.Add(userEmail);
        mail.Subject = subject;
        mail.Body = body;
        mail.IsBodyHtml = true;

        SmtpClient smtp = new SmtpClient
        {
            Host = ConfigurationManager.AppSettings["SMTPHost"], // e.g. smtp.gmail.com
            Port = Convert.ToInt32(ConfigurationManager.AppSettings["SMTPPort"]), // e.g. 587
            EnableSsl = true,
            Credentials = new NetworkCredential(
                ConfigurationManager.AppSettings["SMTPUser"],
                ConfigurationManager.AppSettings["SMTPPass"])
        };

        smtp.Send(mail);
    }
    catch (Exception ex)
    {
        // Log exception (optional)
        System.Diagnostics.Debug.WriteLine("Email error: " + ex.Message);
    }
}
private class UserBooking
    {
        public int HireId { get; set; }
        public string ServiceName { get; set; }
        public string HireStatus { get; set; }
        public DateTime DateCreated { get; set; }
        public decimal TotalPayment { get; set; }
        public string PaymentStatus { get; set; }
    }
}