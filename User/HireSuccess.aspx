<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="HireSuccess.aspx.cs" Inherits="User_HireSuccess" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="HeadContent" Runat="Server">
    <style>
        .success-container {
            max-width: 600px;
            margin: 50px auto;
            background: #fff8fb;
            border: 2px solid #ffd6e8;
            border-radius: 20px;
            padding: 40px 30px;
            text-align: center;
            box-shadow: 0 6px 18px rgba(255, 182, 193, 0.3);
        }

        .success-icon {
            font-size: 70px;
            color: #ff6f91;
            margin-bottom: 20px;
        }

        .success-title {
            font-size: 28px;
            color: #ff6f91;
            margin-bottom: 15px;
            font-weight: 700;
        }

        .success-message {
            font-size: 18px;
            color: #444;
            margin-bottom: 30px;
        }

        .btn-home {
            background-color: #ff8fb1;
            color: white;
            padding: 12px 30px;
            border-radius: 12px;
            font-size: 18px;
            border: none;
            cursor: pointer;
            text-decoration: none;
            display: inline-block;
            transition: background-color 0.3s ease;
        }

        .btn-home:hover {
            background-color: #ff7098;
            text-decoration: none;
            color: white;
        }
    </style>
</asp:Content>

<asp:Content ID="Content4" ContentPlaceHolderID="MainContent" runat="server">
    <div class="success-container">
        <div class="success-icon">✅</div>

        <h2 class="success-title">Hire Confirmed!</h2>

        <p class="success-message">
            Thank you for hiring your caretaker.<br />
            Your booking has been successfully saved.<br />
            We wish you and your pet a wonderful experience!
        </p>

        <asp:HyperLink ID="hlBackToHome" runat="server" NavigateUrl="~/User/FindCaretaker.aspx" CssClass="btn-home">
            Find More Caretakers
        </asp:HyperLink>
    </div>
</asp:Content>

