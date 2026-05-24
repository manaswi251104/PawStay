<%@ Page Title="My Ratings" Language="C#" MasterPageFile="~/CareTaker/CareTakerMasterPage.master"
    AutoEventWireup="true" CodeFile="ViewRating.aspx.cs"
    Inherits="CareTaker_ViewRating" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<style>
    .rating-container {
        padding: 30px;
    }

    .rating-summary {
        background: #ffffff;
        padding: 25px;
        border-radius: 15px;
        box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        margin-bottom: 30px;
        display: flex;
        justify-content: space-between;
        align-items: center;
    }

    .avg-rating {
        font-size: 48px;
        font-weight: bold;
        color: #ff9800;
    }

    .stars {
        font-size: 24px;
        color: #ff9800;
    }

    .total-review {
        font-size: 18px;
        color: #555;
    }

    .review-card {
        background: #ffffff;
        padding: 20px;
        border-radius: 12px;
        margin-bottom: 20px;
        box-shadow: 0 3px 10px rgba(0,0,0,0.08);
        transition: 0.3s;
    }

    .review-card:hover {
        transform: translateY(-3px);
    }

    .review-header {
        display: flex;
        justify-content: space-between;
        font-weight: bold;
        margin-bottom: 10px;
    }

    .review-stars {
        color: #ff9800;
        font-size: 18px;
    }

    .review-date {
        font-size: 12px;
        color: gray;
    }

    .review-text {
        font-size: 15px;
        color: #444;
    }

</style>

<div class="rating-container">

    <h2>⭐ My Ratings & Reviews</h2>
    <br />

    <!-- Summary Section -->
    <div class="rating-summary">
        <div>
            <div class="avg-rating">
                <asp:Label ID="lblAverage" runat="server" />
            </div>
            <div class="stars">
                <asp:Literal ID="litStars" runat="server" />
            </div>
        </div>

        <div class="total-review">
            <asp:Label ID="lblTotal" runat="server" />
        </div>
    </div>

    <!-- Reviews List -->
    <asp:Repeater ID="rptReviews" runat="server">
        <ItemTemplate>
            <div class="review-card">
                <div class="review-header">
                    <span><%# Eval("UserName") %></span>
                    <span class="review-date">
<%# Eval("DateCreated","{0:dd MMM yyyy}") %>
                        </span></div>

                <div class="review-stars">
                    <%# GetStars(Convert.ToInt32(Eval("Rating"))) %>
                </div>

                <div class="review-text">
                    <%# Eval("Review") %>
                </div>
            </div>
        </ItemTemplate>
    </asp:Repeater>

</div>

</asp:Content>