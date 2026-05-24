using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class User_CaretakerDetails : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["id"] != null)
            {
                int caretakerId = Convert.ToInt32(Request.QueryString["id"]);
                LoadCaretakerDetails(caretakerId);
                LoadCaretakerServices(caretakerId);
            }
        }
    }
    protected void btnRateCaretaker_Click(object sender, EventArgs e)
    {
        if (Session["UserId"] == null || Request.QueryString["id"] == null)
        {
            Response.Redirect("~/Login.aspx");
            return;
        }

        int caretakerId = Convert.ToInt32(Request.QueryString["id"]);
        int userId = Convert.ToInt32(Session["UserId"]);
        int hireId = 0;

        using (SqlConnection con = new SqlConnection(
            ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand(@"
            SELECT TOP 1 HireId
            FROM HireCaretaker
            WHERE CaretakerId = @cid
              AND UserId = @uid
              AND HireStatus = 'Completed'
            ORDER BY HireId DESC", con);

            cmd.Parameters.AddWithValue("@cid", caretakerId);
            cmd.Parameters.AddWithValue("@uid", userId);

            con.Open();
            object result = cmd.ExecuteScalar();
            if (result != null)
                hireId = Convert.ToInt32(result);
        }

        if (hireId == 0)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "alert",
                "alert('You can rate only after completing a booking.');", true);
            return;
        }

        // ✅ CORRECT REDIRECT
        Response.Redirect("Rate.aspx?hireId=" + hireId);
    }


    private void LoadCaretakerDetails(int id)
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM Caretakers WHERE CaretakerId=@id", con);
            cmd.Parameters.AddWithValue("@id", id);

            con.Open();
            SqlDataReader dr = cmd.ExecuteReader();

            if (dr.Read())
            {
                nameLbl.InnerText = dr["Name"].ToString();
                addressLbl.InnerText = dr["Address"].ToString();
                contactLbl.InnerText = dr["Mobile"].ToString();
               // ratingLbl.InnerText = dr["Rating"].ToString();
                experienceLbl.InnerText = dr["Experience"].ToString();

                imgPhoto.ImageUrl = "~/Uploads/Caretakers/" + dr["Photo"].ToString();
            }
            con.Close();
        }
    }

    private void LoadCaretakerServices(int id)
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT * FROM CaretakerServices WHERE CaretakerId=@id", con);

            da.SelectCommand.Parameters.AddWithValue("@id", id);

            DataTable dt = new DataTable();
            da.Fill(dt);

            rptServices.DataSource = dt;
            rptServices.DataBind();
        }
    }


    protected void btnHire_Click(object sender, EventArgs e)
    {
        if (Request.QueryString["id"] != null && Session["UserId"] != null)
        {
            int caretakerId = Convert.ToInt32(Request.QueryString["id"]);
            int userId = Convert.ToInt32(Session["UserId"]);

            bool alreadyBooked = false;

            using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
            {
                SqlCommand cmd = new SqlCommand(
                    "SELECT COUNT(*) FROM HireCaretaker WHERE CaretakerId=@cid AND UserId=@uid AND HireStatus IN ('Pending', 'Accepted')", con);
                cmd.Parameters.AddWithValue("@cid", caretakerId);
                cmd.Parameters.AddWithValue("@uid", userId);

                con.Open();
                int count = (int)cmd.ExecuteScalar();
                alreadyBooked = (count > 0);
                con.Close();
            }

            if (alreadyBooked)
            {
                // Show alert popup
                string script = "alert('You have already booked this caretaker.');";
                ClientScript.RegisterStartupScript(this.GetType(), "alert", script, true);
            }
            else
            {
                // Redirect to booking page
                Response.Redirect("HireCaretaker.aspx?id=" + caretakerId);
            }
        }
        else
        {
            // User not logged in or no caretaker selected - redirect or handle accordingly
            Response.Redirect("~/Login.aspx");
        }
    }
}