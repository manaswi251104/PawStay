using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;
using System.Web.UI;

public partial class CareTaker_CareTakerServices : System.Web.UI.Page
{
    string cs = ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadServices();
        }
    }

    void LoadServices()
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand("SELECT * FROM CaretakerServices WHERE CaretakerId=@Id", con);
            cmd.Parameters.AddWithValue("@Id", Session["CaretakerId"]);
            con.Open();

            rptServices.DataSource = cmd.ExecuteReader();
            rptServices.DataBind();
        }
    }

    protected void btnAddService_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "INSERT INTO CaretakerServices (CaretakerId, ServiceName, Price, Description) VALUES (@CId, @Name, @Price, @Desc)", con);

            cmd.Parameters.AddWithValue("@CId", Session["CaretakerId"]);
            cmd.Parameters.AddWithValue("@Name", txtServiceName.Text);
            cmd.Parameters.AddWithValue("@Price", txtPrice.Text);
            cmd.Parameters.AddWithValue("@Desc", txtDescription.Text);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        ClearForm();
        LoadServices();
        lblMessage.Text = "Service added successfully!";
    }

    protected void rptServices_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        int id = Convert.ToInt32(e.CommandArgument);

        if (e.CommandName == "DeleteService")
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // 🔹 Check if service is used in booking
                SqlCommand checkCmd = new SqlCommand(
                    "SELECT COUNT(*) FROM HireCaretaker WHERE ServiceName IN (SELECT ServiceName FROM CaretakerServices WHERE ServiceId=@Id)", con);

                checkCmd.Parameters.AddWithValue("@Id", id);

                int count = Convert.ToInt32(checkCmd.ExecuteScalar());

                if (count > 0)
                {
                    ScriptManager.RegisterStartupScript(this, this.GetType(),
                        "alertMessage",
                        "alert('This service is already used in bookings. It cannot be deleted.');",
                        true);

                    return;
                }

                // 🔹 Delete service
                SqlCommand cmd = new SqlCommand("DELETE FROM CaretakerServices WHERE ServiceId=@Id", con);
                cmd.Parameters.AddWithValue("@Id", id);
                cmd.ExecuteNonQuery();
            }

            LoadServices();

            ScriptManager.RegisterStartupScript(this, this.GetType(),
                "alertSuccess",
                "alert('Service deleted successfully.');",
                true);
        }
        else if (e.CommandName == "EditService")
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand("SELECT * FROM CaretakerServices WHERE ServiceId=@Id", con);
                cmd.Parameters.AddWithValue("@Id", id);
                con.Open();

                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    hfServiceId.Value = dr["ServiceId"].ToString();
                    txtServiceName.Text = dr["ServiceName"].ToString();
                    txtPrice.Text = dr["Price"].ToString();
                    txtDescription.Text = dr["Description"].ToString();

                    btnAddService.Visible = false;
                    btnUpdateService.Visible = true;
                }
            }
        }
        else if(e.CommandName== "cancel")
        {
            Response.Redirect("~/CareTaker/CareTakerServices.aspx");
        }
    }
    protected void btnUpdateService_Click(object sender, EventArgs e)
    {
        using (SqlConnection con = new SqlConnection(cs))
        {
            SqlCommand cmd = new SqlCommand(
                "UPDATE CaretakerServices SET ServiceName=@Name, Price=@Price, Description=@Desc WHERE ServiceId=@Id", con);

            cmd.Parameters.AddWithValue("@Id", hfServiceId.Value);
            cmd.Parameters.AddWithValue("@Name", txtServiceName.Text);
            cmd.Parameters.AddWithValue("@Price", txtPrice.Text);
            cmd.Parameters.AddWithValue("@Desc", txtDescription.Text);

            con.Open();
            cmd.ExecuteNonQuery();
        }

        ClearForm();
        LoadServices();

        lblMessage.Text = "Service updated successfully!";
    }

    void ClearForm()
    {
        txtServiceName.Text = "";
        txtPrice.Text = "";
        txtDescription.Text = "";
        hfServiceId.Value = "";

        btnAddService.Visible = true;
        btnUpdateService.Visible = false;
    }
}
