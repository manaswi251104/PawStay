<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="RateCaretaker.aspx.cs" Inherits="User_RateCaretaker" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" Runat="Server">
  <h2>Rate Caretaker</h2>

    <!-- Completed Bookings Dropdown -->
    <asp:Label ID="lblBooking" runat="server" Text="Select Completed Booking:" />
    <br />
    <asp:DropDownList ID="ddlBooking" runat="server" AutoPostBack="true"
        OnSelectedIndexChanged="ddlBooking_SelectedIndexChanged"
        CssClass="form-control" />
    <br /><br />

    <!-- Caretaker Name -->
    <asp:Label ID="lblCaretaker" runat="server" Font-Bold="true" />
    <br /><br />

    <!-- Star Rating -->
    <asp:Label ID="lblRating" runat="server" Text="Give Rating (1-5):" />
    <br />
    <asp:RadioButtonList ID="rblRating" runat="server" RepeatDirection="Horizontal">
        <asp:ListItem Value="1">⭐</asp:ListItem>
        <asp:ListItem Value="2">⭐⭐</asp:ListItem>
        <asp:ListItem Value="3">⭐⭐⭐</asp:ListItem>
        <asp:ListItem Value="4">⭐⭐⭐⭐</asp:ListItem>
        <asp:ListItem Value="5">⭐⭐⭐⭐⭐</asp:ListItem>
    </asp:RadioButtonList>
    <br />

    <!-- Review -->
    <asp:Label ID="lblReview" runat="server" Text="Write Review:" />
    <br />
    <asp:TextBox ID="txtReview" runat="server" TextMode="MultiLine"
        Rows="4" CssClass="form-control" Width="400px" />
    <br /><br />

    <asp:Button ID="btnSubmit" runat="server" Text="Submit Rating"
        CssClass="btn btn-primary" OnClick="btnSubmit_Click" />

    <br /><br />
    <asp:Label ID="lblMessage" runat="server" ForeColor="Green" />

    <!-- Hidden field for HireId -->
    <asp:HiddenField ID="hfHireId" runat="server" />
    <%--<asp:Button ID="btnViewHistory" runat="server"
    Text="⭐ View My Rating History"
    CssClass="btn btn-success"
    OnClick="btnViewHistory_Click" />--%>
    <style>
.rate-container {
    max-width: 600px;
    margin: 40px auto;
    background: white;
    padding: 40px;
    border-radius: 20px;
    box-shadow: 0 15px 40px rgba(0,0,0,0.15);
    text-align: center;
}

.star-rating {
    font-size: 28px;
    margin: 20px 0;
}

.form-control {
    width: 100%;
    padding: 12px;
    border-radius: 10px;
    border: 1px solid #ddd;
}

.btn-rate {
    margin-top: 20px;
    padding: 12px 30px;
    background: #7B3F00;
    color: white;
    border: none;
    border-radius: 25px;
    font-weight: bold;
    cursor: pointer;
}

.btn-rate:hover {
    background: #5a2d00;
}

.message {
    display: block;
    margin-top: 15px;
    font-weight: bold;
}
</style>
</asp:Content>

