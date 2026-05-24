<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="FindCaretaker.aspx.cs" Inherits="User_FindCaretaker" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

<style>
    /* Page Header */
    .page-title {
        font-size: 28px;
        font-weight: 700;
        color: #ff6f91;
    }

    /* Search Box Area */
    .search-box {
        background: #fff5f8;
        padding: 20px;
        border-radius: 18px;
        border: 2px solid #ffd2e1;
        max-width: 750px;
        margin-bottom: 25px;
    }

    .btn-pink {
        background-color: #ff8fb1;
        border: none;
        border-radius: 10px;
        padding: 7px 18px;
        color: white;
    }

    .btn-pink:hover {
        background-color: #ff7098;
    }

    .caretaker-card {
        border-radius: 20px;
        background: white;
        border: 2px solid #ffe3ed;
        transition: 0.3s;
        padding: 20px;
    }

    .caretaker-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 6px 18px rgba(255, 182, 193, 0.4);
    }

    .caretaker-name {
        font-size: 20px;
        font-weight: 600;
        color: #ff6f91;
    }

    .caretaker-details {
        font-size: 14px;
        color: #444;
    }

    .rating-star {
        color: #ffd700;
        font-size: 18px;
    }

    /* Map Box */
    #mapBox {
        height: 300px;
        border-radius: 18px;
        border: 2px solid #ffd2e1;
        background: #fff0f5;
        margin-bottom: 20px;
    }
</style>

<h3 class="page-title mb-4">🐾 Find a Caretaker Near You</h3>

<!-- LOCATION SEARCH BOX -->
<h3 class="mb-4">Find Caretaker</h3>

<div class="card p-4 shadow-sm mb-4" style="border-radius:20px; max-width:850px; background:#fff8fb; border:2px solid #ffd6e8;">
    <div class="row gy-3">

        <!-- Service Dropdown -->
        <div class="col-md-4">
            <label class="fw-bold" style="color:#ff6f91;">Select Service</label>
           <asp:DropDownList ID="ddlService" runat="server" CssClass="form-select" AppendDataBoundItems="true">
    <asp:ListItem Value="">-- Choose Service --</asp:ListItem>
</asp:DropDownList>
        </div>

        <!-- User Location Text -->
        <div class="col-md-5">
            <label class="fw-bold" style="color:#ff6f91;">Enter Location</label>
            <asp:TextBox ID="txtLocation" runat="server" CssClass="form-control"
                placeholder="Enter your city or area..." />
        </div>

        <!-- Search Button -->
        <div class="col-md-3 d-flex align-items-end">
            <asp:Button ID="btnSearch" runat="server" Text="Search" OnClick="btnSearch_Click"
                CssClass="btn w-100" Style="background-color:#ff8fb1; color:white; border-radius:12px;" />
        </div>

    </div>
</div>

<!-- Results -->
<asp:Repeater ID="rptCaretakers" runat="server" OnItemCommand="rptCaretakers_ItemCommand">
    <ItemTemplate>
        <div class="card mb-3 p-3 shadow-sm" style="border-radius:20px; border:2px solid #ffe3ee;">
            <div class="row">
                <div class="col-md-3">
                    <img src='<%# ResolveUrl("~/Uploads/Caretakers/" + Eval("Photo")) %>'
                         class="img-fluid rounded"
                         style="height:150px; width:100%; object-fit:cover;" />
                </div>

                <div class="col-md-9">
                    <h5 style="color:#ff6f91;"><%# Eval("Name") %></h5>

                    <p class="mb-1"><strong>Service:</strong> <%# Eval("ServiceName") %></p>
                    <p class="mb-1"><strong>Address:</strong> <%# Eval("Address") %></p>
                    <p class="mb-1"><strong>Rating:</strong> ⭐ <%# Eval("Rating") %>/5</p>

                    <asp:LinkButton 
                        ID="btnView" 
                        runat="server" 
                        CommandName="ViewCaretaker"
                        CommandArgument='<%# Eval("CaretakerId") %>'
                        CssClass="btn mt-2"
                        Style="background-color:#ff8fb1; color:white; border-radius:12px;">
                        View Details
                    </asp:LinkButton>
                </div>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>

</asp:Content>

