<%@ Page Title="" Language="C#" MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" CodeFile="UserForgotPassword.aspx.cs" Inherits="UserForgotPassword" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
  <style>
    /* Forgot Password Container */
    .forgot-container {
      max-width: 550px;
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

    /* Card Styling */
    .forgot-card {
      background: white;
      border-radius: 30px;
      padding: 50px 45px;
      box-shadow: 0 25px 70px rgba(102, 126, 234, 0.25);
      position: relative;
      overflow: hidden;
      border: 1px solid rgba(102, 126, 234, 0.1);
    }

    .forgot-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 6px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
    }

    /* Icon Section */
    .forgot-icon {
      text-align: center;
      margin-bottom: 30px;
      animation: bounce 2s ease-in-out infinite;
    }

    .forgot-icon .icon-circle {
      display: inline-flex;
      align-items: center;
      justify-content: center;
      width: 100px;
      height: 100px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      border-radius: 50%;
      font-size: 50px;
      box-shadow: 0 15px 40px rgba(102, 126, 234, 0.4);
      margin-bottom: 10px;
    }

    @keyframes bounce {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }

    /* Header */
    .forgot-header {
      text-align: center;
      margin-bottom: 35px;
    }

    .forgot-header h1 {
      font-size: 32px;
      font-weight: 800;
      color: #2d3748;
      margin-bottom: 12px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .forgot-header p {
      font-size: 16px;
      color: #718096;
      line-height: 1.6;
      max-width: 400px;
      margin: 0 auto;
    }

    /* Form Styling */
    .form-group {
      margin-bottom: 28px;
      position: relative;
    }

    .form-group label {
      display: block;
      font-size: 15px;
      font-weight: 600;
      color: #4a5568;
      margin-bottom: 10px;
      transition: all 0.3s ease;
    }

    .input-wrapper {
      position: relative;
    }

    .input-icon {
      position: absolute;
      left: 18px;
      top: 50%;
      transform: translateY(-50%);
      font-size: 20px;
      color: #a0aec0;
      transition: all 0.3s ease;
      z-index: 1;
    }

    .form-group input[type="text"],
    .form-group input[type="email"] {
      width: 100%;
      padding: 16px 20px 16px 52px;
      border: 2px solid #e2e8f0;
      border-radius: 15px;
      font-size: 16px;
      transition: all 0.3s ease;
      background: #f7fafc;
      color: #2d3748;
      font-family: 'Poppins', sans-serif;
    }

    .form-group input:focus {
      outline: none;
      border-color: #667eea;
      background: white;
      box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
      transform: translateY(-2px);
    }

    .form-group input:focus ~ .input-icon {
      color: #667eea;
      transform: translateY(-50%) scale(1.1);
    }

    .form-group input::placeholder {
      color: #cbd5e0;
    }

    /* Submit Button */
    .submit-btn {
      width: 100%;
      padding: 18px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      color: white;
      border: none;
      border-radius: 15px;
      font-size: 18px;
      font-weight: 700;
      cursor: pointer;
      transition: all 0.3s ease;
      box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
      position: relative;
      overflow: hidden;
      margin-top: 10px;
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
      width: 400px;
      height: 400px;
    }

    .submit-btn:hover {
      transform: translateY(-3px);
      box-shadow: 0 15px 40px rgba(102, 126, 234, 0.6);
    }

    .submit-btn:active {
      transform: translateY(-1px);
    }

    /* Info Box */
    .info-box {
      background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
      border-left: 4px solid #667eea;
      padding: 18px 20px;
      border-radius: 12px;
      margin-bottom: 30px;
      animation: fadeIn 0.8s ease 0.3s backwards;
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
      align-items: center;
      gap: 10px;
    }

    .info-box .icon {
      font-size: 18px;
      color: #667eea;
    }

    /* Back to Login */
    .back-to-login {
      text-align: center;
      margin-top: 25px;
      padding-top: 25px;
      border-top: 2px solid #f7fafc;
    }

    .back-to-login a {
      color: #667eea;
      text-decoration: none;
      font-weight: 600;
      font-size: 15px;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      transition: all 0.3s ease;
    }

    .back-to-login a:hover {
      gap: 12px;
      color: #764ba2;
    }

    /* Success/Error Messages */
    .message-box {
      padding: 16px 20px;
      border-radius: 12px;
      margin-bottom: 25px;
      font-size: 15px;
      font-weight: 600;
      display: none;
      animation: slideDown 0.4s ease;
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
      border-left: 4px solid #48bb78;
      display: block;
    }

    .message-box.error {
      background: linear-gradient(135deg, rgba(245, 101, 101, 0.15) 0%, rgba(229, 62, 62, 0.15) 100%);
      color: #c53030;
      border-left: 4px solid #f56565;
      display: block;
    }

    /* Loading State */
    .submit-btn.loading {
      pointer-events: none;
      opacity: 0.7;
    }

    .submit-btn.loading::after {
      content: '';
      position: absolute;
      width: 20px;
      height: 20px;
      border: 3px solid rgba(255,255,255,0.3);
      border-top-color: white;
      border-radius: 50%;
      animation: spin 0.8s linear infinite;
      right: 20px;
      top: 50%;
      transform: translateY(-50%);
    }

    @keyframes spin {
      to { transform: translateY(-50%) rotate(360deg); }
    }

    /* Security Features */
    .security-features {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 15px;
      margin-top: 30px;
      padding-top: 30px;
      border-top: 2px solid #f7fafc;
    }

    .security-item {
      display: flex;
      align-items: center;
      gap: 10px;
      font-size: 13px;
      color: #718096;
    }

    .security-item .icon {
      font-size: 18px;
      color: #667eea;
    }

    /* Responsive */
    @media (max-width: 768px) {
      .forgot-container {
        margin: 30px auto;
      }

      .forgot-card {
        padding: 40px 30px;
        border-radius: 25px;
      }

      .forgot-header h1 {
        font-size: 28px;
      }

      .forgot-header p {
        font-size: 15px;
      }

      .forgot-icon .icon-circle {
        width: 85px;
        height: 85px;
        font-size: 42px;
      }

      .security-features {
        grid-template-columns: 1fr;
        gap: 12px;
      }
    }

    @media (max-width: 480px) {
      .forgot-card {
        padding: 35px 25px;
      }

      .forgot-header h1 {
        font-size: 24px;
      }

      .submit-btn {
        font-size: 16px;
        padding: 16px;
      }
    }
  </style>

  <div class="forgot-container">
    <div class="forgot-card">
      <!-- Icon -->
      <div class="forgot-icon">
        <div class="icon-circle">🔐</div>
      </div>

      <!-- Header -->
      <div class="forgot-header">
        <h1>Forgot Password?</h1>
        <p>No worries! Enter your email address and we'll send you a link to reset your password.</p>
      </div>

      <!-- Info Box -->
      <div class="info-box">
        <p>
          <span class="icon">💡</span>
          <span>You'll receive a password reset link within a few minutes.</span>
        </p>
      </div>

      <!-- Success/Error Messages (controlled by code-behind) -->
      <asp:Panel ID="pnlSuccess" runat="server" CssClass="message-box success" Visible="false">
        <asp:Label ID="lblSuccess" runat="server"></asp:Label>
      </asp:Panel>

      <asp:Panel ID="pnlError" runat="server" CssClass="message-box error" Visible="false">
        <asp:Label ID="lblError" runat="server"></asp:Label>
      </asp:Panel>

      <!-- Form -->
      <div class="form-group">
        <label for="txtEmail">Email Address</label>
        <div class="input-wrapper">
          <asp:TextBox 
            ID="txtEmail" 
            runat="server" 
            TextMode="Email"
            placeholder="Enter your registered email"
            CssClass="form-control">
          </asp:TextBox>
          <span class="input-icon">📧</span>
        </div>
        <asp:RequiredFieldValidator 
          ID="rfvEmail" 
          runat="server" 
          ControlToValidate="txtEmail"
          ErrorMessage="Email is required"
          Display="Dynamic"
          ForeColor="#c53030"
          Font-Size="14px"
          Font-Bold="true">
        </asp:RequiredFieldValidator>
        <asp:RegularExpressionValidator 
          ID="revEmail" 
          runat="server" 
          ControlToValidate="txtEmail"
          ErrorMessage="Please enter a valid email address"
          ValidationExpression="^\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*$"
          Display="Dynamic"
          ForeColor="#c53030"
          Font-Size="14px"
          Font-Bold="true">
        </asp:RegularExpressionValidator>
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
        <a href="Login.aspx">← Back to Login</a>
      </div>

      <!-- Security Features -->
      <div class="security-features">
        <div class="security-item">
          <span class="icon">🔒</span>
          <span>Secure Process</span>
        </div>
        <div class="security-item">
          <span class="icon">⚡</span>
          <span>Quick Recovery</span>
        </div>
        <div class="security-item">
          <span class="icon">🛡️</span>
          <span>Data Protected</span>
        </div>
        <div class="security-item">
          <span class="icon">✓</span>
          <span>Verified Email</span>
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

      // Auto-hide messages after 5 seconds
      const successPanel = document.getElementById('<%= pnlSuccess.ClientID %>');
      const errorPanel = document.getElementById('<%= pnlError.ClientID %>');
      
      if (successPanel && successPanel.style.display !== 'none') {
        setTimeout(function() {
          successPanel.style.transition = 'opacity 0.5s ease';
          successPanel.style.opacity = '0';
          setTimeout(function() {
            successPanel.style.display = 'none';
          }, 500);
        }, 5000);
      }

      if (errorPanel && errorPanel.style.display !== 'none') {
        setTimeout(function() {
          errorPanel.style.transition = 'opacity 0.5s ease';
          errorPanel.style.opacity = '0';
          setTimeout(function() {
            errorPanel.style.display = 'none';
          }, 500);
        }, 5000);
      }
    });
  </script>
</asp:Content>