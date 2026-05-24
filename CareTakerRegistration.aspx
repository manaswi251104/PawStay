<%@ Page Title="Caretaker Registration" Language="C#" 
MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" 
CodeFile="CareTakerRegistration.aspx.cs" Inherits="CareTakerRegistration" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">

<script src="https://cdn.jsdelivr.net/npm/sweetalert2@11"></script>

<!-- Animated Background -->
<div class="caretaker-particles">
  <div class="caretaker-particle"></div>
  <div class="caretaker-particle"></div>
  <div class="caretaker-particle"></div>
  <div class="caretaker-particle"></div>
</div>

<div class="caretaker-wrapper">
  <!-- Floating Decorative Elements -->
  <div class="floating-element elem-1">🐾</div>
  <div class="floating-element elem-2">❤️</div>
  <div class="floating-element elem-3">⭐</div>
  <div class="floating-element elem-4">🏆</div>

  <!-- Hero Section -->
 <%-- <div class="caretaker-hero">
    <div class="hero-icon-container">
      <div class="hero-icon">🐕</div>
      <div class="hero-ring ring-1"></div>
      <div class="hero-ring ring-2"></div>
      <div class="hero-ring ring-3"></div>
    </div>
    <h1 class="hero-title">Become a Caretaker</h1>
    <p class="hero-subtitle">Join our community of trusted pet care professionals</p>
  </div>--%>

  <div class="form-card">
    <div class="card-header">
      <div class="header-icon">🐾</div>
      <h2>Caretaker Registration</h2>
      <p class="header-subtitle">Fill in your details to get started</p>
    </div>

    <asp:Label ID="lblMsg" runat="server" CssClass="message"></asp:Label>

    <div class="form-container">
      <div class="form-group">
        <label class="form-label">
          <span class="label-icon">👤</span>
          Full Name
        </label>
        <div class="input-wrapper">
          <span class="input-icon">👤</span>
          <asp:TextBox ID="txtName" runat="server" CssClass="form-control" placeholder="Enter your full name"></asp:TextBox>
        </div>
      </div>
            <div class="form-group">
        <label class="form-label">
          <span class="label-icon">✉️</span>
          Email
        </label>
        <div class="input-wrapper">
          <span class="input-icon">📧</span>
          <asp:TextBox ID="txtEmail" autocomplete="off" runat="server" CssClass="form-control" placeholder="your.email@example.com"></asp:TextBox>
        </div>
      </div>
        
        <asp:Button ID="btnSendOTP" runat="server" 
    Text="Send OTP" 
    CssClass="btn-submit" CausesValidation="false" OnClick="btnSendOTP_Click"
   />
        <!-- Send OTP Button -->
        <br />
<!-- OTP Textbox -->
   <div class="form-group">
        <label class="form-label">
          <span class="label-icon">📱</span>
          Enter OTP To verify
        </label>
        <div class="input-wrapper">
          <span class="input-icon">📱</span>
          <asp:TextBox ID="txtOTP" runat="server" autocomplete="off" CssClass="form-control" placeholder="Enter otp number"></asp:TextBox>
        </div>
      </div>



<!-- Verify OTP Button -->
<asp:Button ID="btnVerifyOTP" runat="server" 
    Text="Verify OTP" 
    CssClass="btn-submit"   CausesValidation="false" OnClick="btnVerifyOTP_Click"
    />
    

      <div class="form-group">
        <label class="form-label">
          <span class="label-icon">📱</span>
          Mobile Number
        </label>
        <div class="input-wrapper">
          <span class="input-icon">📱</span>
          <asp:TextBox ID="txtMobile" autocomplete="off" runat="server" CssClass="form-control" placeholder="Enter mobile number"></asp:TextBox>
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">
          <span class="label-icon">📍</span>
          Address
        </label>
        <div class="input-wrapper">
          <span class="input-icon">🏠</span>
          <asp:TextBox ID="txtAddress" autocomplete="off" runat="server" CssClass="form-control" placeholder="Enter your address"></asp:TextBox>
        </div>
      </div>

      <div class="form-group">
        <label class="form-label">
          <span class="label-icon">🔒</span>
          Password
        </label>
        <div class="input-wrapper">
          <span class="input-icon">🔑</span>
          <asp:TextBox ID="txtpassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Create a password"></asp:TextBox>
        </div>
          <asp:RequiredFieldValidator 
    ID="rfvPassword" 
    runat="server" 
    ControlToValidate="txtpassword"
    ErrorMessage="Password is required."
    ForeColor="Red"
    Display="Dynamic">
</asp:RequiredFieldValidator>

<asp:RegularExpressionValidator 
    ID="revPassword" 
    runat="server" 
    ControlToValidate="txtpassword"
    ValidationExpression="^(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&]).{6,}$"
    ErrorMessage="Password must be at least 6 characters long and include uppercase, lowercase, number, and special symbol."
    ForeColor="Red"
    Display="Dynamic">
</asp:RegularExpressionValidator>
      </div>

      <div class="form-group">
        <label class="form-label">
          <span class="label-icon">💼</span>
          Experience
        </label>
        <div class="input-wrapper">
          <span class="input-icon">⭐</span>
          <asp:TextBox ID="txtexp" runat="server" CssClass="form-control" placeholder="Years of experience with pets"></asp:TextBox>
        </div>
      </div>

      <!-- File Upload Section -->
      <div class="file-upload-section">
        <h3 class="section-title">
          <span class="section-icon">📎</span>
          Upload Documents
        </h3>

        <div class="form-group">
          <label class="form-label">
            <span class="label-icon">📸</span>
            Profile Photo
          </label>
          <div class="file-upload-wrapper">
            <div class="file-upload-label" id="photoLabel">
              <span class="upload-icon">📸</span>
              <span class="upload-text">Choose Profile Photo</span>
            </div>
            <asp:FileUpload ID="fuPhoto" runat="server" CssClass="file-input" onchange="updateFileName(this, 'photoLabel')" />
          </div>
        </div>

        <div class="form-group">
          <label class="form-label">
            <span class="label-icon">🆔</span>
            ID Proof
          </label>
          <div class="file-upload-wrapper">
            <div class="file-upload-label" id="idLabel">
              <span class="upload-icon">🆔</span>
              <span class="upload-text">Choose ID Proof</span>
            </div>
            <asp:FileUpload ID="fuId" runat="server" CssClass="file-input" onchange="updateFileName(this, 'idLabel')" />
          </div>
        </div>

        <div class="form-group">
          <label class="form-label">
            <span class="label-icon">📜</span>
            Certificate
          </label>
          <div class="file-upload-wrapper">
            <div class="file-upload-label" id="certLabel">
              <span class="upload-icon">📜</span>
              <span class="upload-text">Choose Certificate</span>
            </div>
            <asp:FileUpload ID="fuCertificate" runat="server" CssClass="file-input" onchange="updateFileName(this, 'certLabel')" />
          </div>
        </div>
      </div>

      <asp:Button ID="btnSubmit" runat="server" Text="Register Caretaker" CssClass="btn-submit" OnClick="btnSubmit_Click" />

      <div class="login-link">
        Already registered? <a href="Login.aspx">Sign In</a>
      </div>
    </div>
  </div>
</div>

<style>
/* ========== BASE & ANIMATIONS ========== */
* {
  box-sizing: border-box;
}

/* Animated Background Particles */
.caretaker-particles {
  position: fixed;
  top: 0;
  left: 0;
  width: 100%;
  height: 100%;
  pointer-events: none;
  z-index: 0;
  overflow: hidden;
}

.caretaker-particle {
  position: absolute;
  background: rgba(102, 126, 234, 0.06);
  border-radius: 50%;
  animation: particleDrift 24s infinite ease-in-out;
}

.caretaker-particle:nth-child(1) {
  width: 140px;
  height: 140px;
  top: 10%;
  left: 5%;
  animation-delay: 0s;
}

.caretaker-particle:nth-child(2) {
  width: 100px;
  height: 100px;
  top: 65%;
  right: 8%;
  animation-delay: 5s;
}

.caretaker-particle:nth-child(3) {
  width: 120px;
  height: 120px;
  bottom: 15%;
  left: 10%;
  animation-delay: 10s;
}

.caretaker-particle:nth-child(4) {
  width: 95px;
  height: 95px;
  top: 40%;
  right: 15%;
  animation-delay: 15s;
}

@keyframes particleDrift {
  0%, 100% {
    transform: translate(0, 0) scale(1);
    opacity: 0.3;
  }
  33% {
    transform: translate(50px, -50px) scale(1.2);
    opacity: 0.5;
  }
  66% {
    transform: translate(-40px, 40px) scale(0.9);
    opacity: 0.4;
  }
}

/* Floating Elements */
.floating-element {
  position: fixed;
  font-size: 55px;
  opacity: 0.08;
  pointer-events: none;
  z-index: 0;
  animation: floatAround 20s infinite ease-in-out;
}

.elem-1 {
  top: 15%;
  left: 8%;
  animation-delay: 0s;
}

.elem-2 {
  top: 60%;
  right: 10%;
  animation-delay: 5s;
}

.elem-3 {
  bottom: 20%;
  left: 12%;
  animation-delay: 10s;
}

.elem-4 {
  top: 35%;
  right: 18%;
  animation-delay: 15s;
}

@keyframes floatAround {
  0%, 100% {
    transform: translate(0, 0) rotate(0deg);
  }
  25% {
    transform: translate(30px, -30px) rotate(90deg);
  }
  50% {
    transform: translate(60px, 20px) rotate(180deg);
  }
  75% {
    transform: translate(20px, 50px) rotate(270deg);
  }
}

/* ========== WRAPPER ========== */
.caretaker-wrapper {
  position: relative;
  z-index: 1;
  padding: 40px 20px 60px;
  max-width: 700px;
  margin: 0 auto;
}

/* ========== HERO SECTION ========== */
.caretaker-hero {
  text-align: center;
  margin-bottom: 50px;
  animation: heroFadeIn 0.8s ease;
}

@keyframes heroFadeIn {
  from {
    opacity: 0;
    transform: translateY(-30px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

.hero-icon-container {
  position: relative;
  width: 140px;
  height: 140px;
  margin: 0 auto 25px;
}

.hero-icon {
  width: 140px;
  height: 140px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  border-radius: 50%;
  display: flex;
  align-items: center;
  justify-content: center;
  font-size: 65px;
  box-shadow: 0 20px 50px rgba(102, 126, 234, 0.4);
  animation: iconPulse 3s ease-in-out infinite;
  position: relative;
  z-index: 2;
}

@keyframes iconPulse {
  0%, 100% { transform: scale(1); }
  50% { transform: scale(1.05); }
}

.hero-ring {
  position: absolute;
  border-radius: 50%;
  border: 3px solid rgba(102, 126, 234, 0.3);
  top: 50%;
  left: 50%;
  transform: translate(-50%, -50%);
  animation: ringPulse 2.5s ease-out infinite;
}

.ring-1 {
  width: 170px;
  height: 170px;
  animation-delay: 0s;
}

.ring-2 {
  width: 210px;
  height: 210px;
  animation-delay: 0.6s;
}

.ring-3 {
  width: 250px;
  height: 250px;
  animation-delay: 1.2s;
}

@keyframes ringPulse {
  0% {
    transform: translate(-50%, -50%) scale(1);
    opacity: 1;
  }
  100% {
    transform: translate(-50%, -50%) scale(1.5);
    opacity: 0;
  }
}

.hero-title {
  font-family: 'Fredoka One', cursive;
  font-size: 44px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: 12px;
  font-weight: 700;
}

.hero-subtitle {
  font-size: 18px;
  color: #718096;
  font-weight: 600;
}

/* ========== FORM CARD ========== */
.form-card {
  background: rgba(255, 255, 255, 0.98);
  backdrop-filter: blur(20px);
  padding: 50px 45px;
  border-radius: 30px;
  box-shadow: 0 25px 70px rgba(0, 0, 0, 0.15);
  border: 1px solid rgba(255, 255, 255, 0.5);
  position: relative;
  animation: cardSlideUp 0.8s ease;
}

@keyframes cardSlideUp {
  from {
    opacity: 0;
    transform: translateY(40px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* ========== CARD HEADER ========== */
.card-header {
  text-align: center;
  margin-bottom: 40px;
}

.header-icon {
  font-size: 55px;
  margin-bottom: 15px;
  animation: iconBounce 2s ease-in-out infinite;
  display: inline-block;
}

@keyframes iconBounce {
  0%, 100% { transform: translateY(0); }
  50% { transform: translateY(-10px); }
}

.card-header h2 {
  font-family: 'Fredoka One', cursive;
  font-size: 32px;
  background: chocolate;
  -webkit-background-clip: text;
  -webkit-text-fill-color: transparent;
  background-clip: text;
  margin-bottom: 8px;
  font-weight: 700;
}

.header-subtitle {
  color: #718096;
  font-size: 15px;
  font-weight: 500;
}

/* ========== MESSAGE ========== */
.message {
  display: block;
  padding: 15px 20px;
  background: linear-gradient(135deg, rgba(102, 255, 102, 0.1), rgba(102, 234, 126, 0.1));
  border-left: 4px solid #48bb78;
  border-radius: 12px;
  color: #2f855a;
  font-weight: 600;
  font-size: 14px;
  margin-bottom: 25px;
  text-align: center;
  animation: messageSlide 0.5s ease;
}

.message:empty {
  display: none;
}

@keyframes messageSlide {
  from {
    opacity: 0;
    transform: translateY(-10px);
  }
  to {
    opacity: 1;
    transform: translateY(0);
  }
}

/* ========== FORM GROUPS ========== */
.form-container {
  position: relative;
}

.form-group {
  margin-bottom: 25px;
}

.form-label {
  display: flex;
  align-items: center;
  gap: 8px;
  font-size: 14px;
  font-weight: 700;
  color: #2d3748;
  margin-bottom: 10px;
  text-transform: uppercase;
  letter-spacing: 0.5px;
}

.label-icon {
  font-size: 18px;
}

/* Input Wrapper */
.input-wrapper {
  position: relative;
}

.input-icon {
  position: absolute;
  left: 18px;
  top: 50%;
  transform: translateY(-50%);
  font-size: 20px;
  pointer-events: none;
  z-index: 1;
}

.form-control {
  width: 100%;
  padding: 15px 20px 15px 55px;
  border: 2px solid #e2e8f0;
  border-radius: 15px;
  font-size: 15px;
  color: #2d3748;
  background: white;
  transition: all 0.3s ease;
  font-family: 'Poppins', sans-serif;
  font-weight: 500;
}

.form-control::placeholder {
  color: #a0aec0;
  font-weight: 400;
}

.form-control:focus {
  border-color: #667eea;
  box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
  outline: none;
  transform: translateY(-2px);
}

/* ========== FILE UPLOAD SECTION ========== */
.file-upload-section {
  background: linear-gradient(135deg, rgba(102, 126, 234, 0.05), rgba(118, 75, 162, 0.05));
  padding: 30px 25px;
  border-radius: 20px;
  border: 2px solid rgba(102, 126, 234, 0.15);
  margin: 35px 0;
}

.section-title {
  display: flex;
  align-items: center;
  gap: 12px;
  font-size: 22px;
  font-weight: 700;
  color: #2d3748;
  margin-bottom: 25px;
  font-family: 'Fredoka One', cursive;
}

.section-icon {
  font-size: 28px;
}

/* File Upload Wrapper */
.file-upload-wrapper {
  position: relative;
}

.file-upload-label {
  display: flex;
  align-items: center;
  justify-content: center;
  gap: 12px;
  padding: 18px 25px;
  background: white;
  border: 2px dashed #667eea;
  border-radius: 18px;
  cursor: pointer;
  transition: all 0.3s ease;
  font-weight: 600;
  color: #4a5568;
}

.file-upload-label:hover {
  background: linear-gradient(135deg, rgba(102, 126, 234, 0.1), rgba(118, 75, 162, 0.1));
  border-color: #764ba2;
  transform: translateY(-2px);
  box-shadow: 0 8px 20px rgba(102, 126, 234, 0.2);
}

.upload-icon {
  font-size: 26px;
}

.upload-text {
  font-size: 15px;
}

.file-input {
  position: absolute;
  opacity: 0;
  width: 100%;
  height: 100%;
  top: 0;
  left: 0;
  cursor: pointer;
}

/* ========== SUBMIT BUTTON ========== */
.btn-submit {
  width: 100%;
  padding: 18px;
  background:#a52a2a;
  border: none;
  border-radius: 18px;
  color: white;
  font-size: 20px;
  font-weight: 700;
  cursor: pointer;
  transition: all 0.3s ease;
  box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
  position: relative;
  overflow: hidden;
  font-family: 'Poppins', sans-serif;
  margin-top: 30px;
}

.btn-submit::before {
  content: '';
  position: absolute;
  top: 50%;
  left: 50%;
  width: 0;
  height: 0;
  background: rgba(255, 255, 255, 0.3);
  border-radius: 50%;
  transform: translate(-50%, -50%);
  transition: width 0.5s ease, height 0.5s ease;
}

.btn-submit:hover::before {
  width: 500px;
  height: 500px;
}

.btn-submit:hover {
  transform: translateY(-3px);
  box-shadow: 0 15px 40px rgba(102, 126, 234, 0.6);
}

.btn-submit:active {
  transform: translateY(-1px);
}

/* ========== LOGIN LINK ========== */
.login-link {
  text-align: center;
  margin-top: 25px;
  color: #718096;
  font-size: 15px;
  font-weight: 500;
}

.login-link a {
  color: #667eea;
  text-decoration: none;
  font-weight: 700;
  transition: all 0.3s ease;
  position: relative;
}

.login-link a::after {
  content: '';
  position: absolute;
  bottom: -2px;
  left: 0;
  width: 0;
  height: 2px;
  background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
  transition: width 0.3s ease;
}

.login-link a:hover::after {
  width: 100%;
}

.login-link a:hover {
  color: #764ba2;
}

/* ========== RESPONSIVE ========== */
@media (max-width: 768px) {
  .caretaker-wrapper {
    padding: 30px 15px 50px;
  }

  .form-card {
    padding: 40px 30px;
  }

  .hero-icon-container {
    width: 120px;
    height: 120px;
  }

  .hero-icon {
    width: 120px;
    height: 120px;
    font-size: 55px;
  }

  .hero-title {
    font-size: 36px;
  }

  .hero-subtitle {
    font-size: 16px;
  }

  .card-header h2 {
    font-size: 28px;
  }

  .form-control {
    padding: 14px 18px 14px 50px;
    font-size: 14px;
  }

  .btn-submit {
    padding: 16px;
    font-size: 18px;
  }

  .file-upload-section {
    padding: 25px 20px;
  }

  .section-title {
    font-size: 20px;
  }

  .floating-element {
    font-size: 40px;
  }
}

@media (max-width: 480px) {
  .form-card {
    padding: 35px 25px;
  }

  .hero-title {
    font-size: 32px;
  }

  .card-header h2 {
    font-size: 26px;
  }

  .header-subtitle {
    font-size: 14px;
  }

  .form-label {
    font-size: 13px;
  }

  .file-upload-label {
    padding: 16px 20px;
    flex-direction: column;
  }

  .upload-icon {
    font-size: 32px;
  }
}
</style>

<script>
function updateFileName(input, labelId) {
  const label = document.getElementById(labelId);
  const textSpan = label.querySelector('.upload-text');
  
  if (input.files && input.files.length > 0) {
    textSpan.textContent = input.files[0].name;
    label.style.borderColor = '#667eea';
    label.style.background = 'linear-gradient(135deg, rgba(102, 126, 234, 0.15), rgba(118, 75, 162, 0.15))';
  } else {
    // Reset to default text based on which label
    if (labelId === 'photoLabel') {
      textSpan.textContent = 'Choose Profile Photo';
    } else if (labelId === 'idLabel') {
      textSpan.textContent = 'Choose ID Proof';
    } else if (labelId === 'certLabel') {
      textSpan.textContent = 'Choose Certificate';
    }
    label.style.borderColor = '#667eea';
    label.style.background = 'white';
  }
}

window.onload = function() {
  // Add animation to inputs on interaction
  const inputs = document.querySelectorAll('.form-control');
  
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

  // Animate submit button on click
  const submitBtn = document.querySelector('.btn-submit');
  if (submitBtn) {
    submitBtn.addEventListener('click', function(e) {
      this.style.transform = 'scale(0.98)';
      setTimeout(() => {
        this.style.transform = 'scale(1)';
      }, 100);
    });
  }
};
</script>

</asp:Content>