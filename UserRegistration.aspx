<%@ Page Title="" Language="C#" MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" CodeFile="UserRegistration.aspx.cs" Inherits="UserRegistration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
  
  <!-- Floating Particles Background -->
  <div class="particles">
    <div class="particle"></div>
    <div class="particle"></div>
    <div class="particle"></div>
    <div class="particle"></div>
    <div class="particle"></div>
  </div>

  <div class="register-wrapper">
    <div class="register-container">
      <!-- Header Section with Icon -->
      <div class="register-header">
        <div class="icon-circle">
          <span class="user-icon">👤</span>
        </div>
        <h2>Create Your Account</h2>
        <p class="subtitle">Join our community of pet lovers</p>
      </div>

      <asp:Label ID="lblMessage" runat="server" CssClass="error-msg"></asp:Label>
      
      <!-- Form Fields with Icons -->
      <div class="form-group">
        <div class="input-icon">👤</div>
        <asp:TextBox ID="txtFullName" autocomplete="off" runat="server" CssClass="input-field" Placeholder="Full Name"></asp:TextBox>
      </div>
          <div class="form-group">
        <div class="input-icon">✉️</div>
        <asp:TextBox ID="txtEmail" autocomplete="off" runat="server" CssClass="input-field" Placeholder="Email Address" TextMode="Email"></asp:TextBox>
      </div>
        
        <asp:Button ID="btnSendOTP" runat="server" 
    Text="Send OTP" 
    CssClass="btn-submit" 
    OnClick="btnSendOTP_Click" />
        <!-- Send OTP Button -->
        <br />
<!-- OTP Textbox -->
<div class="form-group">
    <div class="input-icon">🔐</div>
    <asp:TextBox ID="txtOTP" autocomplete="off" runat="server" 
        CssClass="input-field" 
        Placeholder="Enter OTP"></asp:TextBox>
</div>



<!-- Verify OTP Button -->
<asp:Button ID="btnVerifyOTP" runat="server" 
    Text="Verify OTP" 
    CssClass="btn-submit" 
    OnClick="btnVerifyOTP_Click" />
    

      <div class="form-group">
        <div class="input-icon">📱</div>
        <asp:TextBox ID="txtPhone" autocomplete="off" runat="server" CssClass="input-field" Placeholder="Phone Number" MaxLength="10"></asp:TextBox>
      </div>

      <div class="form-group">
        <div class="input-icon">🔒</div>
        <asp:TextBox ID="txtPassword" runat="server" autocomplete="off" CssClass="input-field" TextMode="Password" Placeholder="Password"></asp:TextBox>
   

<asp:RegularExpressionValidator 
    ID="revPassword" 
    runat="server" 
    ControlToValidate="txtPassword"
    ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{6,}$"
    ErrorMessage="Password must be at least 6 characters long and include uppercase, lowercase, number, and special symbol."
    ForeColor="Red"
    Display="Dynamic">
</asp:RegularExpressionValidator>
          </div>

      <div class="form-group">
        <div class="input-icon">📍</div>
        <asp:TextBox ID="txtLocation" autocomplete="off" runat="server" CssClass="input-field" Placeholder="Your Location"></asp:TextBox>
      </div>

      <div class="form-group file-upload-wrapper">
        <div class="file-upload-label">
          <span class="upload-icon">📸</span>
          <span>Upload Profile Photo</span>
        </div>
        <asp:FileUpload ID="fuPhoto" runat="server" CssClass="input-field-file" />
      </div>

      <asp:Button ID="btnRegister" runat="server" CssClass="btn-submit" Text="Create Account" OnClick="btnRegister_Click" />
      
      <div class="login-link">
        Already have an account? <a href="Login.aspx">Sign In</a>
      </div>
    </div>

    <!-- Decorative Elements -->
    <div class="deco-circle deco-1"></div>
    <div class="deco-circle deco-2"></div>
    <div class="deco-circle deco-3"></div>
  </div>

<style>

/* Background */
.register-wrapper {
  position: relative;
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 40px 20px;
  background: linear-gradient(135deg, #FFF8E1 0%, #FFF1C1 100%);
  overflow: hidden;
}

/* Decorative Circles */
.deco-circle {
  position: absolute;
  border-radius: 50%;
  opacity: 0.08;
  pointer-events: none;
}

.deco-1 {
  width: 400px;
  height: 400px;
  background: linear-gradient(135deg, #FFDB58, #FFB347);
  top: -200px;
  right: -200px;
}

.deco-2 {
  width: 300px;
  height: 300px;
  background: linear-gradient(135deg, #FF6F61, #FFDB58);
  bottom: -150px;
  left: -150px;
}

.deco-3 {
  width: 200px;
  height: 200px;
  background: linear-gradient(135deg, #FFD700, #FF8C42);
  top: 50%;
  left: -100px;
}

/* Main Container */
.register-container {
  max-width: 480px;
  width: 100%;
  background: #ffffff;
  padding: 45px 40px;
  border-radius: 30px;
  box-shadow: 0 25px 60px rgba(255, 219, 88, 0.25);
  position: relative;
  z-index: 1;
}

/* Header */
.register-header {
  text-align: center;
  margin-bottom: 35px;
}

.icon-circle {
  width: 90px;
  height: 90px;
  margin: 0 auto 20px;
  background: linear-gradient(135deg, #FFDB58 0%, #FFB347 100%);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 10px 30px rgba(255, 219, 88, 0.5);
}

.user-icon {
  font-size: 40px;
}

.register-container h2 {
  font-size: 30px;
  color: #8B5E3C;
  font-weight: 700;
  margin-bottom: 10px;
}

.subtitle {
  color: #6B4F3A;
  font-size: 15px;
}

/* Form */
.form-group {
  position: relative;
  margin-bottom: 20px;
}

.input-icon {
  position: absolute;
  left: 18px;
  top: 50%;
  transform: translateY(-50%);
  font-size: 18px;
}

.input-field {
  width: 100%;
  padding: 15px 20px 15px 50px;
  border: 2px solid #F1E2B3;
  border-radius: 18px;
  font-size: 15px;
  outline: none;
  transition: all 0.3s ease;
}

.input-field:focus {
  border-color: #FFDB58;
  box-shadow: 0 0 0 4px rgba(255, 219, 88, 0.2);
}

.input-field::placeholder {
  color: #A08963;
}

/* File Upload */
.file-upload-label {
  display: flex;
  align-items: center;
  gap: 10px;
  padding: 15px;
  border: 2px dashed #FFDB58;
  border-radius: 18px;
  cursor: pointer;
  justify-content: center;
  font-weight: 600;
  color: #8B5E3C;
  background: rgba(255, 219, 88, 0.1);
  transition: 0.3s;
}

.file-upload-label:hover {
  background: rgba(255, 219, 88, 0.2);
}

/* Buttons */
.btn-submit {
  background: linear-gradient(135deg, #FFDB58 0%, #FFB347 100%);
  border: none;
  color: #5A3E1B;
  font-weight: 700;
  font-size: 17px;
  padding: 15px 0;
  width: 100%;
  border-radius: 20px;
  cursor: pointer;
  margin-top: 10px;
  box-shadow: 0 10px 30px rgba(255, 219, 88, 0.4);
  transition: all 0.3s ease;
}

.btn-submit:hover {
  background: linear-gradient(135deg, #E6C200 0%, #FF8C42 100%);
  transform: translateY(-3px);
  box-shadow: 0 15px 40px rgba(255, 219, 88, 0.6);
}

.btn-submit:active {
  transform: translateY(-1px);
}

/* Error */
.error-msg {
  padding: 10px;
  background: rgba(255, 111, 97, 0.15);
  border-left: 4px solid #FF6F61;
  border-radius: 10px;
  color: #C0392B;
  margin-bottom: 15px;
}

/* Login Link */
.login-link {
  text-align: center;
  margin-top: 20px;
  color: #6B4F3A;
}

.login-link a {
  color: #FF8C42;
  font-weight: 600;
  text-decoration: none;
}

.login-link a:hover {
  color: #E67E22;
}

/* Responsive */
@media (max-width: 768px) {
  .register-container {
    padding: 30px 25px;
  }

  .register-container h2 {
    font-size: 24px;
  }
}

</style>
  <script>
    // Add file name display when file is selected
    window.onload = function() {
      const fileInput = document.querySelector('.input-field-file');
      const fileLabel = document.querySelector('.file-upload-label span:last-child');
      
      if (fileInput && fileLabel) {
        fileInput.addEventListener('change', function(e) {
          if (this.files && this.files.length > 0) {
            fileLabel.textContent = this.files[0].name;
            fileLabel.parentElement.style.borderColor = '#667eea';
            fileLabel.parentElement.style.background = 'linear-gradient(135deg, rgba(102, 126, 234, 0.15), rgba(118, 75, 162, 0.15))';
          } else {
            fileLabel.textContent = 'Upload Profile Photo';
          }
        });
      }

      // Add input animation
      const inputs = document.querySelectorAll('.input-field');
      inputs.forEach(input => {
        input.addEventListener('input', function() {
          if (this.value.length > 0) {
            this.style.borderColor = '#667eea';
          } else {
            this.style.borderColor = '#e2e8f0';
          }
        });
      });
    };
  </script>
</asp:Content>