<%@ Page Title="" Language="C#" MasterPageFile="~/CareTaker/CareTakerMasterPage.master" AutoEventWireup="true" CodeFile="ChangePassword.aspx.cs" Inherits="CareTaker_ChangePassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    body {
        font-family: 'Inter', -apple-system, BlinkMacSystemFont, 'Segoe UI', sans-serif;
    }

    .password-container {
        min-height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 20px;
        position: relative;
        overflow: hidden;
    }

    .password-container::before {
        content: '';
        position: absolute;
        width: 500px;
        height: 500px;
        background: rgba(255, 255, 255, 0.1);
        border-radius: 50%;
        top: -250px;
        right: -250px;
        animation: float 20s infinite ease-in-out;
    }

    .password-container::after {
        content: '';
        position: absolute;
        width: 400px;
        height: 400px;
        background: rgba(255, 255, 255, 0.08);
        border-radius: 50%;
        bottom: -200px;
        left: -200px;
        animation: float 15s infinite ease-in-out reverse;
    }

    @keyframes float {
        0%, 100% { transform: translateY(0) translateX(0); }
        50% { transform: translateY(-30px) translateX(30px); }
    }

    .password-card {
        background: rgba(255, 255, 255, 0.95);
        backdrop-filter: blur(10px);
        border-radius: 24px;
        padding: 50px 45px;
        width: 100%;
        max-width: 480px;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
        position: relative;
        z-index: 1;
        animation: slideUp 0.6s ease-out;
    }

    @keyframes slideUp {
        from {
            opacity: 0;
            transform: translateY(30px);
        }
        to {
            opacity: 1;
            transform: translateY(0);
        }
    }

    .password-header {
        text-align: center;
        margin-bottom: 40px;
    }

    .lock-icon {
        width: 70px;
        height: 70px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        border-radius: 50%;
        display: flex;
        align-items: center;
        justify-content: center;
        margin: 0 auto 20px;
        box-shadow: 0 10px 25px rgba(102, 126, 234, 0.4);
    }

    .lock-icon svg {
        width: 32px;
        height: 32px;
        stroke: white;
        stroke-width: 2;
        fill: none;
    }

    .password-header h2 {
        color: #1a202c;
        font-size: 28px;
        font-weight: 700;
        margin-bottom: 8px;
    }

    .password-header p {
        color: #718096;
        font-size: 15px;
        font-weight: 400;
    }

    .form-group {
        margin-bottom: 24px;
        position: relative;
    }

    .form-group label {
        display: block;
        margin-bottom: 10px;
        color: #2d3748;
        font-size: 14px;
        font-weight: 600;
        letter-spacing: 0.3px;
    }

    .input-wrapper {
        position: relative;
    }

    .form-group input[type="password"] {
        width: 100%;
        padding: 14px 16px 14px 44px;
        border: 2px solid #e2e8f0;
        border-radius: 12px;
        font-size: 15px;
        transition: all 0.3s ease;
        background: #f7fafc;
        color: #2d3748;
        font-family: inherit;
    }

    .form-group input[type="password"]:focus {
        outline: none;
        border-color: #667eea;
        background: white;
        box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
    }

    .input-icon {
        position: absolute;
        left: 14px;
        top: 50%;
        transform: translateY(-50%);
        width: 20px;
        height: 20px;
        stroke: #a0aec0;
        pointer-events: none;
    }

    .btn-change-password {
        width: 100%;
        padding: 16px;
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
        border: none;
        border-radius: 12px;
        font-size: 16px;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        margin-top: 10px;
        box-shadow: 0 4px 15px rgba(102, 126, 234, 0.4);
    }

    .btn-change-password:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(102, 126, 234, 0.5);
    }

    .btn-change-password:active {
        transform: translateY(0);
    }

    .message-box {
        padding: 14px 16px;
        border-radius: 10px;
        margin-bottom: 24px;
        font-size: 14px;
        font-weight: 500;
        display: flex;
        align-items: center;
        gap: 10px;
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

    .success {
        background: #d4edda;
        color: #155724;
        border: 1px solid #c3e6cb;
    }

    .error {
        background: #f8d7da;
        color: #721c24;
        border: 1px solid #f5c6cb;
    }

    .password-requirements {
        background: #edf2f7;
        border-radius: 10px;
        padding: 16px;
        margin-top: 20px;
        font-size: 13px;
        color: #4a5568;
    }

    .password-requirements h4 {
        font-size: 14px;
        font-weight: 600;
        margin-bottom: 8px;
        color: #2d3748;
    }

    .password-requirements ul {
        list-style: none;
        padding: 0;
    }

    .password-requirements li {
        padding: 4px 0;
        padding-left: 20px;
        position: relative;
    }

    .password-requirements li::before {
        content: '✓';
        position: absolute;
        left: 0;
        color: #667eea;
        font-weight: bold;
    }

    @media (max-width: 540px) {
        .password-card {
            padding: 40px 30px;
        }

        .password-header h2 {
            font-size: 24px;
        }
    }
</style>

<div class="password-container">
    <div class="password-card">
        <div class="password-header">
            <div class="lock-icon">
                <svg viewBox="0 0 24 24">
                    <rect x="5" y="11" width="14" height="10" rx="2" ry="2"></rect>
                    <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                </svg>
            </div>
            <h2>Change Password</h2>
            <p>Update your password to keep your account secure</p>
        </div>

        <asp:Label ID="lblMessage" runat="server" Text="" EnableViewState="false"></asp:Label>

        <asp:Panel ID="pnlChangePassword" runat="server">
            <div class="form-group">
                <label for="txtCurrentPassword">Current Password</label>
                <div class="input-wrapper">
                    <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">
                        <rect x="5" y="11" width="14" height="10" rx="2" ry="2"></rect>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                    </svg>
                    <asp:TextBox ID="txtCurrentPassword" runat="server" TextMode="Password" placeholder="Enter current password" />
                </div>
            </div>

            <div class="form-group">
                <label for="txtNewPassword">New Password</label>
                <div class="input-wrapper">
                    <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">
                        <rect x="5" y="11" width="14" height="10" rx="2" ry="2"></rect>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                    </svg>
                    <asp:TextBox ID="txtNewPassword" runat="server" TextMode="Password" placeholder="Enter new password" />
                </div>
            </div>

            <div class="form-group">
                <label for="txtConfirmPassword">Confirm New Password</label>
                <div class="input-wrapper">
                    <svg class="input-icon" viewBox="0 0 24 24" fill="none" stroke="currentColor">
                        <path d="M9 11l3 3L22 4"></path>
                        <path d="M21 12v7a2 2 0 0 1-2 2H5a2 2 0 0 1-2-2V5a2 2 0 0 1 2-2h11"></path>
                    </svg>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" placeholder="Confirm new password" />
                </div>
            </div>

            <asp:Button ID="btnChangePassword" runat="server" Text="Update Password" CssClass="btn-change-password" OnClick="btnChangePassword_Click" />

          <%--  <div class="password-requirements">
                <h4>Password Requirements:</h4>
                <ul>
                    <li>At least 8 characters long</li>
                    <li>Contains uppercase and lowercase letters</li>
                    <li>Includes at least one number</li>
                    <li>Contains a special character</li>
                </ul>
            </div>--%>
        </asp:Panel>
    </div>
</div>

<script>
    // Apply appropriate styling to the message label based on content
    window.onload = function() {
        var lblMessage = document.getElementById('<%= lblMessage.ClientID %>');
        if (lblMessage && lblMessage.innerText.trim() !== '') {
            var messageText = lblMessage.innerText.toLowerCase();
            if (messageText.includes('success') || messageText.includes('changed')) {
                lblMessage.className = 'message-box success';
            } else {
                lblMessage.className = 'message-box error';
            }
        }
    };
</script>
</asp:Content>