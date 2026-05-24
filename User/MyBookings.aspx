<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="MyBookings.aspx.cs" Inherits="User_MyBookings" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

    <style>
        .disabled { pointer-events: none; opacity: 0.5; }
        .status-badge { padding: 4px 8px; border-radius: 5px; font-size: 0.85rem; }
        .status-accepted { background-color: #10b981; color: white; }
        .status-rejected { background-color: #ef4444; color: white; }
        .status-pending { background-color: #facc15; color: white; }
        .payment-completed { background-color: #10b981; color: white; }
        .payment-pending { background-color: #facc15; color: white; }
        .booking-card { border: 1px solid #ddd; padding: 15px; margin-bottom: 15px; border-radius: 8px; }
        .btn-pay { background-color: #10b981; color: white; border: none; padding: 8px 15px; border-radius: 5px; }
        .btn-details { background-color: #3b82f6; color: white; padding: 8px 15px; border-radius: 5px; text-decoration: none; }
    </style>

    <div class="page-container">
        <div class="container">
            <div class="page-header">
                <h2><i class="fas fa-calendar-check"></i> Your Booking Requests</h2>
            </div>

            <asp:Repeater ID="rptUserBookings" runat="server" 
                OnItemDataBound="rptUserBookings_ItemDataBound" 
                OnItemCommand="rptUserBookings_ItemCommand">
                
                <ItemTemplate>
                    <div class="booking-card">
                        <div class="booking-header">
                            <h4 class="service-title"><i class="fas fa-paw"></i> <%# Eval("ServiceName") %></h4>
                            <span class='status-badge <%# GetStatusClass(Eval("HireStatus").ToString()) %>'>
                                <i class="fas fa-circle"></i> <%# Eval("HireStatus") %>
                            </span>
                        </div>

                        <div class="info-row">
                            <div class="row">
                                <div class="col-md-6">
                                    <p><i class="fas fa-calendar-alt"></i> <strong>Booking Date:</strong> <%# Eval("DateCreated", "{0:dd MMM yyyy}") %></p>
                                    <p><i class="fas fa-hashtag"></i> <strong>Booking ID:</strong> #<%# Eval("HireId") %></p>
                                </div>
                                <div class="col-md-6">
                                    <p>
                                        <i class="fas fa-credit-card"></i>
                                        <strong>Payment Status:</strong>
                                        <span class='status-badge <%# GetPaymentStatusClass(Eval("PaymentStatus").ToString()) %>'>
                                            <i class="fas fa-circle"></i> <%# Eval("PaymentStatus") %>
                                        </span>
                                    </p>
                                </div>
                            </div>
                        </div>

                        <asp:Panel ID="pnlPayment" runat="server" CssClass="payment-section">
                            <div class="amount-box">
                                <div class="amount-label"><i class="fas fa-rupee-sign"></i>Total Amount to Pay</div>
                                <div class="amount-value">₹<%# Eval("TotalPayment", "{0:N2}") %></div>
                            </div>

                            <div class="alert alert-warning">
                                <i class="fas fa-exclamation-triangle"></i>
                                <strong>Payment Required:</strong> Complete your payment to confirm your booking.
                            </div>

                            <div class="btn-container">
                                <asp:LinkButton ID="btnPayNow" runat="server" CssClass="btn-pay"
                                    CommandName="PayNow"
                                    CommandArgument='<%# Eval("HireId") %>'>
                                    <i class="fas fa-credit-card"></i><span>Pay Now</span>
                                </asp:LinkButton>

                                <a id="hlViewDetails" runat="server" class="btn-details" href='<%# "BookingDetails.aspx?hid=" + Eval("HireId") %>'>
                                    <i class="fas fa-info-circle"></i><span>View Details</span>
                                </a>

                                <asp:LinkButton ID="btnDeleteBooking" runat="server" CssClass="btn btn-danger"
                                    CommandName="DeleteBooking" CommandArgument='<%# Eval("HireId") %>'>
                                    <i class="fas fa-trash-alt"></i> Delete Booking
                                </asp:LinkButton>
                            </div>
                        </asp:Panel>
                    </div>
                </ItemTemplate>
            </asp:Repeater>

            <asp:Label ID="lblEmpty" runat="server" Visible="false" CssClass="empty-state">
                <i class="fas fa-inbox"></i>
                <h3>No Bookings Found</h3>
                <p style="color: #64748b; font-size: 1.1rem;">Start by hiring a caretaker for your pet!</p>
            </asp:Label>
        </div>
    </div>

</asp:Content>