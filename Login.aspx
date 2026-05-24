<%@ Page Title="Login" Language="C#" MasterPageFile="~/HomeMasterPage.master"
    AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">

<!-- Animated Background Elements -->
<div class="login-particles">
  <div class="login-particle"></div>
  <div class="login-particle"></div>
  <div class="login-particle"></div>
  <div class="login-particle"></div>
</div>

<div class="login-wrapper">
  <!-- Decorative Shapes -->
  <div class="deco-shape shape-1"></div>
  <div class="deco-shape shape-2"></div>
  <div class="deco-shape shape-3"></div>

  <div class="login-container">
    <!-- Left Panel - Decorative -->
    <div class="login-panel-left">
      <div class="panel-content">
        <div class="welcome-icon">🐾</div>
        <h2 class="welcome-title">Welcome Back!</h2>
        <p class="welcome-text">Access your pet care dashboard and manage your services with ease</p>
        <div class="features-list">
          <div class="feature-item">
            <span class="feature-icon">✓</span>
            <span>Manage Bookings</span>
          </div>
          <div class="feature-item">
            <span class="feature-icon">✓</span>
            <span>Track Pet Care</span>
          </div>
          <div class="feature-item">
            <span class="feature-icon">✓</span>
            <span>Connect with Caretakers</span>
          </div>
        </div>
      </div>
      <div class="panel-paw">🐾</div>
    </div>

    <!-- Right Panel - Login Form -->
    <div class="login-panel-right">
      <div class="login-box">
        <div class="login-header">
          <div class="login-icon-circle">
            <span class="lock-icon">🔐</span>
          </div>
          <h3 class="login-title">Sign In</h3>
          <p class="login-subtitle">Enter your credentials to access your account</p>
        </div>

        <!-- Role Selection with Icons -->
        <div class="form-group">
          <label class="form-label">
            <span class="label-icon">👤</span>
            Select Your Role
          </label>
          <div class="role-selector">
            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select">
              <asp:ListItem Value="Admin">👑 Admin</asp:ListItem>
              <asp:ListItem Value="User">😊 User</asp:ListItem>
              <asp:ListItem Value="Caretaker">🐕 Caretaker</asp:ListItem>
            </asp:DropDownList>
          </div>
        </div>

        <!-- Email Field -->
        <div class="form-group">
          <label class="form-label">
            <span class="label-icon">✉️</span>
            Email Address
          </label>
          <div class="input-wrapper">
            <span class="input-icon">📧</span>
            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control"
                         placeholder="your.email@example.com"></asp:TextBox>
          </div>
        </div>

        <!-- Password Field -->
        <div class="form-group">
          <label class="form-label">
            <span class="label-icon">🔒</span>
            Password
          </label>
          <div class="input-wrapper">
            <span class="input-icon">🔑</span>
            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control"
                         TextMode="Password" placeholder="Enter your password"></asp:TextBox>
          </div>
        </div>

        <!-- Error Message -->
        <asp:Label ID="lblMessage" runat="server" CssClass="error-message"></asp:Label>

        <!-- Remember Me & Forgot Password -->
        <div class="form-options">
          <label class="remember-me">
            <input type="checkbox" />
            <span>Remember me</span>
          </label>
          <a href="ForgotPassword.aspx" class="forgot-password">Forgot Password?</a>
        </div>

        <!-- Login Button -->
        <asp:Button ID="btnLogin" runat="server" Text="Sign In" 
                    CssClass="btn-login" OnClick="btnLogin_Click"/>

        <!-- Register Link -->
        <div class="register-link">
          Don't have an account? 
          <a href="UserRegistration.aspx">Create Account</a>
        </div>
      </div>
    </div>
  </div>
</div>

<style>

/* ========== BACKGROUND ========== */
.login-wrapper {
  min-height: 100vh;
  display: flex;
  align-items: center;
  justify-content: center;
  padding: 60px 20px;
  position: relative;
  z-index: 1;
  background: linear-gradient(135deg, #FFF8E1 0%, #FFF1C1 100%);
}

/* ========== DECORATIVE SHAPES ========== */
.deco-shape {
  position: absolute;
  border-radius: 50%;
  opacity: 0.08;
}

.shape-1 {
  width: 500px;
  height: 500px;
  background: linear-gradient(135deg, #FFDB58, #FFB347);
  top: -250px;
  right: -250px;
}

.shape-2 {
  width: 350px;
  height: 350px;
  background: linear-gradient(135deg, #FF6F61, #FFDB58);
  bottom: -175px;
  left: -175px;
}

.shape-3 {
  width: 250px;
  height: 250px;
  background: linear-gradient(135deg, #FFD700, #FF8C42);
  top: 50%;
  left: 10%;
}

/* ========== MAIN CONTAINER ========== */
.login-container {
  display: flex;
  max-width: 1100px;
  width: 100%;
  background: #ffffff;
  border-radius: 30px;
  box-shadow: 0 25px 70px rgba(255, 219, 88, 0.25);
  overflow: hidden;
}

/* ========== LEFT PANEL ========== */
.login-panel-left {
  flex: 1;
  background: linear-gradient(135deg, #FFDB58 0%, #FFB347 100%);
  padding: 60px 50px;
  color: #5A3E1B;
  display: flex;
  flex-direction: column;
  justify-content: center;
  position: relative;
}

.welcome-title {
  font-size: 38px;
  font-weight: 800;
  margin-bottom: 15px;
}

.welcome-text {
  font-size: 16px;
  margin-bottom: 35px;
}

.feature-item {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 15px;
  font-weight: 600;
  padding: 10px 15px;
  background: rgba(255,255,255,0.3);
  border-radius: 12px;
  margin-bottom: 10px;
}

.feature-icon {
  background: white;
  color: #FF8C42;
  width: 25px;
  height: 25px;
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-weight: bold;
}

/* ========== RIGHT PANEL ========== */
.login-panel-right {
  flex: 1;
  padding: 60px 50px;
  display: flex;
  align-items: center;
  justify-content: center;
}

.login-box {
  width: 100%;
  max-width: 450px;
}

/* ========== HEADER ========== */
.login-header {
  text-align: center;
  margin-bottom: 35px;
}

.login-icon-circle {
  width: 85px;
  height: 85px;
  margin: 0 auto 20px;
  background: linear-gradient(135deg, #FFDB58 0%, #FFB347 100%);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  box-shadow: 0 10px 30px rgba(255, 219, 88, 0.4);
}

.login-title {
  font-size: 30px;
  font-weight: 800;
  color: #8B5E3C;
  margin-bottom: 5px;
}

.login-subtitle {
  color: #6B4F3A;
  font-size: 14px;
}

/* ========== FORM ELEMENTS ========== */
.form-label {
  font-size: 14px;
  font-weight: 700;
  color: #5A3E1B;
  margin-bottom: 8px;
  display: block;
}

.form-select,
.form-control {
  width: 100%;
  padding: 14px 18px;
  border: 2px solid #F1E2B3;
  border-radius: 15px;
  font-size: 14px;
  transition: 0.3s;
}

.form-select:focus,
.form-control:focus {
  border-color: #FFDB58;
  box-shadow: 0 0 0 4px rgba(255, 219, 88, 0.2);
  outline: none;
}

/* ========== ERROR MESSAGE ========== */
.error-message {
  padding: 10px;
  background: rgba(255, 111, 97, 0.15);
  border-left: 4px solid #FF6F61;
  border-radius: 10px;
  color: #C0392B;
  margin-bottom: 15px;
}

/* ========== OPTIONS ========== */
.form-options {
  display: flex;
  justify-content: space-between;
  margin-bottom: 20px;
  font-size: 14px;
}

.forgot-password {
  color: #FF8C42;
  text-decoration: none;
  font-weight: 600;
}

.forgot-password:hover {
  color: #E67E22;
}

/* ========== BUTTON ========== */
.btn-login {
  width: 100%;
  padding: 15px;
  background: linear-gradient(135deg, #FFDB58 0%, #FFB347 100%);
  border: none;
  border-radius: 15px;
  color: #5A3E1B;
  font-size: 16px;
  font-weight: 700;
  cursor: pointer;
  box-shadow: 0 10px 30px rgba(255, 219, 88, 0.4);
  transition: 0.3s;
}

.btn-login:hover {
  background: linear-gradient(135deg, #E6C200 0%, #FF8C42 100%);
  transform: translateY(-3px);
}

/* ========== REGISTER LINK ========== */
.register-link {
  text-align: center;
  margin-top: 20px;
  color: #6B4F3A;
}

.register-link a {
  color: #FF8C42;
  font-weight: 600;
  text-decoration: none;
}

.register-link a:hover {
  color: #E67E22;
}

/* ========== RESPONSIVE ========== */
@media (max-width: 992px) {
  .login-panel-left {
    display: none;
  }
}

@media (max-width: 768px) {
  .login-container {
    border-radius: 20px;
  }

  .login-panel-right {
    padding: 40px 25px;
  }
}

</style>

<script>
window.onload = function() {
  // Add animation to inputs on interaction
  const inputs = document.querySelectorAll('.form-control, .form-select');
  
  inputs.forEach(input => {
    input.addEventListener('focus', function() {
      this.parentElement.style.transform = 'scale(1.02)';
    });
    
    input.addEventListener('blur', function() {
      this.parentElement.style.transform = 'scale(1)';
    });

    input.addEventListener('input', function() {
      if (this.value.length > 0) {
        this.style.borderColor = '#667eea';
      } else {
        this.style.borderColor = '#e2e8f0';
      }
    });
  });

  // Animate login button on click
  const loginBtn = document.querySelector('.btn-login');
  if (loginBtn) {
    loginBtn.addEventListener('click', function(e) {
      this.style.transform = 'scale(0.98)';
      setTimeout(() => {
        this.style.transform = 'scale(1)';
      }, 100);
    });
  }
};
</script>

</asp:Content>