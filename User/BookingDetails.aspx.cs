using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class User_BookingDetails : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Login.aspx");
            return;
        }

        if (!IsPostBack)
        {
            if (Request.QueryString["hid"] == null)
            {
                Response.Redirect("MyBookings.aspx");
                return;
            }

            int hireId;
            if (!int.TryParse(Request.QueryString["hid"], out hireId))
            {
                Response.Redirect("MyBookings.aspx");
                return;
            }

            LoadBookingDetails(hireId);
            LoadDailyUpdates(hireId);
        }
    }
    protected void btnChat_Click(object sender, EventArgs e)
    {
        if (ViewState["BookingId"] == null || ViewState["CaretakerId"] == null)
        {
            Response.Write("<script>alert('Booking or Caretaker ID missing');</script>");
            return;
        }

        int bookingId = Convert.ToInt32(ViewState["BookingId"]);
        int caretakerId = Convert.ToInt32(ViewState["CaretakerId"]);

        Response.Redirect(
            "Chat.aspx?BookingId=" + bookingId + "&CaretakerId=" + caretakerId,
            false
        );
    }



    private void LoadBookingDetails(int hireId)
    {
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
               SELECT 
    h.HireId,
    h.CaretakerId,
    h.ServiceName, 
    h.HireStatus,
    h.TotalPayment,
    h.DateCreated,
    c.Name AS CaretakerName,
    c.Mobile AS CaretakerMobile,
    c.Rating AS CaretakerRating
FROM HireCaretaker h
INNER JOIN Caretakers c ON h.CaretakerId = c.CaretakerId
WHERE h.HireId = @hid
";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@hid", hireId);

            try
            {
                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    if (dr.Read())
                    {
                        ViewState["BookingId"] = dr["HireId"];
                        ViewState["CaretakerId"] = dr["CaretakerId"];
                        lblServiceName.Text = dr["ServiceName"].ToString();
                        lblStatus.Text = dr["HireStatus"].ToString();
                        lblStatus.CssClass = "status-badge " + dr["HireStatus"].ToString();

                        lblTotalPayment.Text = "₹" + dr["TotalPayment"].ToString();

                        // Safe date conversion
                        DateTime dt;
                        if (DateTime.TryParse(dr["DateCreated"].ToString(), out dt))
                        {
                            lblDateCreated.Text = dt.ToString("dd MMM yyyy");
                        }

                        lblCaretakerName.Text = dr["CaretakerName"].ToString();
                        lblCaretakerMobile.Text = dr["CaretakerMobile"].ToString();

                        lblCaretakerRating.Text =
                            dr["CaretakerRating"] != DBNull.Value
                                ? dr["CaretakerRating"] + " ⭐"
                                : "Not rated yet";
                    }
                    else
                    {
                        Response.Redirect("MyBookings.aspx");
                    }
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading booking: " + ex.Message);
                lblServiceName.Text = "Error loading booking details";
            }
        }

        LoadPackageType(hireId);
        LoadBookedDates(hireId);
    }

    private void LoadPackageType(int hireId)
    {
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            try
            {
                string query = "SELECT PackageType FROM HireCaretaker WHERE HireId = @hid";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@hid", hireId);

                con.Open();
                object result = cmd.ExecuteScalar();

                if (result != null && result != DBNull.Value)
                {
                    string packageType = result.ToString();
                    if (!string.IsNullOrEmpty(packageType) && packageType != "Daily")
                    {
                        lblPackageType.Text = packageType + " Package";
                        lblPackageType.Visible = true;
                    }
                    else
                    {
                        lblPackageType.Visible = false;
                    }
                }
                else
                {
                    lblPackageType.Visible = false;
                }
            }
            catch
            {
                lblPackageType.Visible = false; // In case column missing
            }
        }
    }

    private void LoadBookedDates(int hireId)
    {
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                SELECT HireDate, HireTime
                FROM HireCaretakerDates 
                WHERE HireId = @hid
                ORDER BY HireDate";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@hid", hireId);

            List<string> datesList = new List<string>();

            try
            {
                con.Open();
                using (SqlDataReader dr = cmd.ExecuteReader())
                {
                    while (dr.Read())
                    {
                        string dateValue = dr["HireDate"].ToString();
                        DateTime hireDate;

                        string formatted = "";

                        if (DateTime.TryParse(dateValue, out hireDate))
                        {
                            formatted = hireDate.ToString("dd MMM yyyy");
                        }

                        string hireTime = dr["HireTime"] != DBNull.Value
                            ? dr["HireTime"].ToString()
                            : "Not specified";

                        datesList.Add(formatted + " (" + hireTime + ")");
                    }
                }

                lblDates.Text = datesList.Count > 0
                    ? string.Join(", ", datesList)
                    : "No dates selected";
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading dates: " + ex.Message);
                lblDates.Text = "Error loading dates";
            }
        }
    }

    private void LoadDailyUpdates(int hireId)
    {
        string connStr = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

        using (SqlConnection con = new SqlConnection(connStr))
        {
            string query = @"
                SELECT 
                    DateId,
                    HireDate, 
                    HireTime,
                    Status, 
                    Notes
                FROM HireCaretakerDates
                WHERE HireId = @hid
                ORDER BY HireDate DESC";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@hid", hireId);

            try
            {
                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.HasRows)
                {
                    rptUpdates.DataSource = dr;
                    rptUpdates.DataBind();
                    pnlNoUpdates.Visible = false;
                }
                else
                {
                    rptUpdates.DataSource = null;
                    rptUpdates.DataBind();
                    pnlNoUpdates.Visible = true;
                }
            }
            catch (Exception ex)
            {
                System.Diagnostics.Debug.WriteLine("Error loading updates: " + ex.Message);
                pnlNoUpdates.Visible = true;
            }
        }
    }
}
