using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class User_Pay : System.Web.UI.Page
{
    protected int hireId;
    protected decimal totalAmount;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            if (Request.QueryString["hid"] != null)
            {
                hireId = Convert.ToInt32(Request.QueryString["hid"]);
                LoadBookingDetails(hireId);
            }
            else
            {
                Response.Redirect("~/User/MyBookings.aspx");
            }
        }
    }

    private void LoadBookingDetails(int hireId)
    {
        int userId = Convert.ToInt32(Session["UserId"]);
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT HireId, ServiceName, HireStatus, TotalPayment, PackageType, PaymentStatus
                FROM HireCaretaker 
                WHERE HireId=@hid AND UserId=@uid", con);
            cmd.Parameters.AddWithValue("@hid", hireId);
            cmd.Parameters.AddWithValue("@uid", userId);

            con.Open();
            using (SqlDataReader dr = cmd.ExecuteReader())
            {
                if (dr.Read())
                {
                    lblHireId.Text = dr["HireId"].ToString();
                    lblServiceName.Text = dr["ServiceName"].ToString();
                    string hireStatus = dr["HireStatus"].ToString();
                    lblHireStatus.Text = hireStatus;
                    lblPackageType.Text = dr["PackageType"].ToString();
                    lblTotalPayment.Text = Convert.ToDecimal(dr["TotalPayment"]).ToString("0.00");

                    string paymentStatus = dr["PaymentStatus"] == DBNull.Value ? "Pending" : dr["PaymentStatus"].ToString();
                    lblPaymentStatus.Text = paymentStatus;

                    totalAmount = Convert.ToDecimal(dr["TotalPayment"]);

                    // Block payment if already paid OR hire is pending/rejected
                    if (paymentStatus.Equals("Done", StringComparison.OrdinalIgnoreCase) ||
                        paymentStatus.Equals("Completed", StringComparison.OrdinalIgnoreCase) ||
                        paymentStatus.Equals("Paid", StringComparison.OrdinalIgnoreCase))
                    {
                        btnPayNow.Enabled = false;
                        ScriptManager.RegisterStartupScript(this, GetType(), "alreadyPaid",
                            "alert('⚠️ This booking is already paid!'); window.location='MyBookings.aspx';", true);
                    }
                    else if (hireStatus.Equals("Pending", StringComparison.OrdinalIgnoreCase) ||
                             hireStatus.Equals("Rejected", StringComparison.OrdinalIgnoreCase))
                    {
                        btnPayNow.Enabled = false;
                        ScriptManager.RegisterStartupScript(this, GetType(), "notAllowed",
                            "alert('❌ Payment not allowed for pending or rejected bookings!'); window.location='MyBookings.aspx';", true);
                    }
                }
                else
                {
                    Response.Redirect("~/User/MyBookings.aspx");
                }
            }
        }
    }

    protected void btnPayNow_Click(object sender, EventArgs e)
    {
        int hireId = 0;

        if (Request.QueryString["hid"] != null)
            hireId = Convert.ToInt32(Request.QueryString["hid"]);
        else
            Response.Redirect("~/User/MyBookings.aspx");

        // Generate a unique Payment ID
        string paymentId = "PAY-" + DateTime.Now.ToString("yyyyMMddHHmmssfff") + "-" + new Random().Next(100, 999);

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand(@"
            UPDATE HireCaretaker 
            SET PaymentStatus='Done', PaymentDate=GETDATE(), PaymentId=@paymentId
            WHERE HireId=@hid AND UserId=@uid", con);

            cmd.Parameters.AddWithValue("@hid", hireId);
            cmd.Parameters.AddWithValue("@uid", Convert.ToInt32(Session["UserId"]));
            cmd.Parameters.AddWithValue("@paymentId", paymentId);

            con.Open();
            int rows = cmd.ExecuteNonQuery();

            if (rows > 0)
            {
                // Show Payment Success with Payment ID
                
ScriptManager.RegisterStartupScript(this, GetType(), "paymentAlert",
    "alert('✅ Payment successful!\\nPayment ID: ' + '" + paymentId + "'); window.location='MyBookings.aspx';", true);
            }
            else
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "paymentAlert",
                    "alert('❌ Payment failed. Please try again.');", true);
            }
        }
    }
}