<%@ Page Title="Contact Us" Language="C#" MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" CodeFile="ContactUs.aspx.cs" Inherits="ContactUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">

<div class="contact-particles">
  <div class="contact-particle"></div>
  <div class="contact-particle"></div>
  <div class="contact-particle"></div>
  <div class="contact-particle"></div>
</div>

<div class="contact-wrapper">

  <!-- Contact Info -->
  <div class="contact-section">

    <div class="row mb-5 g-4">

      <div class="col-md-4">
        <div class="contact-info-box">
          <div class="info-icon-circle">
            <i class="fa-solid fa-location-dot"></i>
          </div>
          <strong>Location</strong>
          <p>Pune, Maharashtra, India</p>
        </div>
      </div>

      <div class="col-md-4">
        <div class="contact-info-box">
          <div class="info-icon-circle">
            <i class="fa-solid fa-phone"></i>
          </div>
          <strong>Phone</strong>
          <p>+91 98765 43210</p>
        </div>
      </div>

      <div class="col-md-4">
        <div class="contact-info-box">
          <div class="info-icon-circle">
            <i class="fa-solid fa-envelope"></i>
          </div>
          <strong>Email</strong>
          <p>support@petcare.com</p>
        </div>
      </div>

    </div>

    <!-- Contact Form -->
  
    </div>

    <!-- Google Map -->
    <div class="map-section">
      <div class="map-header">
        <div class="map-icon">📍</div>
        <h4>Find Us Here</h4>
      </div>

      <div class="map-container">
        <iframe 
          src="https://www.google.com/maps/embed?pb=!1m18!1m12!1m3!1d3783.3701645454913!2d73.8567!3d18.5204!2m3!1f0!2f0!3f0!3m2!1i1024!2i768!4f13.1!3m3!1m2!1s0x0%3A0x0!2sPune!5e0!3m2!1sen!2sin!4v00000000000"
          width="100%" height="350" style="border:0;" allowfullscreen="" loading="lazy">
        </iframe>
      </div>
    </div>

  </div>
</div>
<style>
    body {
  background: linear-gradient(135deg, #FFF8E1 0%, #FFF1C1 100%);
}

/* Floating Particles */
.contact-particles {
  position: fixed;
  width: 100%;
  height: 100%;
  z-index: 0;
}

.contact-particle {
  position: absolute;
  background: rgba(255, 219, 88, 0.08);
  border-radius: 50%;
  animation: float 20s infinite ease-in-out;
}

.contact-particle:nth-child(1){width:120px;height:120px;top:10%;left:8%;}
.contact-particle:nth-child(2){width:90px;height:90px;bottom:20%;right:12%;}
.contact-particle:nth-child(3){width:100px;height:100px;top:50%;left:15%;}
.contact-particle:nth-child(4){width:80px;height:80px;top:30%;right:20%;}

@keyframes float {
  0%,100%{transform:translateY(0);}
  50%{transform:translateY(-25px);}
}

.contact-wrapper {
  position: relative;
  z-index: 1;
  padding: 60px 20px;
  max-width: 1100px;
  margin: auto;
}

.contact-section {
  background: rgba(255,255,255,0.95);
  padding: 50px;
  border-radius: 30px;
  box-shadow: 0 25px 70px rgba(255,219,88,0.25);
}

/* Info Cards */
.contact-info-box {
  background: linear-gradient(135deg, rgba(255,219,88,0.08), rgba(255,179,71,0.08));
  padding: 30px;
  border-radius: 20px;
  text-align: center;
  border: 2px solid rgba(255,219,88,0.2);
  transition: 0.3s;
}

.contact-info-box:hover {
  transform: translateY(-8px);
  box-shadow: 0 20px 50px rgba(255,219,88,0.3);
}

.info-icon-circle {
  width: 65px;
  height: 65px;
  margin: 0 auto 15px;
  background: linear-gradient(135deg,#FFDB58,#FFB347);
  border-radius: 50%;
  display:flex;
  align-items:center;
  justify-content:center;
  color:#5A3E1B;
  font-size:24px;
  box-shadow:0 10px 25px rgba(255,219,88,0.4);
}

/* Form */
.form-section {
  margin-top: 40px;
  padding: 40px;
  border-radius: 25px;
  background: linear-gradient(135deg, rgba(255,219,88,0.05), rgba(255,179,71,0.05));
  border: 2px solid rgba(255,219,88,0.2);
}

.form-label-modern {
  font-weight: 600;
  color: #5A3E1B;
  margin-bottom: 8px;
  display:block;
}

.form-control-modern {
  width:100%;
  padding:14px 18px;
  border-radius:15px;
  border:2px solid #F1E2B3;
  font-size:14px;
  transition:0.3s;
}

.form-control-modern:focus {
  border-color:#FFDB58;
  box-shadow:0 0 0 4px rgba(255,219,88,0.2);
  outline:none;
}

.textarea-modern {
  resize: vertical;
}

.btn-submit {
  padding:15px 45px;
  background:linear-gradient(135deg,#FFDB58,#FFB347);
  border:none;
  border-radius:15px;
  font-weight:700;
  color:#5A3E1B;
  box-shadow:0 10px 30px rgba(255,219,88,0.4);
  transition:0.3s;
}

.btn-submit:hover {
  transform:translateY(-3px);
  box-shadow:0 15px 40px rgba(255,219,88,0.6);
}

/* Map */
.map-section {
  margin-top:50px;
}

.map-header {
  text-align:center;
  margin-bottom:20px;
  color:#5A3E1B;
}

.map-container {
  border-radius:20px;
  overflow:hidden;
  border:3px solid rgba(255,219,88,0.3);
  box-shadow:0 15px 40px rgba(255,219,88,0.25);
}

.status-message {
  margin-top:20px;
  color:#2f855a;
  font-weight:600;
}
</style>
<script>
window.onload = function() {
  // Add animation to inputs on interaction
  const inputs = document.querySelectorAll('.form-control-modern');
  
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