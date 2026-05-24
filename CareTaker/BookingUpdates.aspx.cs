using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class CareTaker_BookingUpdates : System.Web.UI.Page
{
    private int hireId;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (!int.TryParse(Request.QueryString["hireId"], out hireId))
            {
                Response.Redirect("MyBooking.aspx");
                return;
            }

            LoadBookingDetails(hireId);
        }
        else
        {
            hireId = Convert.ToInt32(Request.QueryString["hireId"]);
        }
    }

    private void LoadBookingDetails(int hireId)
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            con.Open();

            string bookingSql = @"
                SELECT h.HireStatus, h.ServiceName, 
                       u.FullName, u.Email, u.Phone
                FROM HireCaretaker h
                INNER JOIN Users u ON h.UserId = u.UserId
                WHERE h.HireId = @hireId";

            SqlCommand cmdBooking = new SqlCommand(bookingSql, con);
            cmdBooking.Parameters.AddWithValue("@hireId", hireId);
            SqlDataReader reader = cmdBooking.ExecuteReader();

            if (reader.Read())
            {
                lblUserInfo.Text = $"<strong>User:</strong> {reader["FullName"]}<br/>" +
                                   $"<strong>Email:</strong> {reader["Email"]}<br/>" +
                                   $"<strong>Phone:</strong> {reader["Phone"]}<br/>" +
                                   $"<strong>Service:</strong> {reader["ServiceName"]}";

                ddlHireStatus.SelectedValue = reader["HireStatus"].ToString();
            }
            reader.Close();

            // Load date details
            string datesSql = @"
                SELECT DateId, HireDate, Status, ISNULL(Notes,'') AS Notes
                FROM HireCaretakerDates
                WHERE HireId = @hireId
                ORDER BY HireDate";

            SqlCommand cmdDates = new SqlCommand(datesSql, con);
            cmdDates.Parameters.AddWithValue("@hireId", hireId);

            List<HireDateDetails> dateDetails = new List<HireDateDetails>();

            using (SqlDataReader dr = cmdDates.ExecuteReader())
            {
                while (dr.Read())
                {
                    dateDetails.Add(new HireDateDetails
                    {
                        DateId = Convert.ToInt32(dr["DateId"]),    // FIXED ✔
                        HireDate = Convert.ToDateTime(dr["HireDate"]),
                        Status = dr["Status"].ToString(),
                        Notes = dr["Notes"].ToString()
                    });
                }
            }

            rptHireDates.DataSource = dateDetails;
            rptHireDates.DataBind();
        }
    }

    protected void btnSave_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            con.Open();

            // Update main booking status
            string updateBooking = "UPDATE HireCaretakerDates SET OverallStatus=@status WHERE HireId=@hireId";
            SqlCommand cmd1 = new SqlCommand(updateBooking, con);
            cmd1.Parameters.AddWithValue("@status", ddlHireStatus.SelectedValue);
            cmd1.Parameters.AddWithValue("@hireId", hireId);
            cmd1.ExecuteNonQuery();

            // Update each date row
            foreach (RepeaterItem item in rptHireDates.Items)
            {
                HiddenField hfDateId = (HiddenField)item.FindControl("hfDateId");
                DropDownList ddlDateStatus = (DropDownList)item.FindControl("ddlDateStatus");
                TextBox txtNotes = (TextBox)item.FindControl("txtDateNotes");

                int dateId = Convert.ToInt32(hfDateId.Value);

                string updateDateSql = @"
                    UPDATE HireCaretakerDates
                    SET Status=@status, Notes=@notes
                    WHERE DateId=@dateId";

                SqlCommand cmd2 = new SqlCommand(updateDateSql, con);
                cmd2.Parameters.AddWithValue("@status", ddlDateStatus.SelectedValue);
                cmd2.Parameters.AddWithValue("@notes", txtNotes.Text);
                cmd2.Parameters.AddWithValue("@dateId", dateId);

                cmd2.ExecuteNonQuery();
            }
        }

        lblMessage.Text = "Booking details updated successfully!";
        lblMessage.Visible = true;
    }

    protected void rptHireDates_ItemDataBound(object sender, RepeaterItemEventArgs e)
    {
        if (e.Item.ItemType == ListItemType.Item || e.Item.ItemType == ListItemType.AlternatingItem)
        {
            DropDownList ddl = (DropDownList)e.Item.FindControl("ddlDateStatus");
            HiddenField hf = (HiddenField)e.Item.FindControl("hfDateStatus");

            string dbValue = hf.Value;

            if (ddl.Items.FindByValue(dbValue) != null)
                ddl.SelectedValue = dbValue;
        }
    }

    private class HireDateDetails
    {
        public int DateId { get; set; }
        public DateTime HireDate { get; set; }
        public string Status { get; set; }
        public string Notes { get; set; }
    }
}
