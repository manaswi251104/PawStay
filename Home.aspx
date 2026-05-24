<%@ Page Title="" Language="C#" MasterPageFile="~/HomeMasterPage.master" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="Home" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" Runat="Server">

<style>
body {
    margin: 0;
    font-family: 'Segoe UI', sans-serif;
}

/* ORANGE BACKGROUND */
.pet-bg {
    background: #F5A623;
    min-height: 100vh;
    display: flex;
    justify-content: center;
    align-items: center;
    position: relative;
    overflow: hidden;
}

/* Floating Circles */
.circle {
    position: absolute;
    border-radius: 50%;
    background: rgba(0,0,0,0.1);
}

.circle1 {
    width: 80px;
    height: 80px;
    left: 40px;
    bottom: 120px;
}

.circle2 {
    width: 40px;
    height: 40px;
    left: 70px;
    bottom: 80px;
}

/* CARD */
.pet-card {
    width: 340px;
    height: 600px;
    background: #e9e9e4;
    border-radius: 35px;
    padding: 40px 30px;
    position: relative;
    overflow: hidden;
    box-shadow: 0 25px 40px rgba(0,0,0,0.2);
}

/* Paw Icons */
.paw {
    position: absolute;
    font-size: 20px;
    color: rgba(0,0,0,0.15);
}

.paw1 {
    top: 25px;
    right: 25px;
}

.paw2 {
    top: 60px;
    right: 60px;
}

/* TEXT */
.pet-title {
    font-size: 22px;
    font-weight: 500;
    color: #333;
}

.pet-title span {
    display: block;
    font-size: 32px;
    font-weight: 700;
}

.pet-desc {
    margin-top: 15px;
    font-size: 14px;
    color: #666;
    line-height: 1.6;
}

/* DOG IMAGE */
.pet-dog {
    position: static;
    right: -60px;
    bottom: 110px;
    height: 330px;
}

/* BUTTON */
.pet-btn {
    position: absolute;
    bottom: 30px;
    left: 30px;
    right: 30px;
    background: #2d1b2e;
    color: white;
    border: none;
    padding: 14px;
    border-radius: 30px;
    font-weight: 600;
    cursor: pointer;
    transition: 0.3s ease;
}

.pet-btn:hover {
    background: #000;
}
</style>

<div class="pet-bg">

    <div class="circle circle1"></div>
    <div class="circle circle2"></div>

    <div class="pet-card">

        <div class="paw paw1"><i class="fas fa-paw"></i></div>
        <div class="paw paw2"><i class="fas fa-paw"></i></div>

        <div class="pet-title">
            Welcome to
            <span>Petcare</span>
        </div>

        <div class="pet-desc">
            All types of services for your pet in one place, instantly searchable.
        </div>

        <!-- Replace with your own dog image -->
        <img src="images/doghome.png" class="pet-dog" />

        <a href="Default.aspx" class="pet-btn">
    Let’s GO!
</a>

    </div>

</div>

</asp:Content>