<%@ Page Title="" Language="C#" MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" CodeFile="CaretakerForgotPasswprd.aspx.cs" Inherits="CaretakerForgotPasswprd" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
  <style>
    /* Caretaker Forgot Password Container */
    .caretaker-forgot-container {
      max-width: 580px;
      margin: 60px auto;
      animation: slideUp 0.6s ease;
    }

    @keyframes slideUp {
      from {
        opacity: 0;
        transform: translateY(40px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    /* Card Styling with Premium Look */
    .caretaker-forgot-card {
      background: white;
      border-radius: 35px;
      padding: 55px 50px;
      box-shadow: 0 30px 80px rgba(245, 87, 108, 0.3);
      position: relative;
      overflow: hidden;
      border: 1px solid rgba(245, 87, 108, 0.15);
    }

    /* Gradient Border Top */
    .caretaker-forgot-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 7px;
      background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
    }

    /* Decorative Background Elements */
    .caretaker-forgot-card::after {
      content: '';
      position: absolute;
      top: -50px;
      right: -50px;
      width: 200px;
      height: 200px;
      background: linear-gradient(135deg, rgba(240, 147, 251, 0.1) 0%, rgba(245, 87, 108, 0.1) 100%);
      border-radius: 50%;
      z-index: 0;
    }

    .card-content {
      position: relative;
      z-index: 1;
    }

    /* Icon Section with Caretaker Theme */
    .caretaker-icon {
      text-align: center;
      margin-bottom: 35px;
      animation: bounce 2s ease-in-out infinite;
    }

    .caretaker-icon .icon-circle {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 110px;
      height: 110px;
      background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
      border-radius: 50%;
      font-size: 55px;
      box-shadow: 0 20px 50px rgba(245, 87, 108, 0.5);
      margin-bottom: 15px;
      position: relative;
    }

    .caretaker-icon .icon-circle::before {
      content: '';
      position: absolute;
      inset: -3px;
      border-radius: 50%;
      background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
      z-index: -1;
      opacity: 0.3;
      animation: pulse 2s ease-in-out infinite;
    }

    @keyframes bounce {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-12px); }
    }

    @keyframes pulse {
      0%, 100% { transform: scale(1); opacity: 0.3; }
      50% { transform: scale(1.1); opacity: 0.5; }
    }

    /* Badge */
    .caretaker-badge {
      display: inline-block;
      background: linear-gradient(135deg, rgba(240, 147, 251, 0.15) 0%, rgba(245, 87, 108, 0.15) 100%);
      color: #f5576c;
      padding: 8px 20px;
      border-radius: 25px;
      font-size: 13px;
      font-weight: 700;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      border: 2px solid rgba(245, 87, 108, 0.2);
    }

    /* Header */
    .caretaker-header {
      text-align: center;
      margin-bottom: 40px;
    }

    .caretaker-header h1 {
      font-size: 34px;
      font-weight: 800;
      color: #2d3748;
      margin-bottom: 15px;
      background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .caretaker-header p {
      font-size: 16px;
      color: #718096;
      line-height: 1.7;
      max-width: 420px;
      margin: 0 auto;
    }

    /* Form Styling */
    .form-group {
      margin-bottom: 30px;
      position: relative;
    }

    .form-group label {
      display: block;
      font-size: 15px;
      font-weight: 700;
      color: #4a5568;
      margin-bottom: 12px;
      display: flex;
      align-items: center;
      gap: 8px;
      transition: all 0.3s ease;
    }

    .label-icon {
      font-size: 18px;
    }

    .input-wrapper {
      position: relative;
    }

    .input-icon {
      position: absolute;
      left: 20px;
      top: 50%;
      transform: translateY(-50%);
      font-size: 22px;
      color: #cbd5e0;
      transition: all 0.3s ease;
      z-index: 1;
    }

    .form-group input[type="text"],
    .form-group input[type="email"] {
      width: 100%;
      padding: 18px 22px 18px 58px;
      border: 2.5px solid #e2e8f0;
      border-radius: 18px;
      font-size: 16px;
      transition: all 0.3s ease;
      background: #f7fafc;
      color: #2d3748;
      font-family: 'Poppins', sans-serif;
      font-weight: 500;
    }

    .form-group input:focus {
      outline: none;
      border-color: #f5576c;
      background: white;
      box-shadow: 0 0 0 5px rgba(245, 87, 108, 0.12);
      transform: translateY(-2px);
    }

    .form-group input:focus ~ .input-icon {
      color: #f5576c;
      transform: translateY(-50%) scale(1.15);
    }

    .form-group input::placeholder {
      color: #cbd5e0;
      font-weight: 400;
    }

    /* Submit Button */
    .submit-btn {
      width: 100%;
      padding: 20px;
      background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
      color: white;
      border: none;
      border-radius: 18px;
      font-size: 18px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s ease;
      box-shadow: 0 12px 35px rgba(245, 87, 108, 0.45);
      position: relative;
      overflow: hidden;
      margin-top: 12px;
      text-transform: uppercase;
      letter-spacing: 0.5px;
    }

    .submit-btn::before {
      content: '';
      position: absolute;
      top: 50%;
      left: 50%;
      width: 0;
      height: 0;
      background: rgba(255, 255, 255, 0.3);
      border-radius: 50%;
      transform: translate(-50%, -50%);
      transition: width 0.6s ease, height 0.6s ease;
    }

    .submit-btn:hover::before {
      width: 450px;
      height: 450px;
    }

    .submit-btn:hover {
      transform: translateY(-4px);
      box-shadow: 0 18px 50px rgba(245, 87, 108, 0.65);
    }

    .submit-btn:active {
      transform: translateY(-2px);
    }

    /* Info Box with Caretaker Theme */
    .info-box {
      background: linear-gradient(135deg, rgba(240, 147, 251, 0.12) 0%, rgba(245, 87, 108, 0.12) 100%);
      border-left: 5px solid #f5576c;
      padding: 20px 22px;
      border-radius: 15px;
      margin-bottom: 32px;
      animation: fadeIn 0.8s ease 0.3s backwards;
      border: 1px solid rgba(245, 87, 108, 0.2);
    }

    @keyframes fadeIn {
      from { opacity: 0; }
      to { opacity: 1; }
    }

    .info-box p {
      font-size: 14px;
      color: #4a5568;
      margin: 0;
      display: flex;
      align-items: flex-start;
      gap: 12px;
      line-height: 1.6;
    }

    .info-box .icon {
      font-size: 20px;
      flex-shrink: 0;
      margin-top: 2px;
    }

    /* Help Text */
    .help-text {
      background: linear-gradient(135deg, rgba(102, 126, 234, 0.08) 0%, rgba(118, 75, 162, 0.08) 100%);
      padding: 18px 20px;
      border-radius: 15px;
      margin-top: 25px;
      border: 1px solid rgba(102, 126, 234, 0.15);
    }

    .help-text p {
      font-size: 14px;
      color: #4a5568;
      margin: 0;
      display: flex;
      align-items: center;
      gap: 10px;
    }

    .help-text .icon {
      font-size: 18px;
      color: #667eea;
    }

    /* Back to Login */
    .back-to-login {
      text-align: center;
      margin-top: 30px;
      padding-top: 30px;
      border-top: 2.5px solid #f7fafc;
    }

    .back-to-login a {
      color: #f5576c;
      text-decoration: none;
      font-weight: 700;
      font-size: 15px;
      display: inline-flex;
      align-items: center;
      gap: 10px;
      transition: all 0.3s ease;
      padding: 10px 20px;
      border-radius: 12px;
    }

    .back-to-login a:hover {
      gap: 14px;
      background: rgba(245, 87, 108, 0.08);
      color: #f093fb;
    }

    /* Success/Error Messages */
    .message-box {
      padding: 18px 22px;
      border-radius: 15px;
      margin-bottom: 28px;
      font-size: 15px;
      font-weight: 600;
      display: none;
      animation: slideDown 0.4s ease;
      border: 2px solid;
    }

    @keyframes slideDown {
      from {
        opacity: 0;
        transform: translateY(-20px);
      }
      to {
        opacity: 1;
        transform: translateY(0);
      }
    }

    .message-box.success {
      background: linear-gradient(135deg, rgba(72, 187, 120, 0.15) 0%, rgba(56, 161, 105, 0.15) 100%);
      color: #2f855a;
      border-color: #48bb78;
      display: block;
    }

    .message-box.error {
      background: linear-gradient(135deg, rgba(245, 101, 101, 0.15) 0%, rgba(229, 62, 62, 0.15) 100%);
      color: #c53030;
      border-color: #f56565;
      display: block;
    }

    .message-box::before {
      content: '✓';
      font-size: 18px;
      margin-right: 10px;
      font-weight: 900;
    }

    .message-box.error::before {
      content: '✕';
    }

    /* Loading State */
    .submit-btn.loading {
      pointer-events: none;
      opacity: 0.75;
    }

    .submit-btn.loading::after {
      content: '';
      position: absolute;
      width: 22px;
      height: 22px;
      border: 3px solid rgba(255,255,255,0.4);
      border-top-color: white;
      border-radius: 50%;
      animation: spin 0.7s linear infinite;
      right: 25px;
      top: 50%;
      transform: translateY(-50%);
    }

    @keyframes spin {
      to { transform: translateY(-50%) rotate(360deg); }
    }

    /* Security Features for Caretakers */
    .security-features {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 18px;
      margin-top: 35px;
      padding-top: 35px;
      border-top: 2.5px solid #f7fafc;
    }

    .security-item {
      display: flex;
      align-items: center;
      gap: 12px;
      font-size: 14px;
      color: #718096;
      padding: 12px;
      border-radius: 12px;
      transition: all 0.3s ease;
      background: #f7fafc;
    }

    .security-item:hover {
      background: rgba(245, 87, 108, 0.05);
      transform: translateX(5px);
    }

    .security-item .icon {
      font-size: 20px;
      color: #f5576c;
      flex-shrink: 0;
    }

    /* Validator Styling */
    .validator-text {
      color: #c53030;
      font-size: 14px;
      font-weight: 600;
      margin-top: 8px;
      display: block;
      animation: shake 0.3s ease;
    }

    @keyframes shake {
      0%, 100% { transform: translateX(0); }
      25% { transform: translateX(-5px); }
      75% { transform: translateX(5px); }
    }

    /* Responsive */
    @media (max-width: 768px) {
      .caretaker-forgot-container {
        margin: 30px auto;
      }

      .caretaker-forgot-card {
        padding: 45px 35px;
        border-radius: 28px;
      }

      .caretaker-header h1 {
        font-size: 28px;
      }

      .caretaker-header p {
        font-size: 15px;
      }

      .caretaker-icon .icon-circle {
        width: 95px;
        height: 95px;
        font-size: 48px;
      }

      .security-features {
        grid-template-columns: 1fr;
        gap: 15px;
      }
    }

    @media (max-width: 480px) {
      .caretaker-forgot-card {
        padding: 38px 28px;
      }

      .caretaker-header h1 {
        font-size: 25px;
      }

      .submit-btn {
        font-size: 16px;
        padding: 18px;
      }

      .form-group input {
        padding: 16px 20px 16px 54px;
      }
    }
  </style>

  <div class="caretaker-forgot-container">
    <div class="caretaker-forgot-card">
      <div class="card-content">
        <!-- Badge -->
        <div style="text-align: center; margin-bottom: 20px;">
          <span class="caretaker-badge">🐾 Caretaker Portal</span>
        </div>

        <!-- Icon -->
        <div class="caretaker-icon">
          <div class="icon-circle">🔐</div>
        </div>

        <!-- Header -->
        <div class="caretaker-header">
          <h1>Reset Your Password</h1>
          <p>As a valued caretaker, your account security is our priority. Enter your email to receive a secure reset link.</p>
        </div>

        <!-- Info Box -->
        <div class="info-box">
          <p>
            <span class="icon">💌</span>
            <span><strong>Quick Recovery:</strong> You'll receive a password reset link at your registered email address within 2-3 minutes.</span>
          </p>
        </div>

        <!-- Success/Error Messages -->
        <asp:Panel ID="pnlSuccess" runat="server" CssClass="message-box success" Visible="false">
          <asp:Label ID="lblSuccess" runat="server"></asp:Label>
        </asp:Panel>

        <asp:Panel ID="pnlError" runat="server" CssClass="message-box error" Visible="false">
          <asp:Label ID="lblError" runat="server"></asp:Label>
        </asp:Panel>

        <!-- Form -->
        <div class="form-group">
          <label for="txtEmail">
            <span class="label-icon">📧</span>
            <span>Email Address</span>
          </label>
          <div class="input-wrapper">
            <asp:TextBox 
              ID="txtEmail" 
              runat="server" 
              TextMode="Email"
              placeholder="Enter your registered caretaker email"
              CssClass="form-control">
            </asp:TextBox>
            <span class="input-icon">✉️</span>
          </div>
          <asp:RequiredFieldValidator 
            ID="rfvEmail" 
            runat="server" 
            ControlToValidate="txtEmail"
            ErrorMessage="⚠️ Email address is required"
            Display="Dynamic"
            CssClass="validator-text">
          </asp:RequiredFieldValidator>
          <asp:RegularExpressionValidator 
            ID="revEmail" 
            runat="server" 
            ControlToValidate="txtEmail"
            ErrorMessage="⚠️ Please enter a valid email format"
            ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$"
            Display="Dynamic"
            CssClass="validator-text">
          </asp:RegularExpressionValidator>
        </div>

        <!-- Help Text -->
        <div class="help-text">
          <p>
            <span class="icon">💡</span>
            <span>Make sure to check your spam folder if you don't see the email in your inbox.</span>
          </p>
        </div>

        <!-- Submit Button -->
        <asp:Button 
          ID="btnSubmit" 
          runat="server" 
          Text="Send Reset Link"
          CssClass="submit-btn"
           />

        <!-- Back to Login -->
        <div class="back-to-login">
          <a href="CaretakerLogin.aspx">← Back to Caretaker Login</a>
        </div>

        <!-- Security Features -->
        <div class="security-features">
          <div class="security-item">
            <span class="icon">🔒</span>
            <span><strong>Encrypted</strong> Process</span>
          </div>
          <div class="security-item">
            <span class="icon">⚡</span>
            <span><strong>Instant</strong> Recovery</span>
          </div>
          <div class="security-item">
            <span class="icon">🛡️</span>
            <span><strong>Protected</strong> Data</span>
          </div>
          <div class="security-item">
            <span class="icon">✓</span>
            <span><strong>Verified</strong> Email</span>
          </div>
        </div>
      </div>
    </div>
  </div>

  <script>
    // Add loading state to button on submit
    document.addEventListener('DOMContentLoaded', function() {
      const form = document.querySelector('form');
      const submitBtn = document.getElementById('<%= btnSubmit.ClientID %>');
      
      if (form && submitBtn) {
        form.addEventListener('submit', function(e) {
          if (Page_ClientValidate()) {
            submitBtn.classList.add('loading');
            submitBtn.value = 'Sending...';
          }
        });
      }

      // Auto-hide messages after 6 seconds
      const successPanel = document.getElementById('<%= pnlSuccess.ClientID %>');
      const errorPanel = document.getElementById('<%= pnlError.ClientID %>');
      
      if (successPanel && successPanel.style.display !== 'none') {
        setTimeout(function() {
          successPanel.style.transition = 'opacity 0.5s ease';
          successPanel.style.opacity = '0';
          setTimeout(function() {
            successPanel.style.display = 'none';
          }, 500);
        }, 6000);
      }

      if (errorPanel && errorPanel.style.display !== 'none') {
        setTimeout(function() {
          errorPanel.style.transition = 'opacity 0.5s ease';
          errorPanel.style.opacity = '0';
          setTimeout(function() {
            errorPanel.style.display = 'none';
          }, 500);
        }, 6000);
      }
    });
  </script>
</asp:Content>