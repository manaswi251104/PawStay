<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="MakePayment.aspx.cs" Inherits="User_MakePayment" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" Runat="Server">
    <div class="container mt-5">
    <div class="card shadow p-4">
        <h2 class="text-center text-primary">Payment Gateway</h2>
        <hr />

        <asp:Label ID="lblService" runat="server" CssClass="h5"></asp:Label><br />
        <asp:Label ID="lblAmount" runat="server" CssClass="h4 text-success fw-bold"></asp:Label>

        <br /><br />

        <asp:Button ID="btnPay" runat="server" 
            Text="Pay Now" CssClass="btn btn-success btn-lg w-100"
             />
    </div>
</div>

</asp:Content>

