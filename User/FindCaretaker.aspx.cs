using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class User_FindCaretaker : System.Web.UI.Page
{

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            LoadServices();
        }
    }
    protected void rptCaretakers_ItemCommand(object source, RepeaterCommandEventArgs e)
    {
        if (e.CommandName == "ViewCaretaker")
        {
            int id = Convert.ToInt32(e.CommandArgument);
            Response.Redirect("CaretakerDetails.aspx?id=" + id);
        }
    }
    private void LoadServices()
    {
        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlCommand cmd = new SqlCommand("SELECT DISTINCT ServiceName FROM CaretakerServices", con);
            con.Open();

            ddlService.DataSource = cmd.ExecuteReader();
            ddlService.DataTextField = "ServiceName";
            ddlService.DataValueField = "ServiceName";
            ddlService.DataBind();
        }
    }
    protected void btnSearch_Click(object sender, EventArgs e)
    {
        string service = ddlService.SelectedValue;
        string location = txtLocation.Text.Trim();

        using (SqlConnection con = new SqlConnection(ConfigurationManager.ConnectionStrings["PetCareDB"].ConnectionString))
        {
            SqlDataAdapter da = new SqlDataAdapter(
                "SELECT c.CaretakerId, c.Name, c.Address, c.Photo, c.Rating, " +
                "s.ServiceName FROM Caretakers c " +
                "INNER JOIN CaretakerServices s ON c.CaretakerId = s.CaretakerId " +
                "WHERE (@service = '' OR s.ServiceName = @service) " +
                "AND (@loc = '' OR c.Address LIKE '%' + @loc + '%')", con);

            da.SelectCommand.Parameters.AddWithValue("@service", service);
            da.SelectCommand.Parameters.AddWithValue("@loc", location);

            DataTable dt = new DataTable();
            da.Fill(dt);

            rptCaretakers.DataSource = dt;
            rptCaretakers.DataBind();
        }
    }

}