<%@ Page Title="About Us" Language="C#" MasterPageFile="~/HomeMasterPage.master" 
    AutoEventWireup="true" CodeFile="AboutUs.aspx.cs" Inherits="AboutUs" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">

<!-- Animated Floating Shapes -->
<div class="floating-shape shape-1">🐾</div>
<div class="floating-shape shape-2">❤️</div>
<div class="floating-shape shape-3">🐕</div>
<div class="floating-shape shape-4">🐈</div>

<!-- Hero Section -->
<div class="about-hero">
    <h1 class="hero-title">GET YOUR GROOM ON</h1>
    <p class="hero-subtitle">Welcome to Pawstay – Where every paw feels at home!</p>
    <a href="UserRegistration.aspx" class="cta-btn primary">BOOK NOW</a>
    <img src="images/dog5.jpg" alt="Cute dog" class="hero-pet-img">
</div>

<!-- About Container -->
<div class="about-container">

    <!-- About Us Section -->
    <div class="about-section about-intro">
        <div class="intro-img">
            <img src="images/dog4.jpg" alt="Pet Image">
            <div class="circle-bg"></div>
        </div>
        <div class="intro-text-block">
            <h2>About Us</h2>
            <p>At <strong>Pupbar</strong>, we specialize in pet grooming services designed to keep your furry friends happy, healthy, and stylish. From bathing and brushing to full grooming packages, we ensure every pet receives VIP treatment.</p>
            <a href="ContactUs.aspx" class="cta-btn secondary">Learn More</a>
        </div>
    </div>

    <!-- How We Groom / Features Grid -->
    <div class="about-section features-section">
        <h2 class="section-title">HOW WE GROOM!</h2>
        <div class="features-grid">
            <div class="feature-card" style="background:#FDE8EC;">
                <img src="images/dog1.jpg" alt="Grooming" class="feature-img">
                <h3>GROOMING</h3>
                <p>Expert grooming services for all pets</p>
            </div>
            <div class="feature-card" style="background:#E0F2FE;">
                <img src="images/dog2.png" alt="Wash Stations" class="feature-img">
                <h3>WASH STATIONS</h3>
                <p>Self-service wash stations for convenience</p>
            </div>
            <div class="feature-card" style="background:#C1E1C1;">
                <img src="images/dog6.jpg" alt="Full Service" class="feature-img">
                <h3>FULL SERVICE</h3>
                <p>Complete grooming packages including nail trims</p>
            </div>
        </div>
    </div>

<div class="reviews-section">
    <h2 class="section-title">PAW-SOME REVIEWS</h2>

    <div class="reviews-grid">

        <asp:Repeater ID="rptHomeReviews" runat="server">
            <ItemTemplate>
                <div class="review-card" style="background:#FDE8EC;">

                    <h4><%# Eval("FullName") %></h4>

                    <p style="font-size:13px; color:#6B7280;">
                        Reviewed Caretaker: 
                        <strong><%# Eval("CaretakerName") %></strong>
                    </p>

                    <p class="review-stars">
                        <%# GetStars(Convert.ToInt32(Eval("Rating"))) %>
                    </p>

                    <p>"<%# Eval("Review") %>"</p>

                </div>
            </ItemTemplate>
        </asp:Repeater>

    </div>
</div>
    <!-- CTA Section -->
    <div class="cta-section">
        <h3>Ready to Give Your Pet the Best Care?</h3>
        <p>Join our community of happy pet owners today</p>
        <div class="cta-buttons">
            <a href="UserRegistration.aspx" class="cta-btn primary">Get Started</a>
            <a href="ContactUs.aspx" class="cta-btn secondary">Contact Us</a>
        </div>
    </div>

</div>

<!-- ========== STYLES ========== -->
<style>
    /* Hero Section gradient & background color */
.about-hero {
    background: linear-gradient(135deg,#FDE68A,#FCD34D);
    border-radius:0 0 200px 200px;
}

/* Feature Cards soft pastel hover */
.feature-card:hover {
    transform: translateY(-10px);
    box-shadow: 0 15px 40px rgba(0,0,0,0.2);
    filter: brightness(1.05);
}

/* Review Cards gradient pastel */
.review-card {
    border-radius:20px;
    padding:20px;
    flex-shrink:0;
    color:#111827;
    font-weight:500;
    transition:all 0.3s;
}
.review-card:hover {
    transform: translateY(-5px);
    box-shadow: 0 10px 30px rgba(0,0,0,0.15);
}

/* CTA section gradient brighter */
.cta-section {
    background: linear-gradient(135deg,#FBBF24,#F97316);
}

/* Hero Title gradient text */
.hero-title {
    background: linear-gradient(135deg,#F472B6,#FBBF24,#34D399);
    -webkit-background-clip:text;
    -webkit-text-fill-color:transparent;
}
/* General Reset */
* { box-sizing:border-box; margin:0; padding:0; }

/* Floating Shapes */
.floating-shape {
    position: fixed; font-size:60px; opacity:0.08; pointer-events:none; z-index:0;
    animation: floatAround 20s infinite ease-in-out;
}
.shape-1 { top:15%; left:10%; animation-delay:0s; }
.shape-2 { top:60%; right:12%; animation-delay:5s; }
.shape-3 { bottom:20%; left:15%; animation-delay:10s; }
.shape-4 { top:35%; right:20%; animation-delay:15s; }
@keyframes floatAround {
  0%,100% { transform:translate(0,0) rotate(0deg);}
  25% { transform:translate(30px,-30px) rotate(90deg);}
  50% { transform:translate(60px,20px) rotate(180deg);}
  75% { transform:translate(20px,50px) rotate(270deg);}
}

/* Hero Section */
.about-hero {
    background:#f7eab5; border-radius:0 0 200px 200px;
    text-align:center; padding:80px 20px; position:relative; z-index:1;
}
.hero-title {
    font-family:'Fredoka One', cursive; font-size:48px;
    background:linear-gradient(135deg,#FBBF24,#F59E0B);
    -webkit-background-clip:text;-webkit-text-fill-color:transparent;
}
.hero-subtitle { font-size:20px; color:#374151; margin:15px 0; }
.hero-pet-img { width:120px; border-radius:50%; margin-left:20px; }
.cta-btn { padding:16px 40px; border-radius:15px; font-weight:700; text-decoration:none; display:inline-block; transition:all 0.3s; }
.cta-btn.primary { background:white; color:#FBBF24; }
.cta-btn.primary:hover { transform:translateY(-3px); }
.cta-btn.secondary { background:transparent; color:white; border:3px solid white; }
.cta-btn.secondary:hover { background:white; color:#FBBF24; }

/* About Container */
.about-container { max-width:1200px; margin:40px auto; padding:40px 20px; position:relative; z-index:1; }

/* Intro Section */
.about-intro { display:flex; gap:40px; flex-wrap:wrap; align-items:center; margin-bottom:60px; }
.intro-img { position:relative; flex:1; }
.intro-img img { width:200px; border-radius:50%; position:relative; z-index:2; }
.circle-bg { width:180px; height:180px; border-radius:50%; background:#FEE2E2; position:absolute; top:-20px; left:-20px; z-index:1; }
.intro-text-block { flex:2; }
.intro-text-block h2 { font-family:'Fredoka One', cursive; font-size:32px; color:#111827; margin-bottom:15px; }
.intro-text-block p { font-size:16px; color:#374151; margin-bottom:15px; }
.intro-text-block strong { background:linear-gradient(135deg,#FBBF24,#F59E0B); -webkit-background-clip:text; -webkit-text-fill-color:transparent; }

/* Features Grid */
.features-section { margin-bottom:60px; }
.section-title { font-family:'Fredoka One', cursive; font-size:32px; color:#111827; margin-bottom:25px; text-align:center; }
.features-grid { display:grid; grid-template-columns:repeat(auto-fit,minmax(250px,1fr)); gap:25px; }
.feature-card { border-radius:20px; padding:25px; text-align:center; transition:all 0.3s; }
.feature-card:hover { transform:translateY(-10px); box-shadow:0 15px 40px rgba(0,0,0,0.15); }
.feature-card h3 { margin:15px 0; font-size:20px; font-weight:700; color:#111827; }
.feature-card p { font-size:14px; color:#4B5563; }

/* Feature images */
.feature-img { width:80px; border-radius:50%; margin-bottom:15px; }

/* Reviews Grid */
.reviews-section { margin-bottom:60px; }
.reviews-grid { display:flex; gap:20px; overflow-x:auto; padding-bottom:10px; }
.review-card { min-width:250px; padding:20px; border-radius:20px; flex-shrink:0; }

/* CTA Section */
.cta-section { background:linear-gradient(135deg,#FBBF24,#F59E0B); text-align:center; border-radius:25px; padding:50px 20px; color:white; }
.cta-buttons { display:flex; justify-content:center; gap:20px; flex-wrap:wrap; }

/* Responsive */
@media(max-width:768px){
    .about-intro { flex-direction:column; text-align:center; }
    .intro-text-block { flex:1; }
    .features-grid { grid-template-columns:1fr; }
    .reviews-grid { flex-direction:column; align-items:center; }
    .hero-title { font-size:36px; }
    .hero-subtitle { font-size:16px; }
}
</style>

</asp:Content>