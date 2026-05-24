<%@ Page Title="" Language="C#" MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" CodeFile="Default.aspx.cs" Inherits="_Default" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
  <style>
    /* Hero Section */
    .hero-section {
      position: relative;
      overflow: hidden;
      border-radius: 30px;
      margin-bottom: 60px;
      background:linear-gradient(135deg, #FFF8E1 0%, #FFF1C1 100%);
      padding: 80px 60px;
      box-shadow: 0 25px 60px rgba(102, 126, 234, 0.3);
    }

    .hero-content {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 60px;
      align-items: center;
      position: relative;
      z-index: 2;
    }

    .hero-text h1 {
      font-size: 56px;
      font-weight: 800;
      color: black;
      margin-bottom: 24px;
      line-height: 1.2;
      text-shadow: 0 4px 12px rgba(0,0,0,0.2);
      animation: fadeInUp 0.8s ease;
    }

    .hero-text p {
      font-size: 20px;
      color: black;
      margin-bottom: 40px;
      line-height: 1.6;
      animation: fadeInUp 0.8s ease 0.2s backwards;
    }

    .hero-buttons {
      display: flex;
      gap: 20px;
      flex-wrap: wrap;
      animation: fadeInUp 0.8s ease 0.4s backwards;
    }

    .hero-btn {
      padding: 18px 40px;
      font-size: 18px;
      font-weight: 700;
      border-radius: 50px;
      text-decoration: none;
      transition: all 0.3s ease;
      display: inline-flex;
      align-items: center;
      gap: 10px;
      cursor: pointer;
      border: none;
      box-shadow: 0 10px 30px rgba(0,0,0,0.2);
    }

    .hero-btn.primary {
      background: white;
      color:brown;
    }

    .hero-btn.primary:hover {
      transform: translateY(-3px);
      box-shadow: 0 15px 40px rgba(255,255,255,0.4);
    }

    .hero-btn.secondary {
      background: rgba(255,255,255,0.2);
      color: white;
      backdrop-filter: blur(10px);
      border: 2px solid rgba(255,255,255,0.3);
    }

    .hero-btn.secondary:hover {
      background: rgba(255,255,255,0.3);
      transform: translateY(-3px);
    }

    .hero-image {
      position: relative;
      animation: fadeInRight 1s ease;
    }

    .hero-image img {
      width: 100%;
      border-radius: 25px;
      box-shadow: 0 20px 60px rgba(0,0,0,0.3);
      transition: transform 0.5s ease;
    }

    .hero-image:hover img {
      transform: scale(1.05) rotate(2deg);
    }

    /* Floating badges */
    .badge {
      position: absolute;
      background: white;
      padding: 15px 25px;
      border-radius: 20px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.2);
      font-weight: 700;
      animation: float 3s ease-in-out infinite;
    }

    .badge-1 {
      top: 20px;
      right: 20px;
      color: #667eea;
    }

    .badge-2 {
      bottom: 40px;
      left: 20px;
      color: #f5576c;
      animation-delay: 1s;
    }

    /* Services Section */
    .services-section {
      margin-bottom: 60px;
    }

    .section-title {
      text-align: center;
      margin-bottom: 50px;
    }

    .section-title h2 {
      font-size: 42px;
      font-weight: 800;
      color: #2d3748;
      margin-bottom: 16px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      -webkit-background-clip: text;
      -webkit-text-fill-color: transparent;
      background-clip: text;
    }

    .section-title p {
      font-size: 18px;
      color: #718096;
      max-width: 600px;
      margin: 0 auto;
    }

    .services-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
      gap: 30px;
    }

    .service-card {
      background: white;
      padding: 40px 30px;
      border-radius: 25px;
      box-shadow: 0 10px 30px rgba(0,0,0,0.08);
      transition: all 0.4s ease;
      position: relative;
      overflow: hidden;
      border: 2px solid transparent;
    }

    .service-card::before {
      content: '';
      position: absolute;
      top: 0;
      left: 0;
      right: 0;
      height: 5px;
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      transform: scaleX(0);
      transition: transform 0.4s ease;
    }

    .service-card:hover {
      transform: translateY(-10px);
      box-shadow: 0 20px 50px rgba(102, 126, 234, 0.3);
      border-color: #667eea;
    }

    .service-card:hover::before {
      transform: scaleX(1);
    }

    .service-icon {
      font-size: 56px;
      margin-bottom: 20px;
      display: inline-block;
      transition: transform 0.4s ease;
    }

    .service-card:hover .service-icon {
      transform: scale(1.2) rotate(10deg);
    }

    .service-card h3 {
      font-size: 24px;
      font-weight: 700;
      color: #2d3748;
      margin-bottom: 12px;
    }

    .service-card p {
      font-size: 16px;
      color: #718096;
      line-height: 1.6;
      margin-bottom: 20px;
    }

    .service-link {
      color: #667eea;
      font-weight: 600;
      text-decoration: none;
      display: inline-flex;
      align-items: center;
      gap: 8px;
      transition: gap 0.3s ease;
    }

    .service-link:hover {
      gap: 12px;
    }

    /* Stats Section */
    .stats-section {
      background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
      border-radius: 30px;
      padding: 60px 40px;
      margin-bottom: 60px;
      box-shadow: 0 25px 60px rgba(102, 126, 234, 0.3);
    }

    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 40px;
      text-align: center;
    }

    .stat-item h3 {
      font-size: 48px;
      font-weight: 800;
      color: white;
      margin-bottom: 8px;
      text-shadow: 0 4px 12px rgba(0,0,0,0.2);
    }

    .stat-item p {
      font-size: 18px;
      color: rgba(255,255,255,0.9);
      font-weight: 600;
    }

    /* Features Section */
    .features-section {
      margin-bottom: 60px;
    }

    .features-grid {
      display: grid;
      grid-template-columns: 1fr 1fr;
      gap: 40px;
      align-items: center;
    }

    .features-content h2 {
      font-size: 38px;
      font-weight: 800;
      color: #2d3748;
      margin-bottom: 24px;
      line-height: 1.3;
    }

    .feature-item {
      display: flex;
      gap: 20px;
      margin-bottom: 30px;
      padding: 20px;
      border-radius: 15px;
      transition: all 0.3s ease;
    }

    .feature-item:hover {
      background: rgba(102, 126, 234, 0.05);
      transform: translateX(10px);
    }

    .feature-icon {
      font-size: 32px;
      flex-shrink: 0;
    }

    .feature-text h4 {
      font-size: 20px;
      font-weight: 700;
      color: #2d3748;
      margin-bottom: 8px;
    }

    .feature-text p {
      font-size: 16px;
      color: #718096;
      line-height: 1.6;
    }

    .features-image {
      position: relative;
    }

    .features-image img {
      width: 100%;
      border-radius: 25px;
      box-shadow: 0 20px 60px rgba(0,0,0,0.2);
    }

    /* CTA Section */
    .cta-section {
      background: linear-gradient(135deg, #f093fb 0%, #f5576c 100%);
      border-radius: 30px;
      padding: 60px 40px;
      text-align: center;
      box-shadow: 0 25px 60px rgba(245, 87, 108, 0.3);
      margin-bottom: 60px;
    }

    .cta-section h2 {
      font-size: 42px;
      font-weight: 800;
      color: white;
      margin-bottom: 20px;
      text-shadow: 0 4px 12px rgba(0,0,0,0.2);
    }

    .cta-section p {
      font-size: 20px;
      color: rgba(255,255,255,0.95);
      margin-bottom: 40px;
      max-width: 700px;
      margin-left: auto;
      margin-right: auto;
    }

    /* Animations */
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

    @keyframes fadeInRight {
      from {
        opacity: 0;
        transform: translateX(50px);
      }
      to {
        opacity: 1;
        transform: translateX(0);
      }
    }

    @keyframes float {
      0%, 100% { transform: translateY(0); }
      50% { transform: translateY(-10px); }
    }

    /* Responsive */
    @media (max-width: 768px) {
      .hero-content,
      .features-grid {
        grid-template-columns: 1fr;
        gap: 40px;
      }

      .hero-section {
        padding: 50px 30px;
            background: linear-gradient(135deg, #FFF8E1 0%, #FFF1C1 100%);
    color: #FFCE1B;
      }

      .hero-text h1 {
        font-size: 38px;
        color:black;
      }

      .hero-text p {
        font-size: 18px;
          color:black;
      }

      .section-title h2 {
        font-size: 32px;
      }

      .services-grid {
        grid-template-columns: 1fr;
      }

      .stats-grid {
        grid-template-columns: 1fr 1fr;
        gap: 30px;
      }

      .features-content h2 {
        font-size: 28px;
      }

      .cta-section h2 {
        font-size: 32px;
      }

      .badge {
        padding: 10px 15px;
        font-size: 14px;
      }
    }
  </style>

  <!-- Hero Section -->
  <div class="hero-section">
    <div class="hero-content">
      <div class="hero-text">
        <h1>Welcome to Pawstay – Where every paw feels at home 🐾</h1>
        <p>Connect with verified, loving caretakers for your furry family members. Professional grooming, boarding, and personalized care services.</p>
        <div class="hero-buttons">
          <a href="UserRegistration.aspx" class="hero-btn primary">Get Started →</a>
<%--          <a href="AboutUs.aspx" class="hero-btn secondary">Learn More</a>--%>
        </div>
      </div>
      <div class="hero-image">
        <img src="images/pet.jpeg" alt="Happy pets with caretaker" />
      <%--  <div class="badge badge-1">⭐ 5000+ Happy Pets</div>
        <div class="badge badge-2">✓ Verified Caretakers</div>--%>
      </div>
    </div>
  </div>

  <!-- Services Section -->
<%--  <div class="services-section">
    <div class="section-title">
      <h2>Our Premium Services</h2>
      <p>Everything your pet needs, delivered with love and professional care</p>
    </div>
    <div class="services-grid">
      <div class="service-card">
        <div class="service-icon">🏠</div>
        <h3>Pet Boarding</h3>
        <p>Safe and comfortable homestay for your pets with verified families who treat them like their own.</p>
        <a href="#" class="service-link">Learn More →</a>
      </div>
      <div class="service-card">
        <div class="service-icon">✂️</div>
        <h3>Professional Grooming</h3>
        <p>Expert grooming services to keep your pets looking and feeling their absolute best.</p>
        <a href="#" class="service-link">Learn More →</a>
      </div>
      <div class="service-card">
        <div class="service-icon">🚶</div>
        <h3>Pet Walking</h3>
        <p>Regular exercise and outdoor adventures with experienced and caring pet walkers.</p>
        <a href="#" class="service-link">Learn More →</a>
      </div>
      <div class="service-card">
        <div class="service-icon">💉</div>
        <h3>Veterinary Care</h3>
        <p>Connect with trusted veterinary professionals for health checkups and medical care.</p>
        <a href="#" class="service-link">Learn More →</a>
      </div>
      <div class="service-card">
        <div class="service-icon">🎓</div>
        <h3>Pet Training</h3>
        <p>Professional training programs to help your pets learn good behavior and new tricks.</p>
        <a href="#" class="service-link">Learn More →</a>
      </div>
      <div class="service-card">
        <div class="service-icon">📱</div>
        <h3>24/7 Support</h3>
        <p>Round-the-clock customer support and emergency assistance whenever you need it.</p>
        <a href="#" class="service-link">Learn More →</a>
      </div>
    </div>
  </div>--%>

  <!-- Stats Section -->
<%--  <div class="stats-section">
    <div class="stats-grid">
      <div class="stat-item">
        <h3>5000+</h3>
        <p>Happy Pet Parents</p>
      </div>
      <div class="stat-item">
        <h3>500+</h3>
        <p>Verified Caretakers</p>
      </div>
      <div class="stat-item">
        <h3>10,000+</h3>
        <p>Successful Bookings</p>
      </div>
      <div class="stat-item">
        <h3>4.9★</h3>
        <p>Average Rating</p>
      </div>
    </div>
  </div>--%>

  <!-- Features Section -->
<%--  <div class="features-section">
    <div class="features-grid">
      <div class="features-content">
        <h2>Why Choose PetCare Connect?</h2>
        <div class="feature-item">
          <div class="feature-icon">✅</div>
          <div class="feature-text">
            <h4>Verified Caretakers</h4>
            <p>All our caretakers undergo thorough background checks and verification processes.</p>
          </div>
        </div>
        <div class="feature-item">
          <div class="feature-icon">🛡️</div>
          <div class="feature-text">
            <h4>Pet Insurance</h4>
            <p>Every booking is covered with comprehensive pet insurance for your peace of mind.</p>
          </div>
        </div>
        <div class="feature-item">
          <div class="feature-icon">📸</div>
          <div class="feature-text">
            <h4>Daily Updates</h4>
            <p>Receive photos and updates about your pet's activities throughout the day.</p>
          </div>
        </div>
        <div class="feature-item">
          <div class="feature-icon">💳</div>
          <div class="feature-text">
            <h4>Secure Payments</h4>
            <p>Safe and encrypted payment processing with multiple payment options.</p>
          </div>
        </div>
      </div>
      <div class="features-image">
        <img src="images/7.jpg" alt="Pet care features" />
      </div>
    </div>
  </div>--%>

  <!-- CTA Section -->
 <%-- <div class="cta-section">
    <h2>Ready to Give Your Pet the Best Care? 🐕</h2>
    <p>Join thousands of happy pet parents who trust PetCare Connect for their furry friends</p>
    <div class="hero-buttons">
      <a href="UserRegistration.aspx" class="hero-btn primary">Join Now</a>
      <a href="CareTakerRegistration.aspx" class="hero-btn secondary">Become a Caretaker</a>
    </div>
  </div>--%>
</asp:Content>