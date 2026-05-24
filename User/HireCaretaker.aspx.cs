using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web.UI;
using System.Web.Script.Serialization;

public partial class User_HireCaretaker : System.Web.UI.Page
{
    [Serializable]
    public class DateTimeSlot
    {
        public string Date { get; set; }
        public string TimeSlot { get; set; }
    }

    private List<DateTimeSlot> SelectedDateTimeSlots
    {
        get
        {
            if (ViewState["SelectedDateTimeSlots"] == null)
                ViewState["SelectedDateTimeSlots"] = new List<DateTimeSlot>();

            return (List<DateTimeSlot>)ViewState["SelectedDateTimeSlots"];
        }
        set
        {
            ViewState["SelectedDateTimeSlots"] = value;
        }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
       

        if (!IsPostBack)
        {
            int caretakerId;
            if (Request.QueryString["id"] == null || !int.TryParse(Request.QueryString["id"], out caretakerId))
            {
                Response.Redirect("FindCaretaker.aspx");
                return;
            }
            LoadCaretakerDetails(caretakerId);
            PopulateTimeSlots();
            PopulatePackageTypes();
        }
    }

    private void PopulateTimeSlots()
    {
        ddlTimeSlot.Items.Clear();
        ddlTimeSlot.Items.Add(new System.Web.UI.WebControls.ListItem("Select Time Slot", ""));
        ddlTimeSlot.Items.Add(new System.Web.UI.WebControls.ListItem("Morning (6 AM - 12 PM)", "Morning"));
        ddlTimeSlot.Items.Add(new System.Web.UI.WebControls.ListItem("Afternoon (12 PM - 6 PM)", "Afternoon"));
        ddlTimeSlot.Items.Add(new System.Web.UI.WebControls.ListItem("Evening (6 PM - 10 PM)", "Evening"));
        ddlTimeSlot.Items.Add(new System.Web.UI.WebControls.ListItem("Full Day (6 AM - 10 PM)", "Full Day"));
    }

    private void PopulatePackageTypes()
    {
        ddlPackageType.Items.Clear();
        ddlPackageType.Items.Add(new System.Web.UI.WebControls.ListItem("Daily (Select specific dates)", "Daily"));
        ddlPackageType.Items.Add(new System.Web.UI.WebControls.ListItem("Weekly Package (7 days)", "Weekly"));
        ddlPackageType.Items.Add(new System.Web.UI.WebControls.ListItem("Monthly Package (30 days)", "Monthly"));
      //  ddlPackageType.Items.Add(new System.Web.UI.WebControls.ListItem("Yearly Package (365 days)", "Yearly"));
        ddlPackageType.SelectedIndex = 0;  // 🔥 IMPORTANT
    }

    protected void ddlPackageType_SelectedIndexChanged(object sender, EventArgs e)
    {
        string packageType = ddlPackageType.SelectedValue;

        // Show/hide appropriate sections based on package type
        if (packageType == "Daily")
        {
            pnlDailyBooking.Visible = true;
            pnlPackageBooking.Visible = false;
        }
        else
        {
            pnlDailyBooking.Visible = false;
            pnlPackageBooking.Visible = true;
        }

        UpdateTotalsDisplay();
    }
    //private void RestoreSelectedDatesFromHidden()
    //{
    //    string json = hfSelectedDates.Value;

    //    if (!string.IsNullOrWhiteSpace(json))
    //    {
    //        try
    //        {
    //            JavaScriptSerializer serializer = new JavaScriptSerializer();
    //            var data = serializer.Deserialize<List<DateTimeSlot>>(json);

    //            if (data != null)
    //                SelectedDateTimeSlots = data;
    //        }
    //        catch
    //        {
    //            Do NOT reset list here
    //        }
    //    }
    //}
    private void LoadCaretakerDetails(int caretakerId)
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand(@"
                SELECT c.CaretakerId, c.Name, c.Photo, c.Rating, s.ServiceName, s.Price
                FROM Caretakers c
                INNER JOIN CaretakerServices s ON c.CaretakerId = s.CaretakerId
                WHERE c.CaretakerId = @id", con);
            cmd.Parameters.AddWithValue("@id", caretakerId);

            con.Open();
            using (SqlDataReader dr = cmd.ExecuteReader())
            {
                if (dr.Read())
                {
                    lblName.Text = dr["Name"].ToString();
                    lblService.Text = dr["ServiceName"].ToString();
                    lblPrice.Text = dr["Price"].ToString();
                    Label1.Text = dr["Price"].ToString();
                    lblRating.Text = dr["Rating"].ToString();
                    imgCaretaker.ImageUrl = "~/Uploads/Caretakers/" + dr["Photo"].ToString();
                }
            }
        }

        UpdateTotalsDisplay();
    }

    protected void Calendar1_SelectionChanged(object sender, EventArgs e)
    {
        DateTime selected = Calendar1.SelectedDate.Date;
        if (selected == DateTime.MinValue || selected < DateTime.Today)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                "alert('Please select a current or future date.');", true);
            return;
        }

        txtCurrentDate.Text = selected.ToString("dd-MMM-yyyy");
        hfCurrentDate.Value = selected.ToString("yyyy-MM-dd");

        var existing = SelectedDateTimeSlots.FirstOrDefault(d => d.Date == hfCurrentDate.Value);
        if (existing != null)
        {
            ddlTimeSlot.SelectedValue = existing.TimeSlot;
        }
        else
        {
            ddlTimeSlot.SelectedIndex = 0;
        }

        UpdateSelectedDatesList();
    }

    protected void btnAddDateTime_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(hfCurrentDate.Value))
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                "alert('Please select a date from the calendar.');", true);
            return;
        }

        if (string.IsNullOrWhiteSpace(ddlTimeSlot.SelectedValue))
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                "alert('Please select a time slot.');", true);
            return;
        }

        SelectedDateTimeSlots.RemoveAll(d => d.Date == hfCurrentDate.Value);

        SelectedDateTimeSlots.Add(new DateTimeSlot
        {
            Date = hfCurrentDate.Value,
            TimeSlot = ddlTimeSlot.SelectedValue
        });

        UpdateSelectedDatesList();
        UpdateTotalsDisplay();

        txtCurrentDate.Text = "";
        hfCurrentDate.Value = "";
        ddlTimeSlot.SelectedIndex = 0;
    }
    private void UpdateSelectedDatesList()
    {
        if (SelectedDateTimeSlots.Count == 0)
        {
            txtSelectedDates.Text = "";
            return;
        }

        var sorted = SelectedDateTimeSlots.OrderBy(d => DateTime.Parse(d.Date)).ToList();
        var displayList = sorted.Select(d =>
            DateTime.Parse(d.Date).ToString("dd-MMM-yyyy") + " (" + d.TimeSlot + ")"
        );

        txtSelectedDates.Text = string.Join(" | ", displayList);
    }

    private void UpdateTotalsDisplay()
    {
        decimal rate = GetDailyRate();
        string packageType = ddlPackageType.SelectedValue;

        if (string.IsNullOrEmpty(packageType))
            packageType = "Daily";

        int days = 0;
        decimal total = 0;
        decimal discountPercent = 0;

        if (packageType == "Daily")
        {
            // 🔥 COUNT DIRECTLY FROM VIEWSTATE LIST
            days = SelectedDateTimeSlots.Count;
            discountPercent = 0;
        }
        else if (packageType == "Weekly")
        {
            days = 7;
            discountPercent = 10;
        }
        else if (packageType == "Monthly")
        {
            days = 30;
            discountPercent = 15;
        }
        else if (packageType == "Yearly")
        {
            days = 365;
            discountPercent = 25;
        }

        decimal originalAmount = rate * days;
        decimal discountAmount = originalAmount * (discountPercent / 100m);
        total = originalAmount - discountAmount;

        lblDays.Text = days.ToString();
        lblTotalAmount.Text = total.ToString("0.00");

        lblDiscountInfo.Visible = discountPercent > 0;
        if (discountPercent > 0)
            lblDiscountInfo.Text = discountPercent + "% discount applied!";
    }
    private decimal GetDailyRate()
    {
        decimal rate = 0;
        string rawPrice = lblPrice.Text ?? "";
        string cleaned = new string(rawPrice.Where(c => char.IsDigit(c) || c == '.' || c == '-').ToArray());
        if (!decimal.TryParse(cleaned, out rate))
            rate = 0;
        return rate;
    }

    protected void btnRemoveDateTime_Click(object sender, EventArgs e)
    {
        if (string.IsNullOrWhiteSpace(hfCurrentDate.Value))
            return;

        SelectedDateTimeSlots.RemoveAll(d => d.Date == hfCurrentDate.Value);

        UpdateSelectedDatesList();
        UpdateTotalsDisplay();

        txtCurrentDate.Text = "";
        hfCurrentDate.Value = "";
        ddlTimeSlot.SelectedIndex = 0;
    }
    protected void btnConfirmHire_Click(object sender, EventArgs e)
    {
        string packageType = ddlPackageType.SelectedValue;

        if (string.IsNullOrEmpty(packageType))
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                "alert('Please select a package type.');", true);
            return;
        }

        // Validate based on package type
        if (packageType == "Daily" && SelectedDateTimeSlots.Count == 0)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                "alert('Please select at least one date with time slot.');", true);
            return;
        }

        if (packageType != "Daily")
        {
            // For packages, validate date range
            DateTime startDate;
            if (!DateTime.TryParse(txtPackageStartDate.Text, out startDate) || startDate < DateTime.Today)
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                    "alert('Please select a valid start date for the package.');", true);
                return;
            }

            if (string.IsNullOrWhiteSpace(ddlPackageTimeSlot.SelectedValue))
            {
                ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                    "alert('Please select a time slot for the package.');", true);
                return;
            }
        }

        if (Session["UserId"] == null)
        {
            Response.Redirect("~/Login.aspx");
            return;
        }

        int caretakerId = Convert.ToInt32(Request.QueryString["id"]);
        int userId = Convert.ToInt32(Session["UserId"]);

        // Insert hire record with "Pending" status
        int hireId = InsertHireRecord(caretakerId, userId, lblService.Text, packageType);

        // Insert hire dates
        InsertHireDates(hireId, packageType);

        // Redirect to success page
        ScriptManager.RegisterStartupScript(this, GetType(), "success",
            "alert('Booking request sent successfully! You will be notified once the caretaker approves your request.'); window.location='MyBookings.aspx';", true);
    }

    private int InsertHireRecord(int caretakerId, int userId, string serviceName, string packageType)
    {
        int hireId = 0;
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            // Insert with Status = 'Pending' and PaymentStatus = 'Pending'
            SqlCommand cmd = new SqlCommand(@"
    INSERT INTO HireCaretaker 
    (CaretakerId, UserId, ServiceName, TotalPayment, PackageType, HireStatus, PaymentStatus)
    OUTPUT INSERTED.HireId
    VALUES (@cid, @uid, @service, @total, @packageType, 'Pending', 'Pending')", con);
            cmd.Parameters.AddWithValue("@cid", caretakerId);
            cmd.Parameters.AddWithValue("@uid", userId);
            cmd.Parameters.AddWithValue("@service", serviceName);
            cmd.Parameters.AddWithValue("@packageType", packageType);

            decimal total = decimal.Parse(lblTotalAmount.Text);
            cmd.Parameters.AddWithValue("@total", total);

            con.Open();
            try
            {
                hireId = Convert.ToInt32(cmd.ExecuteScalar());
            }
            catch (SqlException ex)
            {
                // If Status or PaymentStatus columns don't exist, try without them
                cmd = new SqlCommand(@"
                    INSERT INTO HireCaretaker (CaretakerId, UserId, ServiceName, TotalPayment, PackageType)
                    OUTPUT INSERTED.HireId
                    VALUES (@cid, @uid, @service, @total, @packageType)", con);

                cmd.Parameters.AddWithValue("@cid", caretakerId);
                cmd.Parameters.AddWithValue("@uid", userId);
                cmd.Parameters.AddWithValue("@service", serviceName);
                cmd.Parameters.AddWithValue("@total", total);
                cmd.Parameters.AddWithValue("@packageType", packageType);

                hireId = Convert.ToInt32(cmd.ExecuteScalar());
            }
        }

        return hireId;
    }
    private bool IsCaretakerAlreadyBooked(int caretakerId, DateTime date, string timeSlot)
    {
        using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand(@"
            SELECT COUNT(*) 
            FROM HireCaretakerDates hcd
            INNER JOIN HireCaretaker hc ON hcd.HireId = hc.HireId
            WHERE hc.CaretakerId = @cid
              AND hcd.HireDate = @date
              AND hcd.HireTime = @time
              AND hcd.Status IN ('Pending','Approved')
        ", con);

            cmd.Parameters.AddWithValue("@cid", caretakerId);
            cmd.Parameters.AddWithValue("@date", date.Date);
            cmd.Parameters.AddWithValue("@time", timeSlot);

            con.Open();
            int count = Convert.ToInt32(cmd.ExecuteScalar());
            return count > 0;
        }
    }

    private void InsertHireDates(int hireId, string packageType)
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            con.Open();

            if (packageType == "Daily")
            {
                // Insert individual dates with 'Pending' status
                foreach (var slot in SelectedDateTimeSlots)
                {
                    SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO HireCaretakerDates (HireId, HireDate, HireTime, Status)
                        VALUES (@hid, @date, @hiretime, 'Pending')", con);

                    cmd.Parameters.AddWithValue("@hid", hireId);
                    cmd.Parameters.AddWithValue("@date", DateTime.Parse(slot.Date));
                    cmd.Parameters.AddWithValue("@hiretime", slot.TimeSlot);
                    cmd.ExecuteNonQuery();
                }
            }
            else
            {
                // Insert package date range with 'Pending' status
                DateTime startDate = DateTime.Parse(txtPackageStartDate.Text);
                int duration = packageType == "Weekly" ? 7 : packageType == "Monthly" ? 30 : 365;
                string timeSlot = ddlPackageTimeSlot.SelectedValue;

                for (int i = 0; i < duration; i++)
                {
                    DateTime currentDate = startDate.AddDays(i);

                    SqlCommand cmd = new SqlCommand(@"
                        INSERT INTO HireCaretakerDates (HireId, HireDate, HireTime, Status)
                        VALUES (@hid, @date, @hiretime, 'Pending')", con);

                    cmd.Parameters.AddWithValue("@hid", hireId);
                    cmd.Parameters.AddWithValue("@date", currentDate);
                    cmd.Parameters.AddWithValue("@hiretime", timeSlot);
                    cmd.ExecuteNonQuery();
                }
            }
        }
    }
}