<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="ViewRating.aspx.cs" Inherits="User_ViewRating" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" Runat="Server">
    <h2>My Rating History</h2>

<asp:Repeater ID="rptRatings" runat="server">
    <HeaderTemplate>
        <table class="table table-bordered">
            <tr>
                <th>Booking ID</th>
                <th>Caretaker</th>
                <th>Rating</th>
                <th>Review</th>
                <th>Date</th>
            </tr>
    </HeaderTemplate>

    <ItemTemplate>
        <tr>
            <td><%# Eval("HireId") %></td>
            <td><%# Eval("CaretakerName") %></td>
            <td><%# Eval("Rating") %> ⭐</td>
            <td><%# Eval("Review") %></td>
            <td><%# Eval("DateCreated","{0:dd MMM yyyy}") %></td>
        </tr>
    </ItemTemplate>

    <FooterTemplate>
        </table>
    </FooterTemplate>
</asp:Repeater>
</asp:Content>

