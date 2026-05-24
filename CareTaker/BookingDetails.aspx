<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/CareTaker/CareTakerMasterPage.master" CodeFile="BookingDetails.aspx.cs" Inherits="CareTaker_BookingDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            padding: 40px 20px;
        }

        .booking-container {
            max-width: 1200px;
            margin: 0 auto;
            animation: fadeIn 0.6s ease-out;
        }

        @keyframes fadeIn {
            from {
                opacity: 0;
                transform: translateY(20px);
            }

            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .page-header {
            text-align: center;
            margin-bottom: 40px;
            color: white;
        }

            .page-header h1 {
                font-size: 36px;
                font-weight: 700;
                margin-bottom: 8px;
                text-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            }

            .page-header p {
                font-size: 16px;
                opacity: 0.9;
            }

        .action-bar {
            display: flex;
            justify-content: center;
            gap: 15px;
            margin-bottom: 30px;
        }

        .btnApprove {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
            border: none;
            padding: 16px 40px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.4);
        }

            .btnApprove:hover {
                transform: translateY(-2px);
                box-shadow: 0 6px 20px rgba(16, 185, 129, 0.5);
            }

        .card {
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            overflow: hidden;
            margin-bottom: 30px;
        }

        .card-header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

            .card-header h2 {
                font-size: 28px;
                font-weight: 700;
            }

        .card-body {
            padding: 35px;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 20px;
            margin-bottom: 30px;
        }

        .info-item {
            display: flex;
            align-items: flex-start;
            gap: 15px;
        }

        .info-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 10px;
            display: flex;
            align-items: center;
            justify-content: center;
            flex-shrink: 0;
        }

            .info-icon svg {
                width: 20px;
                height: 20px;
                stroke: white;
                fill: none;
                stroke-width: 2;
            }

        .info-content {
            flex: 1;
        }

        .info-label {
            font-size: 13px;
            color: #6b7280;
            font-weight: 500;
            margin-bottom: 4px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .info-value {
            font-size: 16px;
            color: #1f2937;
            font-weight: 600;
        }

        .section {
            margin-top: 40px;
        }

        .section-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid #e5e7eb;
        }

        .section-icon {
            width: 32px;
            height: 32px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
        }

            .section-icon svg {
                width: 18px;
                height: 18px;
                stroke: white;
                fill: none;
                stroke-width: 2;
            }

        .section-header h3 {
            font-size: 20px;
            color: #1f2937;
            font-weight: 700;
        }

        .status {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

            .status::before {
                content: '';
                width: 8px;
                height: 8px;
                border-radius: 50%;
                background: currentColor;
                animation: pulse 2s infinite;
            }

        @keyframes pulse {
            0%, 100% {
                opacity: 1;
            }

            50% {
                opacity: 0.5;
            }
        }

        .Pending {
            background: #fef3c7;
            color: #92400e;
        }

        .Accepted {
            background: #d1fae5;
            color: #065f46;
        }

        .Completed {
            background: #dbeafe;
            color: #1e40af;
        }

        .Cancelled {
            background: #fee2e2;
            color: #991b1b;
        }

        .item-box {
            background: linear-gradient(135deg, #f9fafb 0%, #f3f4f6 100%);
            border: 1px solid #e5e7eb;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 15px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

            .item-box::before {
                content: '';
                position: absolute;
                left: 0;
                top: 0;
                height: 100%;
                width: 4px;
                background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            }

            .item-box:hover {
                transform: translateX(5px);
                box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
            }

        .item-row {
            display: flex;
            align-items: center;
            margin-bottom: 10px;
            font-size: 15px;
        }

            .item-row:last-child {
                margin-bottom: 0;
            }

            .item-row b {
                color: #6b7280;
                font-weight: 600;
                margin-right: 8px;
                min-width: 80px;
            }

        .date-time-box {
            background: white;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            padding: 16px 20px;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 15px;
            transition: all 0.3s ease;
        }

            .date-time-box:hover {
                border-color: #667eea;
                box-shadow: 0 4px 12px rgba(102, 126, 234, 0.1);
            }

        .date-badge {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 10px 16px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 15px;
            white-space: nowrap;
        }

        .time-badge {
            background: #f3f4f6;
            color: #1f2937;
            padding: 8px 16px;
            border-radius: 8px;
            font-weight: 600;
            font-size: 14px;
        }

        .pet-card {
            background: white;
            border: 2px solid #e5e7eb;
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 15px;
            display: grid;
            grid-template-columns: auto 1fr;
            gap: 20px;
            transition: all 0.3s ease;
        }

            .pet-card:hover {
                border-color: #667eea;
                box-shadow: 0 8px 24px rgba(102, 126, 234, 0.15);
                transform: translateY(-2px);
            }

        .pet-avatar {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
        }

        .pet-info {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .pet-name {
            font-size: 20px;
            font-weight: 700;
            color: #1f2937;
        }

        .pet-detail {
            font-size: 14px;
            color: #6b7280;
        }

            .pet-detail strong {
                color: #374151;
                font-weight: 600;
            }

        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #9ca3af;
        }

            .empty-state svg {
                width: 64px;
                height: 64px;
                margin-bottom: 16px;
                opacity: 0.5;
            }

        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
            gap: 20px;
            margin-top: 20px;
        }

        .summary-card {
            background: linear-gradient(135deg, #f9fafb 0%, #f3f4f6 100%);
            border-radius: 12px;
            padding: 20px;
            text-align: center;
            border: 1px solid #e5e7eb;
        }

        .summary-value {
            font-size: 28px;
            font-weight: 700;
            color: #667eea;
            margin-bottom: 8px;
        }

        .summary-label {
            font-size: 13px;
            color: #6b7280;
            font-weight: 500;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        @media (max-width: 768px) {
            .page-header h1 {
                font-size: 28px;
            }

            .card-body {
                padding: 20px;
            }

            .info-grid {
                grid-template-columns: 1fr;
            }

            .date-time-box {
                flex-direction: column;
                align-items: flex-start;
            }

            .pet-card {
                grid-template-columns: 1fr;
            }

            .pet-avatar {
                margin: 0 auto;
            }
        }
        /* Powerful Button Style */
.power-btn {
    font-size: 18px;
    font-weight: 600;
    padding: 12px 30px;
    border-radius: 40px;
    border: none;
    color: white;
    background: linear-gradient(135deg, #28a745, #20c997);
    box-shadow: 0 6px 15px rgba(0,0,0,0.25);
    transition: all 0.3s ease-in-out;
    text-transform: uppercase;
    letter-spacing: 1px;
}

/* Hover Effect */
.power-btn:hover {
    transform: translateY(-3px) scale(1.03);
    box-shadow: 0 10px 25px rgba(0,0,0,0.35);
    background: linear-gradient(135deg, #20c997, #28a745);
}

/* Chat Button Style */
.chat-btn {
    font-size: 18px;
    font-weight: 600;
    padding: 12px 30px;
    border-radius: 40px;
    border: none;
    color: white;
    background: linear-gradient(135deg, #007bff, #6610f2);
    box-shadow: 0 6px 15px rgba(0,0,0,0.25);
    transition: all 0.3s ease-in-out;
}

.chat-btn:hover {
    transform: translateY(-3px) scale(1.05);
    box-shadow: 0 10px 25px rgba(0,0,0,0.35);
}
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="booking-container">
      <%--  <div class="page-header">
            <h1>Booking Details</h1>
            <p>Complete overview of booking information</p>
        </div>--%>

        <div class="action-bar">
            <asp:Button ID="btnApprove" runat="server" Text="✓ Approve Request" CssClass="btnApprove" OnClick="btnApprove_Click" />
            <asp:Button ID="btnReject" runat="server" Text="✗ Reject Request" CssClass="btnReject" OnClick="btnReject_Click" Style="background: linear-gradient(135deg, #ef4444 0%, #b91c1c 100%); color: white; border: none; padding: 16px 40px; border-radius: 12px; font-size: 16px; font-weight: 600; cursor: pointer; box-shadow: 0 4px 15px rgba(239, 68, 68, 0.4);" />
        </div>

        <div class="card">
            <div class="card-header">
                <h2>Booking Information</h2>
                <asp:Label ID="lblStatus" runat="server" CssClass="status" />
            </div>

            <div class="card-body">
                <div class="info-grid">
                    <div class="info-item">
                        <div class="info-icon">
                            <svg viewBox="0 0 24 24">
                                <path d="M9 11l3 3L22 4" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <div class="info-content">
                            <div class="info-label">Booking ID</div>
                            <div class="info-value">
                                <asp:Label ID="lblHireId" runat="server" />
                            </div>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">
                            <svg viewBox="0 0 24 24">
                                <path d="M8 7V3m8 4V3m-9 8h10M5 21h14a2 2 0 002-2V7a2 2 0 00-2-2H5a2 2 0 00-2 2v12a2 2 0 002 2z" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <div class="info-content">
                            <div class="info-label">Booked On</div>
                            <div class="info-value">
                                <asp:Label ID="lblDateCreated" runat="server" />
                            </div>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">
                            <svg viewBox="0 0 24 24">
                                <circle cx="12" cy="12" r="10" stroke-linecap="round" stroke-linejoin="round" />
                                <path d="M12 6v6l4 2" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <div class="info-content">
                            <div class="info-label">Service</div>
                            <div class="info-value">
                                <asp:Label ID="lblServiceName" runat="server" />
                            </div>
                        </div>
                    </div>

                    <div class="info-item">
                        <div class="info-icon">
                            <svg viewBox="0 0 24 24">
                                <path d="M12 2v20M17 5H9.5a3.5 3.5 0 000 7h5a3.5 3.5 0 010 7H6" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <div class="info-content">
                            <div class="info-label">Total Amount</div>
                            <div class="info-value">
                                <asp:Label ID="lblTotalPayment" runat="server" />
                            </div>
                        </div>
                    </div>
                </div>

                <div class="section">
                    <div class="section-header">
                        <div class="section-icon">
                            <svg viewBox="0 0 24 24">
                                <path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2" stroke-linecap="round" stroke-linejoin="round" />
                                <circle cx="12" cy="7" r="4" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <h3>Customer Information</h3>
                    </div>
                    <div class="info-grid">
                        <div class="info-item">
                            <div class="info-icon">
                                <svg viewBox="0 0 24 24">
                                    <path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2" stroke-linecap="round" stroke-linejoin="round" />
                                    <circle cx="12" cy="7" r="4" />
                                </svg>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Name</div>
                                <div class="info-value">
                                    <asp:Label ID="lblUserName" runat="server" />
                                </div>
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="info-icon">
                                <svg viewBox="0 0 24 24">
                                    <path d="M22 16.92v3a2 2 0 01-2.18 2 19.79 19.79 0 01-8.63-3.07 19.5 19.5 0 01-6-6 19.79 19.79 0 01-3.07-8.67A2 2 0 014.11 2h3a2 2 0 012 1.72 12.84 12.84 0 00.7 2.81 2 2 0 01-.45 2.11L8.09 9.91a16 16 0 006 6l1.27-1.27a2 2 0 012.11-.45 12.84 12.84 0 002.81.7A2 2 0 0122 16.92z" stroke-linecap="round" stroke-linejoin="round" />
                                </svg>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Mobile</div>
                                <div class="info-value">
                                    <asp:Label ID="lblUserMobile" runat="server" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="section">
                    <div class="section-header">
                        <div class="section-icon">
                            <svg viewBox="0 0 24 24">
                                <path d="M17 21v-2a4 4 0 00-4-4H5a4 4 0 00-4 4v2" stroke-linecap="round" stroke-linejoin="round" />
                                <circle cx="9" cy="7" r="4" />
                                <path d="M23 21v-2a4 4 0 00-3-3.87m-4-12a4 4 0 010 7.75" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <h3>Caretaker Details</h3>
                    </div>
                    <div class="info-grid">
                        <div class="info-item">
                            <div class="info-icon">
                                <svg viewBox="0 0 24 24">
                                    <path d="M20 21v-2a4 4 0 00-4-4H8a4 4 0 00-4 4v2" stroke-linecap="round" stroke-linejoin="round" />
                                    <circle cx="12" cy="7" r="4" />
                                </svg>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Name</div>
                                <div class="info-value">
                                    <asp:Label ID="lblCaretakerName" runat="server" />
                                </div>
                            </div>
                        </div>
                        <div class="info-item">
                            <div class="info-icon">
                                <svg viewBox="0 0 24 24">
                                    <path d="M22 16.92v3a2 2 0 01-2.18 2 19.79 19.79 0 01-8.63-3.07 19.5 19.5 0 01-6-6 19.79 19.79 0 01-3.07-8.67A2 2 0 014.11 2h3a2 2 0 012 1.72 12.84 12.84 0 00.7 2.81 2 2 0 01-.45 2.11L8.09 9.91a16 16 0 006 6l1.27-1.27a2 2 0 012.11-.45 12.84 12.84 0 002.81.7A2 2 0 0122 16.92z" stroke-linecap="round" stroke-linejoin="round" />
                                </svg>
                            </div>
                            <div class="info-content">
                                <div class="info-label">Mobile</div>
                                <div class="info-value">
                                    <asp:Label ID="lblCaretakerMobile" runat="server" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>

                <div class="section">
                    <div class="section-header">
                        <div class="section-icon">
                            <svg viewBox="0 0 24 24">
                                <rect x="3" y="4" width="18" height="18" rx="2" ry="2" stroke-linecap="round" stroke-linejoin="round" />
                                <line x1="16" y1="2" x2="16" y2="6" stroke-linecap="round" stroke-linejoin="round" />
                                <line x1="8" y1="2" x2="8" y2="6" stroke-linecap="round" stroke-linejoin="round" />
                                <line x1="3" y1="10" x2="21" y2="10" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <h3>Selected Dates & Time Slots</h3>
                    </div>
                    <asp:Repeater ID="rptDates" runat="server">
                        <ItemTemplate>
                            <div class="date-time-box">
                                <div class="date-badge">
                                    📅 <%# Convert.ToDateTime(Eval("HireDate")).ToString("dd MMM yyyy") %>
                                </div>
                                <div class="time-badge">
                                    🕐 <%# Eval("HireTime") %>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <div class="section">
                    <div class="section-header">
                        <div class="section-icon">
                            <svg viewBox="0 0 24 24">
                                <path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z" stroke-linecap="round" stroke-linejoin="round" />
                                <polyline points="14 2 14 8 20 8" stroke-linecap="round" stroke-linejoin="round" />
                                <line x1="16" y1="13" x2="8" y2="13" stroke-linecap="round" stroke-linejoin="round" />
                                <line x1="16" y1="17" x2="8" y2="17" stroke-linecap="round" stroke-linejoin="round" />
                                <polyline points="10 9 9 9 8 9" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <h3>Daily Updates by Caretaker</h3>
                    </div>
                    <asp:Repeater ID="rptUpdates" runat="server">
                        <ItemTemplate>
                            <div class="item-box">
                                <div class="item-row">
                                    <b>📅 Date:</b> <%# Convert.ToDateTime(Eval("HireDate")).ToString("dd MMM yyyy") %>
                                </div>
                                <div class="item-row">
                                    <b>🕐 Time:</b> <%# Eval("HireTime") %>
                                </div>
                                <div class="item-row">
                                    <b>📊 Status:</b> <%# Eval("Status") %>
                                </div>
                                <div class="item-row">
                                    <b>📝 Notes:</b> <%# Eval("Notes") %>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                </div>

                <div class="section">
                    <div class="section-header">
                        <div class="section-icon">
                            <svg viewBox="0 0 24 24">
                                <circle cx="12" cy="8" r="7" stroke-linecap="round" stroke-linejoin="round" />
                                <polyline points="8.21 13.89 7 23 12 20 17 23 15.79 13.88" stroke-linecap="round" stroke-linejoin="round" />
                            </svg>
                        </div>
                        <h3>User's Pets</h3>
                    </div>
                    <asp:Repeater ID="rptPets" runat="server">
                        <ItemTemplate>
                            <div class="pet-card">
                                <div class="pet-avatar">🐾</div>
                                <div class="pet-info">
                                    <div class="pet-name"><%# Eval("Name") %></div>
                                    <div class="pet-detail"><strong>Breed:</strong> <%# Eval("Breed") %></div>
                                    <div class="pet-detail"><strong>Age:</strong> <%# Eval("Age") %> years</div>
                                </div>
                            </div>
                        </ItemTemplate>
                    </asp:Repeater>
                   <center>

<asp:LinkButton ID="btnPayNow" runat="server" CssClass="power-btn" OnClick="Button1_Click">
    <i class="fas fa-credit-card"></i> Update Details
</asp:LinkButton>

<br /><br />

<asp:Button ID="btnChat" runat="server"
    Text="💬 Chat with User"
    CssClass="chat-btn"
    OnClick="btnChat_Click" />

</center>
                </div>
            </div>
        </div>
    </div>

</asp:Content>
