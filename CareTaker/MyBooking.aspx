<%@ Page Title="" Language="C#" MasterPageFile="~/CareTaker/CareTakerMasterPage.master" AutoEventWireup="true" CodeFile="MyBooking.aspx.cs" Inherits="CareTaker_MyBooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .booking-container {
            max-width: 700px;
            margin: 40px auto;
            background: #fff8fb;
            border: 2px solid #ffd6e8;
            border-radius: 20px;
            padding: 30px;
            box-shadow: 0 6px 18px rgba(255, 182, 193, 0.3);
        }

        .booking-header {
            font-size: 28px;
            color: #ff6f91;
            font-weight: 700;
            margin-bottom: 30px;
            text-align: center;
        }

        .booking-card {
            background: white;
            border: 2px solid #ffe3ee;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 2px 8px rgba(255, 182, 193, 0.15);
        }

        .booking-title {
            font-size: 22px;
            color: #ff6f91;
            font-weight: 600;
            margin-bottom: 8px;
        }

        .booking-info {
            font-size: 16px;
            color: #444;
            margin-bottom: 5px;
        }

        .details-link {
            display: inline-block;
            margin-top: 10px;
            padding: 8px 12px;
            background-color: #ff6f91;
            color: white;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 600;
        }

        .no-bookings {
            text-align: center;
            font-size: 18px;
            color: #999;
            margin-top: 50px;
        }

        .paging {
            text-align: center;
            margin-top: 20px;
        }

        .paging button {
            margin: 0 5px;
            padding: 8px 15px;
            font-weight: 600;
            border-radius: 6px;
            border: none;
            background-color: #ff6f91;
            color: white;
            cursor: pointer;
        }

        .paging button:disabled {
            background-color: #f5c2d1;
            cursor: not-allowed;
        }
    </style>

    <div class="booking-container">
        <h2 class="booking-header">My Bookings</h2>

        <asp:Repeater ID="rptBookings" runat="server">
            <ItemTemplate>
               <div class="booking-card">
    <div class="booking-title">User: <%# Eval("UserFullName") %></div>
    <div class="booking-info"><strong>Service:</strong> <%# Eval("ServiceName") %></div>
    <div class="booking-info"><strong>Status:</strong> <%# Eval("HireStatus") %></div>
    <div class="booking-info"><strong>Payment:</strong> <%# Eval("PaymentStatus") %></div>
    <div class="booking-info"><strong>Booking Date:</strong> <%# Eval("DateCreated", "{0:dd MMM yyyy}") %></div>

    <a class="details-link" 
       href='BookingDetails.aspx?hireId=<%# Eval("HireId") %>'>
       View Details
    </a>
</div>

            </ItemTemplate>
        </asp:Repeater>

        <asp:Label ID="lblNoBookings" runat="server" CssClass="no-bookings" Visible="false" Text="No bookings found."></asp:Label>

        <div class="paging">
            <asp:Button ID="btnPrev" runat="server" Text="Previous" OnClick="btnPrev_Click" />
            <asp:Label ID="lblPageInfo" runat="server" Text=""></asp:Label>
            <asp:Button ID="btnNext" runat="server" Text="Next" OnClick="btnNext_Click" />
        </div>
    </div>
</asp:Content>
