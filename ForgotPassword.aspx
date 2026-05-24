<%@ Page Title="" Language="C#" MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" CodeFile="ForgotPassword.aspx.cs" Inherits="ForgotPassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
  <style>
    /* Unified Forgot Password Container */
    .unified-forgot-container {
      max-width: 650px;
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

    /* Premium Card Design */
    .unified-forgot-card {
      background: white;
      border-radius: 35px;
      padding: 55px 50px;
      box-shadow: 0 30px 80px rgba(102, 126, 234, 0.25);
      position: relative;
      overflow: hidden;
      border: 1px solid rgba(102, 126, 234, 0.1);
    }

    /* Dynamic Gradient Border Top */
    .unified-forgot-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 7px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 75%, #f5576c 100%);
      background-size: 200% 100%;
      animation: gradientShift 3s ease infinite;
    }

    @keyframes gradientShift {
      0%, 100% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
    }

    /* Decorative Elements */
    .unified-forgot-card::after {
      content: '';
      position: absolute;
      top: -80px;
      right: -80px;
      width: 250px;
      height: 250px;
      background: linear-gradient(135deg, rgba(102, 126, 234, 0.08) 0%, rgba(245, 87, 108, 0.08) 100%);
      border-radius: 50%;
      z-index: 0;
    }

    .card-content {
      position: relative;
      z-index: 1;
    }

    /* Icon Section */
    .unified-icon {
      text-align: center;
      margin-bottom: 35px;
      animation: bounce 2s ease-in-out infinite;
    }

    .unified-icon .icon-circle {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 120px;
      height: 120px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f093fb 75%, #f5576c 100%);
      background-size: 200% 200%;
      border-radius: 50%;
      font-size: 60px;
      box-shadow: 0 20px 50px rgba(102, 126, 234, 0.4);
      margin-bottom: 15px;
      position: relative;
      animation: gradientRotate 4s ease infinite;
    }

    @keyframes gradientRotate {
      0%, 100% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
    }

    .unified-icon .icon-circle::before {
      content: '';
      position: absolute;
      inset: -4px;
      border-radius: 50%;
      background: linear-gradient(135deg, #667eea 0%, #f5576c 100%);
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
      50% { transform: scale(1.15); opacity: 0.5; }
    }

    /* Header */
    .unified-header {
      text-align: center;
      margin-bottom: 40px;
    }

    .unified-header h1 {
      font-size: 36px;
      font-weight: 800;
      color: #2d3748;
      margin-bottom: 15px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f5576c 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
      background-size: 200% 100%;
      animation: gradientText 3s ease infinite;
    }

    @keyframes gradientText {
      0%, 100% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
    }

    .unified-header p {
      font-size: 16px;
      color: #718096;
      line-height: 1.7;
      max-width: 480px;
      margin: 0 auto;
    }

    /* User Type Selector */
    .user-type-selector {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 15px;
      margin-bottom: 35px;
      padding: 8px;
      background: #f7fafc;
      border-radius: 20px;
      border: 2px solid #e2e8f0;
    }

    .user-type-option {
      padding: 18px 20px;
      border-radius: 15px;
      text-align: center;
      cursor: pointer;
      transition: all 0.3s ease;
      border: 2px solid transparent;
      background: white;
      position: relative;
      overflow: hidden;
    }

    .user-type-option::before {
      content: '';
      position: absolute;
      top: 0;
      left: -100%;
      width: 100%;
      height: 100%;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      transition: left 0.3s ease;
      z-index: 0;
      opacity: 0.1;
    }

    .user-type-option:hover::before {
      left: 0;
    }

    .user-type-option input[type="radio"] {
      display: none;
    }

    .user-type-option label {
      cursor: pointer;
      display: block;
      position: relative;
      z-index: 1;
    }

    .user-type-icon {
      font-size: 32px;
      margin-bottom: 8px;
      display: block;
      transition: transform 0.3s ease;
    }

    .user-type-text {
      font-size: 16px;
      font-weight: 700;
      color: #4a5568;
      transition: color 0.3s ease;
    }

    .user-type-option:hover {
      border-color: #667eea;
      transform: translateY(-3px);
      box-shadow: 0 10px 30px rgba(102, 126, 234, 0.2);
    }

    .user-type-option:hover .user-type-icon {
      transform: scale(1.15);
    }

    .user-type-option input[type="radio"]:checked + label {
      color: white;
    }

    .user-type-option input[type="radio"]:checked ~ .user-type-text {
      color: white;
    }

    .user-type-option input[type="radio"]:checked + label .user-type-icon {
      transform: scale(1.2);
      filter: drop-shadow(0 4px 8px rgba(0,0,0,0.2));
    }

    .user-type-option:has(input[type="radio"]:checked) {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      border-color: #667eea;
      box-shadow: 0 12px 35px rgba(102, 126, 234, 0.4);
    }

    .user-type-option:has(input[type="radio"]:checked)::before {
      display: none;
    }

    /* Info Box */
    .info-box {
      background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(245, 87, 108, 0.1) 100%);
      border-left: 5px solid #667eea;
      padding: 20px 22px;
      border-radius: 15px;
      margin-bottom: 32px;
      animation: fadeIn 0.8s ease 0.3s backwards;
      border: 1px solid rgba(102, 126, 234, 0.2);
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
      border-color: #667eea;
      background: white;
      box-shadow: 0 0 0 5px rgba(102, 126, 234, 0.12);
      transform: translateY(-2px);
    }

    .form-group input:focus ~ .input-icon {
      color: #667eea;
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
      background: linear-gradient(135deg, #667eea 0%, #764ba2 50%, #f5576c 100%);
      background-size: 200% 100%;
      color: white;
      border: none;
      border-radius: 18px;
      font-size: 18px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s ease;
      box-shadow: 0 12px 35px rgba(102, 126, 234, 0.45);
      position: relative;
      overflow: hidden;
      margin-top: 12px;
      text-transform: uppercase;
      letter-spacing: 0.5px;
      animation: buttonGradient 3s ease infinite;
    }

    @keyframes buttonGradient {
      0%, 100% { background-position: 0% 50%; }
      50% { background-position: 100% 50%; }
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
      width: 500px;
      height: 500px;
    }

    .submit-btn:hover {
      transform: translateY(-4px);
      box-shadow: 0 18px 50px rgba(102, 126, 234, 0.65);
    }

    .submit-btn:active {
      transform: translateY(-2px);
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
      animation: none;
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

    /* Back to Login Links */
    .back-to-login {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 15px;
      margin-top: 30px;
      padding-top: 30px;
      border-top: 2.5px solid #f7fafc;
    }

    .back-link {
      text-align: center;
      padding: 14px 20px;
      border-radius: 15px;
      background: #f7fafc;
      transition: all 0.3s ease;
      border: 2px solid transparent;
    }

    .back-link a {
      color: #667eea;
      text-decoration: none;
      font-weight: 700;
      font-size: 14px;
      display: flex;
      align-items: center;
      justify-content: center;
      gap: 8px;
      transition: all 0.3s ease;
    }

    .back-link:hover {
      background: white;
      border-color: #667eea;
      transform: translateY(-3px);
      box-shadow: 0 8px 20px rgba(102, 126, 234, 0.2);
    }

    .back-link:hover a {
      gap: 12px;
    }

    .back-link.caretaker a {
      color: #f5576c;
    }

    .back-link.caretaker:hover {
      border-color: #f5576c;
      box-shadow: 0 8px 20px rgba(245, 87, 108, 0.2);
    }

    /* Security Features */
    .security-features {
      display: grid;
      grid-template-columns: repeat(4, 1fr);
      gap: 15px;
      margin-top: 35px;
      padding-top: 35px;
      border-top: 2.5px solid #f7fafc;
    }

    .security-item {
      display: flex;
      flex-direction: column;
      align-items: center;
      gap: 8px;
      font-size: 13px;
      color: #718096;
      padding: 15px 10px;
      border-radius: 15px;
      transition: all 0.3s ease;
      background: #f7fafc;
      text-align: center;
    }

    .security-item:hover {
      background: linear-gradient(135deg, rgba(102, 126, 234, 0.08) 0%, rgba(245, 87, 108, 0.08) 100%);
      transform: translateY(-5px);
      box-shadow: 0 8px 20px rgba(102, 126, 234, 0.15);
    }

    .security-item .icon {
      font-size: 24px;
      background: linear-gradient(135deg, #667eea 0%, #f5576c 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .security-item strong {
      display: block;
      color: #4a5568;
      font-weight: 700;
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
      .unified-forgot-container {
        margin: 30px auto;
      }

      .unified-forgot-card {
        padding: 45px 35px;
        border-radius: 28px;
      }

      .unified-header h1 {
        font-size: 30px;
      }

      .unified-header p {
        font-size: 15px;
      }

      .unified-icon .icon-circle {
        width: 100px;
        height: 100px;
        font-size: 50px;
      }

      .security-features {
        grid-template-columns: repeat(2, 1fr);
        gap: 12px;
      }

      .back-to-login {
        grid-template-columns: 1fr;
        gap: 12px;
      }
    }

    @media (max-width: 480px) {
      .unified-forgot-card {
        padding: 38px 28px;
      }

      .unified-header h1 {
        font-size: 26px;
      }

      .submit-btn {
        font-size: 16px;
        padding: 18px;
      }

      .form-group input {
        padding: 16px 20px 16px 54px;
      }

      .user-type-selector {
        gap: 10px;
      }

      .user-type-option {
        padding: 14px 12px;
      }

      .user-type-icon {
        font-size: 28px;
      }

      .user-type-text {
        font-size: 14px;
      }

      .security-features {
        grid-template-columns: 1fr;
      }
    }
  </style>

  <div class="unified-forgot-container">
    <div class="unified-forgot-card">
      <div class="card-content">
        <!-- Icon -->
        <div class="unified-icon">
          <div class="icon-circle">🔐</div>
        </div>

        <!-- Header -->
        <div class="unified-header">
          <h1>Reset Your Password</h1>
          <p>Choose your account type and enter your email address to receive a secure password reset link.</p>
        </div>

        <!-- User Type Selector -->
        <div class="user-type-selector">
          <div class="user-type-option">
            <asp:RadioButton 
              ID="rbUser" 
              runat="server" 
              GroupName="UserType"
              Checked="true" />
            <label for="<%= rbUser.ClientID %>">
              <span class="user-type-icon">👤</span>
              <span class="user-type-text">Pet Owner</span>
            </label>
          </div>
          <div class="user-type-option">
            <asp:RadioButton 
              ID="rbCaretaker" 
              runat="server" 
              GroupName="UserType" />
            <label for="<%= rbCaretaker.ClientID %>">
              <span class="user-type-icon">🐾</span>
              <span class="user-type-text">Caretaker</span>
            </label>
          </div>
        </div>

        <!-- Info Box -->
       <%-- <div class="info-box">
          <p>
            <span class="icon">💌</span>
            <span><strong>Quick Recovery:</strong> You'll receive a password reset link at your registered email address within 2-3 minutes.</span>
          </p>
        </div>--%>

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
              placeholder="Enter your registered email address"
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

        <!-- Submit Button -->
        <asp:Button 
          ID="btnSubmit" 
          runat="server" 
          Text="Fetch Email"
          CssClass="submit-btn" OnClick="btnSubmit_Click"
          />

        <!-- Back to Login Links -->
        <div class="back-to-login">
          <div class="back-link user">
            <a href="Login.aspx">
              <span>←</span>
              <span>Pet Owner Login</span>
            </a>
          </div>
          <div class="back-link caretaker">
            <a href="Login.aspx">
              <span>←</span>
              <span>Caretaker Login</span>
            </a>
          </div>
        </div>

        <!-- Security Features -->
        <%--<div class="security-features">
          <div class="security-item">
            <span class="icon">🔒</span>
            <strong>Encrypted</strong>
            <span>Secure Process</span>
          </div>
          <div class="security-item">
            <span class="icon">⚡</span>
            <strong>Instant</strong>
            <span>Quick Recovery</span>
          </div>
          <div class="security-item">
            <span class="icon">🛡️</span>
            <strong>Protected</strong>
            <span>Your Data Safe</span>
          </div>
          <div class="security-item">
            <span class="icon">✓</span>
            <strong>Verified</strong>
            <span>Email Required</span>
          </div>--%>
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

      // Update placeholder text based on user type selection
      const rbUser = document.getElementById('<%= rbUser.ClientID %>');
      const rbCaretaker = document.getElementById('<%= rbCaretaker.ClientID %>');
      const emailInput = document.getElementById('<%= txtEmail.ClientID %>');

      function updatePlaceholder() {
        if (rbCaretaker.checked) {
          emailInput.placeholder = 'Enter your registered caretaker email';
        } else {
          emailInput.placeholder = 'Enter your registered email address';
        }
      }

      if (rbUser && rbCaretaker && emailInput) {
        rbUser.addEventListener('change', updatePlaceholder);
        rbCaretaker.addEventListener('change', updatePlaceholder);
      }
    });
  </script>
</asp:Content>