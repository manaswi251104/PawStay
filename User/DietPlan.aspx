<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="DietPlan.aspx.cs" Inherits="User_DietPlan" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" Runat="Server">

<div class="container mt-4">

    <h2 class="text-center mb-4">🐾 Pet Diet Plans</h2>

    <!-- ================= DOG DIET ================= -->
    <div class="card mb-4 shadow">
        <div class="card-header bg-primary text-white">
            🐶 Dog Diet Plan
        </div>
        <div class="card-body">

            <h5>🔹 Puppy (0-12 Months)</h5>
            <ul>
                <li>High-protein puppy food</li>
                <li>Boiled chicken (boneless)</li>
                <li>Rice with vegetables (carrot, pumpkin)</li>
                <li>Milk (limited quantity)</li>
                <li>Feed 3–4 times daily</li>
            </ul>

            <h5>🔹 Adult Dog (1-7 Years)</h5>
            <ul>
                <li>Dry kibble (balanced nutrition)</li>
                <li>Boiled eggs</li>
                <li>Chapati with chicken gravy</li>
                <li>Fresh vegetables</li>
                <li>Feed 2 times daily</li>
            </ul>

            <h5>🔹 Senior Dog (7+ Years)</h5>
            <ul>
                <li>Low-fat senior dog food</li>
                <li>Soft cooked rice & vegetables</li>
                <li>Fish (boneless)</li>
                <li>Joint supplements (Vet recommended)</li>
                <li>Feed 2 small portions daily</li>
            </ul>

        </div>
    </div>


    <!-- ================= CAT DIET ================= -->
    <div class="card mb-4 shadow">
        <div class="card-header bg-success text-white">
            🐱 Cat Diet Plan
        </div>
        <div class="card-body">

            <h5>🔹 Kitten (0-12 Months)</h5>
            <ul>
                <li>High-protein kitten food</li>
                <li>Boiled chicken (small pieces)</li>
                <li>Wet food for hydration</li>
                <li>Feed 3–4 times daily</li>
            </ul>

            <h5>🔹 Adult Cat (1-7 Years)</h5>
            <ul>
                <li>Dry cat food (premium quality)</li>
                <li>Fish (tuna/salmon)</li>
                <li>Wet food once daily</li>
                <li>Plenty of fresh water</li>
                <li>Feed 2 times daily</li>
            </ul>

            <h5>🔹 Senior Cat (7+ Years)</h5>
            <ul>
                <li>Senior cat formula food</li>
                <li>Soft wet food</li>
                <li>Low-phosphorus diet</li>
                <li>Small frequent meals</li>
            </ul>

        </div>
    </div>


    <!-- ================= BIRD DIET ================= -->
    <div class="card mb-4 shadow">
        <div class="card-header bg-warning text-dark">
            🐦 Bird Diet Plan
        </div>
        <div class="card-body">

            <h5>🔹 Parrot</h5>
            <ul>
                <li>Pellets (60%)</li>
                <li>Fresh fruits (apple, banana, papaya)</li>
                <li>Vegetables (spinach, carrot)</li>
                <li>Limited seeds</li>
            </ul>

            <h5>🔹 Budgie</h5>
            <ul>
                <li>Millet seeds</li>
                <li>Fresh greens</li>
                <li>Small fruit pieces</li>
                <li>Clean water daily</li>
            </ul>

            <h5>🔹 Lovebird</h5>
            <ul>
                <li>Seed mix</li>
                <li>Pellets</li>
                <li>Fresh vegetables</li>
                <li>Calcium supplements</li>
            </ul>

        </div>
    </div>

</div>

</asp:Content>