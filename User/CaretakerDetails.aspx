<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="CaretakerDetails.aspx.cs" Inherits="User_CaretakerDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" Runat="Server">
    <h3 class="mb-4" style="color:#ff6f91;">Caretaker Details</h3>

<div class="card shadow-sm p-4 mb-4" 
     style="border-radius:20px; max-width:900px; border:2px solid #ffd6e8; background:#fff8fb;">

    <div class="row g-3">

        <!-- CARETAKER PHOTO -->
        <div class="col-md-4 text-center">
            <asp:Image ID="imgPhoto" runat="server" CssClass="img-fluid rounded" 
                       Style="height:250px; width:100%; object-fit:cover; border-radius:20px;" />
        </div>

        <!-- DETAILS -->
        <div class="col-md-8">

            <h2 id="nameLbl" class="fw-bold" runat="server" 
                style="color:#ff6f91;"></h2>

            <p><strong>Address:</strong> <span id="addressLbl" runat="server"></span></p>
<%--            <p><strong>Rating:</strong> ⭐ <span id="ratingLbl" runat="server"></span>/5</p>--%>
            <p><strong>Experience:</strong> <span id="experienceLbl" runat="server"></span> years</p>
            <p><strong>Contact:</strong> <span id="contactLbl" runat="server"></span></p>

        </div>
    </div>

    <hr />

    <!-- SERVICES LIST -->
    <h4 style="color:#ff6f91;">Services Provided</h4>
    <asp:Repeater ID="rptServices" runat="server">
        <ItemTemplate>
            <div class="card p-3 mt-2 mb-2" 
                 style="border-radius:15px; border:2px solid #ffe3ee;">
                <h5 style="color:#ff6f91;"><%# Eval("ServiceName") %></h5>
                <p><strong>Price:</strong> ₹<%# Eval("Price") %></p>
                <p><strong>Details:</strong> <%# Eval("Description") %></p>
            </div>
        </ItemTemplate>
    </asp:Repeater>

    <hr />

    <!-- MAP (OPTIONAL) -->
<%--    <h4 style="color:#ff6f91;">Location</h4>
    <div id="mapBox" class="mb-3"
         style="height:250px; background:#ffeef4; border-radius:20px; text-align:center; padding-top:100px;">
         📍 Map Coming Soon (Optional)
    </div>--%>

    <!-- BUTTON -->
    <asp:Button ID="btnHire" runat="server" Text="Hire Caretaker"
                CssClass="btn"
                Style="background-color:#ff8fb1; color:white; padding:10px 30px; 
                border-radius:12px; font-size:18px;" OnClick="btnHire_Click" />

    <%--<asp:Button ID="btnRateCaretaker" runat="server" Text="Rate Caretaker"
    CssClass="btn ms-3"
    Style="background-color:#ffc107; color:#000; padding:10px 30px;
    border-radius:12px; font-size:18px;"
    OnClick="btnRateCaretaker_Click" />--%>
</div>

</asp:Content>

