using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

public partial class CareTaker_MyBooking : System.Web.UI.Page
{
    private const int PageSize = 10;

    private int CurrentPageIndex
    {
        get { return ViewState["CurrentPageIndex"] != null ? (int)ViewState["CurrentPageIndex"] : 0; }
        set { ViewState["CurrentPageIndex"] = value; }
    }

    private List<Booking> AllBookings
    {
        get { return ViewState["AllBookings"] as List<Booking>; }
        set { ViewState["AllBookings"] = value; }
    }

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Session["CaretakerId"] == null)
            {
                Response.Redirect("~/Login.aspx");
                return;
            }

            int caretakerId = Convert.ToInt32(Session["CaretakerId"]);
            LoadAllBookings(caretakerId);
            BindPage();
        }
    }

    private void LoadAllBookings(int caretakerId)
    {
        var bookings = new List<Booking>();

        using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            string query = @"
                SELECT h.HireId, h.UserId, h.ServiceName, 
                       h.HireStatus, h.DateCreated, 
                       h.PaymentStatus,
                       u.FullName AS UserFullName
                FROM HireCaretaker h
                INNER JOIN Users u ON h.UserId = u.UserId
                WHERE h.CaretakerId = @cid
                ORDER BY h.DateCreated DESC";

            SqlCommand cmd = new SqlCommand(query, con);
            cmd.Parameters.AddWithValue("@cid", caretakerId);

            con.Open();
            SqlDataReader reader = cmd.ExecuteReader();

            while (reader.Read())
            {
                bookings.Add(new Booking
                {
                    HireId = reader["HireId"] != DBNull.Value
                                ? Convert.ToInt32(reader["HireId"])
                                : 0,

                    UserFullName = reader["UserFullName"] != DBNull.Value
                                    ? reader["UserFullName"].ToString()
                                    : "",

                    ServiceName = reader["ServiceName"] != DBNull.Value
                                    ? reader["ServiceName"].ToString()
                                    : "",

                    HireStatus = reader["HireStatus"] != DBNull.Value
                                    ? reader["HireStatus"].ToString()
                                    : "Pending",

                    PaymentStatus = reader["PaymentStatus"] != DBNull.Value
                                    ? reader["PaymentStatus"].ToString()
                                    : "Pending",

                    DateCreated = reader["DateCreated"] != DBNull.Value
                                    ? Convert.ToDateTime(reader["DateCreated"])
                                    : DateTime.Now
                });
            }
        }

        AllBookings = bookings;
    }

    private void BindPage()
    {
        if (AllBookings == null || AllBookings.Count == 0)
        {
            rptBookings.DataSource = null;
            rptBookings.DataBind();
            lblNoBookings.Visible = true;
            btnPrev.Enabled = btnNext.Enabled = false;
            return;
        }

        lblNoBookings.Visible = false;

        var pagedData = new PagedDataSource
        {
            DataSource = AllBookings,
            AllowPaging = true,
            PageSize = PageSize,
            CurrentPageIndex = CurrentPageIndex
        };

        rptBookings.DataSource = pagedData;
        rptBookings.DataBind();

        lblPageInfo.Text = $"Page {CurrentPageIndex + 1} of {pagedData.PageCount}";
        btnPrev.Enabled = CurrentPageIndex > 0;
        btnNext.Enabled = CurrentPageIndex < pagedData.PageCount - 1;
    }

    protected void btnPrev_Click(object sender, EventArgs e)
    {
        if (CurrentPageIndex > 0)
        {
            CurrentPageIndex--;
            BindPage();
        }
    }

    protected void btnNext_Click(object sender, EventArgs e)
    {
        int totalPages = (AllBookings.Count + PageSize - 1) / PageSize;
        if (CurrentPageIndex < totalPages - 1)
        {
            CurrentPageIndex++;
            BindPage();
        }
    }

    [Serializable]
    private class Booking
    {
        public int HireId { get; set; }
        public string UserFullName { get; set; }
        public string ServiceName { get; set; }
        public string HireStatus { get; set; }
        public string PaymentStatus { get; set; }
        public DateTime DateCreated { get; set; }
    }
}
