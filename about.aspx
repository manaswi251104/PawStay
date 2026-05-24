<%@ Page Title="" Language="C#" MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" CodeFile="about.aspx.cs" Inherits="about" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">
      <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@400;600;700&display=swap" rel="stylesheet">
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Montserrat', sans-serif;
        }

        body {
            background-color: #ffe6f0; /* Light pink background similar to your design */
        }

        header {
            padding: 20px 50px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background-color: #fefae0; /* Light yellow top bar */
        }

        header nav a {
            margin: 0 15px;
            text-decoration: none;
            color: #333;
            font-weight: 600;
        }

        .hero {
            background-color: #fefae0; /* Same light yellow as header */
            text-align: center;
            padding: 80px 20px;
            border-radius: 0 0 50% 50% / 0 0 10% 10%;
        }

        .hero h1 {
            font-size: 3rem;
            color: #333;
            margin-bottom: 20px;
        }

        .hero p {
            font-size: 1.2rem;
            margin-bottom: 30px;
            color: #555;
        }

        .hero button {
            background-color: #ff3f6c;
            color: #fff;
            border: none;
            padding: 15px 30px;
            border-radius: 25px;
            font-size: 1rem;
            cursor: pointer;
        }

        .about-us {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 80px 20px;
            text-align: center;
        }

        .about-us div {
            max-width: 400px;
            margin: 20px;
        }

        .about-us h2 {
            font-size: 2rem;
            margin-bottom: 20px;
        }

        .about-us p {
            font-size: 1rem;
            color: #555;
        }

        .about-us button {
            margin-top: 20px;
            padding: 10px 25px;
            border-radius: 20px;
            background-color: #ff3f6c;
            color: #fff;
            border: none;
            cursor: pointer;
        }

        .how-we-groom {
            padding: 80px 20px;
            text-align: center;
        }

        .how-we-groom h2 {
            font-size: 2.5rem;
            margin-bottom: 50px;
        }

        .services {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
        }

        .service-card {
            background-color: #fefae0;
            border-radius: 25px;
            padding: 30px;
            max-width: 250px;
            text-align: center;
            transition: transform 0.3s;
        }

        .service-card:hover {
            transform: translateY(-10px);
        }

        .service-card h3 {
            margin-bottom: 15px;
        }

        .service-card p {
            color: #555;
            margin-bottom: 15px;
        }

        .service-card button {
            padding: 8px 20px;
            border-radius: 20px;
            background-color: #ff3f6c;
            color: #fff;
            border: none;
            cursor: pointer;
        }

        .reviews {
            padding: 80px 20px;
            text-align: center;
        }

        .reviews h2 {
            font-size: 2.5rem;
            margin-bottom: 50px;
        }

        .review-cards {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
        }

        .review-card {
            background-color: #fefae0;
            padding: 30px;
            border-radius: 25px;
            max-width: 300px;
            text-align: center;
        }

        .review-card p {
            margin-top: 15px;
            color: #555;
        }

        /* Add responsiveness */
        @media(max-width: 768px){
            .services, .review-cards {
                flex-direction: column;
                align-items: center;
            }

            .about-us {
                flex-direction: column;
            }
        }
    </style>

  

   <section class="hero">
    <img src="images/dog6.jpg" alt="Happy Pet" style="max-width:200px; border-radius:50%; margin-bottom:20px;">
    <h1>GET YOUR GROOM ON</h1>
    <p>Unlock the full potential of pet grooming with Pupbar – where your furry friend gets the VIP treatment they deserve!</p>
    <button>BOOK NOW</button>
</section>

<section class="about-us">
    <div>
        <img src="images/dog4.jpg" alt="About Pupbar" style="width:100%; border-radius:20px; margin-bottom:20px;">
        <h2>ABOUT US</h2>
        <p>Pupbar is a top-notch pet grooming service with a vision to bring the best care to your furry friend. From styling to wellness, we ensure a safe and enjoyable experience.</p>
        <button>LEARN MORE</button>
    </div>
</section>

<section class="how-we-groom">
    <h2>HOW WE GROOM!</h2>
    <div class="services">
        <div class="service-card">
            <img src="images/dog1.jpg" alt="Grooming" style="width:100%; border-radius:15px; margin-bottom:15px;">
            <h3>GROOMING</h3>
            <p>We pamper your pets with the finest grooming services tailored to their needs.</p>
            <button>LEARN MORE</button>
        </div>
        <div class="service-card">
            <img src="images/dog2.png" alt="Wash Station" style="width:100%; border-radius:15px; margin-bottom:15px;">
            <h3>WASH STATIONS</h3>
            <p>All pets receive hygienic bath stations with specialized care.</p>
            <button>LEARN MORE</button>
        </div>
        <div class="service-card">
            <img src="images/dog3.jpg" alt="Full Service" style="width:100%; border-radius:15px; margin-bottom:15px;">
            <h3>FULL SERVICE</h3>
            <p>Complete grooming packages ensuring your pet looks and feels amazing.</p>
            <button>LEARN MORE</button>
        </div>
    </div>
</section>

<section class="reviews">
    <h2>PAW-SOME REVIEWS</h2>
    <div class="review-cards">
        <div class="review-card">
            <img src="images/review1.jpg" alt="Emily" style="width:80px; border-radius:50%;">
            <strong>EMILY'S REVIEW</strong>
            <p>Pupbar has saved me a lot of trouble. My furry buddy loves it!</p>
        </div>
        <div class="review-card">
            <img src="images/review2.jpg" alt="Sarah" style="width:80px; border-radius:50%;">
            <strong>SARAH'S THOUGHTS</strong>
            <p>Wonderful grooming service. Highly recommended!</p>
        </div>
    </div>
</section>
</asp:Content>

