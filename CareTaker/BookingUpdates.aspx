<%@ Page Language="C#" AutoEventWireup="true" CodeFile="BookingUpdates.aspx.cs"
    Inherits="CareTaker_BookingUpdates"
    MasterPageFile="~/CareTaker/CareTakerMasterPage.master" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800&display=swap" rel="stylesheet">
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

        .updates-wrapper {
            max-width: 900px;
            margin: 0 auto;
            animation: fadeInUp 0.6s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(30px);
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
            font-weight: 800;
            margin-bottom: 8px;
            text-shadow: 0 2px 10px rgba(0, 0, 0, 0.2);
        }

        .page-header p {
            font-size: 16px;
            opacity: 0.95;
        }

        .update-container {
            background: white;
            border-radius: 24px;
            padding: 40px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            position: relative;
            overflow: hidden;
        }

        .update-container::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 6px;
            background: linear-gradient(90deg, #667eea 0%, #764ba2 100%);
        }

        .section-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 2px solid #e5e7eb;
        }

        .section-icon {
            width: 40px;
            height: 40px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 12px;
            display: flex;
            align-items: center;
            justify-content: center;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .section-icon svg {
            width: 22px;
            height: 22px;
            stroke: white;
            fill: none;
            stroke-width: 2;
        }

        .section-header h2 {
            font-size: 24px;
            color: #1f2937;
            font-weight: 700;
        }

        .user-info-card {
            background: linear-gradient(135deg, #f9fafb 0%, #f3f4f6 100%);
            border: 2px solid #e5e7eb;
            border-radius: 16px;
            padding: 20px 24px;
            margin-bottom: 32px;
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .user-avatar {
            width: 60px;
            height: 60px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 24px;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .user-details {
            flex: 1;
        }

        .user-name {
            font-size: 18px;
            font-weight: 700;
            color: #1f2937;
            margin-bottom: 4px;
        }

        .user-meta {
            font-size: 14px;
            color: #6b7280;
        }

        .form-section {
            margin-bottom: 32px;
        }

        .field-group {
            margin-bottom: 24px;
        }

        .field-label {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            font-weight: 600;
            color: #374151;
            margin-bottom: 10px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .field-label svg {
            width: 16px;
            height: 16px;
            stroke: #667eea;
            fill: none;
            stroke-width: 2;
        }

        .dropdown-wrapper {
            position: relative;
        }

        select {
            width: 100%;
            padding: 14px 40px 14px 16px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 15px;
            font-family: inherit;
            color: #1f2937;
            background: #f9fafb;
            cursor: pointer;
            transition: all 0.3s ease;
            appearance: none;
        }

        select:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .dropdown-wrapper::after {
            content: '▼';
            position: absolute;
            right: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: #6b7280;
            font-size: 12px;
            pointer-events: none;
        }

        .dates-section h3 {
            display: flex;
            align-items: center;
            gap: 10px;
            font-size: 20px;
            font-weight: 700;
            color: #1f2937;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid #e5e7eb;
        }

        .dates-section h3::before {
            content: '📅';
            font-size: 24px;
        }

        .hire-date-row {
            background: white;
            border: 2px solid #e5e7eb;
            border-radius: 16px;
            padding: 24px;
            margin-bottom: 20px;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .hire-date-row::before {
            content: '';
            position: absolute;
            left: 0;
            top: 0;
            height: 100%;
            width: 5px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        }

        .hire-date-row:hover {
            border-color: #667eea;
            box-shadow: 0 8px 24px rgba(102, 126, 234, 0.15);
            transform: translateX(5px);
        }

        .date-header {
            display: flex;
            align-items: center;
            gap: 12px;
            margin-bottom: 20px;
            padding-bottom: 16px;
            border-bottom: 1px solid #e5e7eb;
        }

        .date-badge {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 8px 16px;
            border-radius: 10px;
            font-weight: 600;
            font-size: 15px;
            box-shadow: 0 4px 12px rgba(102, 126, 234, 0.3);
        }

        .date-number {
            font-size: 14px;
            color: #6b7280;
            font-weight: 500;
        }

        textarea {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            font-size: 15px;
            font-family: inherit;
            color: #1f2937;
            background: #f9fafb;
            resize: vertical;
            min-height: 100px;
            transition: all 0.3s ease;
        }

        textarea:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .action-buttons {
            display: flex;
            gap: 15px;
            margin-top: 32px;
            padding-top: 24px;
            border-top: 2px solid #e5e7eb;
        }

        .btn-save {
            flex: 1;
            padding: 16px 32px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border: none;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .btn-save:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.5);
        }

        .btn-save:active {
            transform: translateY(0);
        }

        .message {
            margin-top: 24px;
            padding: 16px 20px;
            border-radius: 12px;
            font-weight: 600;
            font-size: 15px;
            display: flex;
            align-items: center;
            gap: 12px;
            animation: slideDown 0.4s ease-out;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .message.success {
            background: #d1fae5;
            color: #065f46;
            border: 2px solid #a7f3d0;
        }

        .message.success::before {
            content: '✓';
            width: 24px;
            height: 24px;
            background: #10b981;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .message.error {
            background: #fee2e2;
            color: #991b1b;
            border: 2px solid #fecaca;
        }

        .message.error::before {
            content: '✕';
            width: 24px;
            height: 24px;
            background: #ef4444;
            color: white;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-weight: bold;
        }

        .status-indicator {
            display: inline-block;
            width: 10px;
            height: 10px;
            border-radius: 50%;
            margin-right: 8px;
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        .help-text {
            font-size: 13px;
            color: #6b7280;
            margin-top: 6px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .help-text::before {
            content: 'ℹ';
            display: flex;
            align-items: center;
            justify-content: center;
            width: 16px;
            height: 16px;
            background: #e5e7eb;
            border-radius: 50%;
            font-size: 12px;
            color: #6b7280;
        }

        @media (max-width: 768px) {
            .update-container {
                padding: 24px 20px;
            }

            .page-header h1 {
                font-size: 28px;
            }

            .user-info-card {
                flex-direction: column;
                text-align: center;
            }

            .action-buttons {
                flex-direction: column;
            }
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="updates-wrapper">
        <div class="page-header">
            <h1>Update Booking Status</h1>
            <p>Manage booking details and daily updates</p>
        </div>

        <div class="update-container">
            <div class="section-header">
                <div class="section-icon">
                    <svg viewBox="0 0 24 24">
                        <path d="M11 4H4a2 2 0 00-2 2v14a2 2 0 002 2h14a2 2 0 002-2v-7" stroke-linecap="round" stroke-linejoin="round"/>
                        <path d="M18.5 2.5a2.121 2.121 0 013 3L12 15l-4 1 1-4 9.5-9.5z" stroke-linecap="round" stroke-linejoin="round"/>
                    </svg>
                </div>
                <h2>Booking Information</h2>
            </div>

            <asp:Label ID="lblUserInfo" runat="server" Text=""></asp:Label>

            <div class="form-section">
                <div class="field-group">
                    <div class="field-label">
                        <svg viewBox="0 0 24 24">
                            <path d="M22 11.08V12a10 10 0 11-5.93-9.14" stroke-linecap="round" stroke-linejoin="round"/>
                            <polyline points="22 4 12 14.01 9 11.01" stroke-linecap="round" stroke-linejoin="round"/>
                        </svg>
                        Overall Booking Status
                    </div>
                    <div class="dropdown-wrapper">
                        <asp:DropDownList ID="ddlHireStatus" runat="server">
                            <asp:ListItem Value="Pending">⏳ Pending</asp:ListItem>
                            <asp:ListItem Value="Confirmed">✓ Confirmed</asp:ListItem>
                            <asp:ListItem Value="Completed">✓✓ Completed</asp:ListItem>
                            <asp:ListItem Value="Cancelled">✕ Cancelled</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="help-text">Select the current status of this booking</div>
                </div>
            </div>

            <div class="dates-section">
                <h3>Scheduled Dates</h3>
                <asp:Repeater ID="rptHireDates" runat="server" OnItemDataBound="rptHireDates_ItemDataBound">
                    <ItemTemplate>
                        <asp:HiddenField ID="hfDateId" runat="server" Value='<%# Eval("DateId") %>' />
                        <asp:HiddenField ID="hfDateStatus" runat="server" Value='<%# Eval("Status") %>' />
                        <div class="hire-date-row">
                            <div class="date-header">
                                <div class="date-badge">
                                    📅 <asp:Label ID="lblHireDate" runat="server" Text='<%# Eval("HireDate", "{0:dd MMM yyyy}") %>'></asp:Label>
                                </div>
                            </div>

                            <div class="field-group">
                                <div class="field-label">
                                    <svg viewBox="0 0 24 24">
                                        <circle cx="12" cy="12" r="10" stroke-linecap="round" stroke-linejoin="round"/>
                                        <polyline points="12 6 12 12 16 14" stroke-linecap="round" stroke-linejoin="round"/>
                                    </svg>
                                    Date Status
                                </div>
                                <div class="dropdown-wrapper">
                                    <asp:DropDownList ID="ddlDateStatus" runat="server">
                                        <asp:ListItem Value="Scheduled">📋 Scheduled</asp:ListItem>
                                        <asp:ListItem Value="Completed">✓ Completed</asp:ListItem>
                                        <asp:ListItem Value="Cancelled">✕ Cancelled</asp:ListItem>
                                    </asp:DropDownList>
                                </div>
                            </div>

                            <div class="field-group">
                                <div class="field-label">
                                    <svg viewBox="0 0 24 24">
                                        <path d="M14 2H6a2 2 0 00-2 2v16a2 2 0 002 2h12a2 2 0 002-2V8z" stroke-linecap="round" stroke-linejoin="round"/>
                                        <polyline points="14 2 14 8 20 8" stroke-linecap="round" stroke-linejoin="round"/>
                                        <line x1="16" y1="13" x2="8" y2="13" stroke-linecap="round" stroke-linejoin="round"/>
                                        <line x1="16" y1="17" x2="8" y2="17" stroke-linecap="round" stroke-linejoin="round"/>
                                    </svg>
                                    Daily Notes
                                </div>
                                <asp:TextBox ID="txtDateNotes" runat="server"
                                    Text='<%# Eval("Notes") %>' TextMode="MultiLine"
                                    placeholder="Add notes about this date's service (activities, pet behavior, special observations, etc.)"></asp:TextBox>
                                <div class="help-text">Provide detailed updates about the service for this date</div>
                            </div>
                        </div>
                    </ItemTemplate>
                </asp:Repeater>
            </div>

            <div class="action-buttons">
                <asp:Button ID="btnSave" runat="server" Text="💾 Save All Updates" CssClass="btn-save" OnClick="btnSave_Click" />
            </div>

            <asp:Label ID="lblMessage" runat="server" CssClass="message" Visible="false"></asp:Label>
        </div>
    </div>

    <script>
        // Apply success/error styling to message
        window.onload = function() {
            var lblMessage = document.getElementById('<%= lblMessage.ClientID %>');
            if (lblMessage && lblMessage.innerText.trim() !== '') {
                var messageText = lblMessage.innerText.toLowerCase();
                if (messageText.includes('success') || messageText.includes('saved') || messageText.includes('updated')) {
                    lblMessage.classList.add('success');
                } else {
                    lblMessage.classList.add('error');
                }
                lblMessage.style.display = 'flex';
            }
        };
    </script>
</asp:Content>