<%@ Page Title="Booking Details" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="BookingDetails.aspx.cs" Inherits="User_BookingDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="Server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="Server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="Server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600;700&display=swap');
        
        body, #MainContent {
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
            padding: 30px 15px;
        }
        
        .booking-container {
            max-width: 1000px;
            margin: 0 auto;
        }
        
        .page-header {
            text-align: center;
            margin-bottom: 40px;
        }
        
        .page-header h2 {
            color: #2c3e50;
            font-weight: 700;
            font-size: 2.5rem;
            margin-bottom: 10px;
        }
        
        .booking-card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            padding: 30px;
            margin-bottom: 30px;
            transition: transform 0.3s ease, box-shadow 0.3s ease;
        }
        
        .booking-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 15px 40px rgba(0,0,0,0.15);
        }
        
        .booking-summary {
            border-left: 5px solid #3498db;
            padding-left: 20px;
            margin-bottom: 30px;
        }
        
        .service-title {
            font-size: 1.8rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 15px;
        }
        
        .status-badge {
            display: inline-block;
            padding: 10px 25px;
            border-radius: 50px;
            font-weight: 600;
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 1px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.2);
            margin: 10px 0;
        }
        
        .status-badge.Pending {
            background: linear-gradient(135deg, #f39c12 0%, #e67e22 100%);
            color: white;
        }
        
        .status-badge.Accepted {
            background: linear-gradient(135deg, #27ae60 0%, #2ecc71 100%);
            color: white;
        }
        
        .status-badge.Rejected {
            background: linear-gradient(135deg, #c0392b 0%, #e74c3c 100%);
            color: white;
        }
        
        .status-badge.Completed {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            color: white;
        }
        
        .info-row {
            display: flex;
            align-items: center;
            margin: 15px 0;
            font-size: 1.1rem;
        }
        
        .info-row i {
            font-size: 1.3rem;
            color: #3498db;
            margin-right: 15px;
            width: 25px;
            text-align: center;
        }
        
        .info-label {
            font-weight: 600;
            color: #34495e;
            margin-right: 10px;
        }
        
        .info-value {
            color: #7f8c8d;
        }
        
        .package-badge {
            background: linear-gradient(135deg, #9b59b6 0%, #8e44ad 100%);
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            display: inline-block;
            margin-left: 10px;
        }
        
        .caretaker-info {
            background: linear-gradient(135deg, #fff5f5 0%, #ffe8e8 100%);
            border-radius: 15px;
            padding: 20px;
            margin-top: 20px;
        }
        
        .caretaker-info h4 {
            color: #e74c3c;
            font-weight: 700;
            margin-bottom: 15px;
        }
        
        .section-header {
            font-size: 1.5rem;
            font-weight: 700;
            color: #2c3e50;
            margin: 30px 0 20px 0;
            padding-bottom: 10px;
            border-bottom: 3px solid #3498db;
        }
        
        .dates-container {
            background: linear-gradient(135deg, #e8f4f8 0%, #d4e9f5 100%);
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 30px;
        }
        
        .dates-list {
            font-size: 1.1rem;
            line-height: 2;
            color: #2c3e50;
        }
        
        .update-item {
            background: white;
            border-left: 6px solid #3498db;
            border-radius: 10px;
            padding: 20px;
            margin-bottom: 20px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.08);
            transition: all 0.3s ease;
        }
        
        .update-item:hover {
            box-shadow: 0 6px 20px rgba(52, 152, 219, 0.3);
            transform: translateX(5px);
        }
        
        .update-date {
            font-size: 1.2rem;
            font-weight: 700;
            color: #2c3e50;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
        }
        
        .update-date i {
            color: #3498db;
            margin-right: 10px;
        }
        
        .update-time {
            background: linear-gradient(135deg, #3498db 0%, #2980b9 100%);
            color: white;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 0.9rem;
            font-weight: 600;
            display: inline-block;
            margin-left: 10px;
        }
        
        .update-status {
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            font-weight: 600;
            font-size: 0.9rem;
            margin: 10px 0;
        }
        
        .update-status.Pending {
            background: #f39c12;
            color: white;
        }
        
        .update-status.Completed {
            background: #27ae60;
            color: white;
        }
        
        .update-status.Cancelled {
            background: #c0392b;
            color: white;
        }
        
        .update-notes {
            color: #7f8c8d;
            font-size: 1rem;
            line-height: 1.6;
            margin-top: 10px;
            padding: 10px;
            background: #f8f9fa;
            border-radius: 8px;
        }
        
        .no-updates {
            text-align: center;
            padding: 40px;
            color: #95a5a6;
            font-size: 1.1rem;
        }
        
        @media (max-width: 768px) {
            .page-header h2 {
                font-size: 2rem;
            }
            
            .service-title {
                font-size: 1.5rem;
            }
            
            .booking-card {
                padding: 20px;
            }
            
            .info-row {
                font-size: 1rem;
            }
        }
    </style>

    <div class="booking-container">
        <!-- Page Header -->
        <div class="page-header">
            <h2><i class="fas fa-clipboard-list"></i> Booking Details</h2>
        </div>

        <!-- Main Booking Card -->
        <div class="booking-card">
            <div class="booking-summary">
                <div class="service-title">
                    <i class="fas fa-paw"></i>
                    <asp:Label ID="lblServiceName" runat="server"></asp:Label>
                    <asp:Label ID="lblPackageType" runat="server" CssClass="package-badge" Visible="false"></asp:Label>
                </div>
                
                <div>
                    <asp:Label ID="lblStatus" runat="server" CssClass="status-badge"></asp:Label>
                </div>
            </div>

            <div class="info-row">
                <i class="fas fa-rupee-sign"></i>
                <span class="info-label">Total Payment:</span>
                <span class="info-value">
                    <asp:Label ID="lblTotalPayment" runat="server"></asp:Label>
                </span>
            </div>

            <div class="info-row">
                <i class="fas fa-calendar-check"></i>
                <span class="info-label">Booking Date:</span>
                <span class="info-value">
                    <asp:Label ID="lblDateCreated" runat="server"></asp:Label>
                </span>
            </div>

            <!-- Caretaker Information -->
            <div class="caretaker-info">
                <h4><i class="fas fa-user-nurse"></i> Caretaker Information</h4>
                
                <div class="info-row">
                    <i class="fas fa-user"></i>
                    <span class="info-label">Name:</span>
                    <span class="info-value">
                        <asp:Label ID="lblCaretakerName" runat="server"></asp:Label>
                    </span>
                </div>

                <div class="info-row">
                    <i class="fas fa-phone"></i>
                    <span class="info-label">Mobile:</span>
                    <span class="info-value">
                        <asp:Label ID="lblCaretakerMobile" runat="server"></asp:Label>
                    </span>
                </div>

                <div class="info-row">
                    <i class="fas fa-star"></i>
                    <span class="info-label">Rating:</span>
                    <span class="info-value">
                        <asp:Label ID="lblCaretakerRating" runat="server"></asp:Label>
                    </span>
                </div>
            </div>
        </div>

        <!-- Booked Dates Section -->
        <div class="booking-card">
            <h3 class="section-header">
                <i class="fas fa-calendar-days"></i> Booked Dates & Time Slots
            </h3>
            <div class="dates-container">
                <div class="dates-list">
                    <asp:Label ID="lblDates" runat="server"></asp:Label>
                </div>
            </div>
        </div>

        <!-- Daily Updates Section -->
        <div class="booking-card">
            <h3 class="section-header">
                <i class="fas fa-clock-rotate-left"></i> Daily Updates & Status
            </h3>
            
            <asp:Repeater ID="rptUpdates" runat="server">
                <ItemTemplate>
                    <div class="update-item">
                        <div class="update-date">
                            <i class="fas fa-calendar-day"></i>
                            <%# Eval("HireDate", "{0:dddd, dd MMMM yyyy}") %>
                            <span class="update-time"><%# Eval("HireTime") %></span>
                        </div>
                        
                        <div>
                            <span class="update-status <%# Eval("Status") %>">
                                <%# Eval("Status") %>
                            </span>
                        </div>
                        
                        <div class="update-notes">
                            <strong><i class="fas fa-sticky-note"></i> Notes:</strong><br />
                            <%# string.IsNullOrEmpty(Eval("Notes").ToString()) ? "No notes added yet." : Eval("Notes") %>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
            <div class="text-center mt-4">
    <asp:Button 
        ID="btnChat" 
        runat="server" 
        Text="💬 Chat with Caretaker"
        CssClass="btn btn-primary btn-lg"
        OnClick="btnChat_Click" />
</div>

            <asp:Panel ID="pnlNoUpdates" runat="server" Visible="false">
                <div class="no-updates">
                    <i class="fas fa-inbox fa-3x"></i>
                    <p>No updates available yet.</p>
                </div>
            </asp:Panel>
        </div>
    </div>
</asp:Content>