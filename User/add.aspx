<%@ Page Title="Add Pet" Language="C#" MasterPageFile="~/User/UserMasterPage.master"
    AutoEventWireup="true" CodeFile="~/User/add.aspx.cs" Inherits="User_add" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server"></asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Baloo+2:wght@400;600;700&display=swap');

        body {
            font-family: 'Baloo 2', cursive !important;
            background : white;
            color: #212529;
            padding: 40px 0;
        }

        .form-container {
            max-width: 450px;
            margin: 0 auto;
            background: #fff7fb;
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 6px 20px rgba(255, 172, 196, 0.3);
            border: 3px dashed #ffb3c6;
            position: relative;
        }
        .form-container:before {
            content: "🐾";
            position: absolute;
            right: 15px;
            top: -15px;
            font-size: 40px;
            opacity: 0.4;
        }

        h2 {
            font-weight: 700;
            font-size: 28px;
            text-align: center;
            margin-bottom: 20px;
        }

        .paw-divider {
            text-align: center;
            font-size: 22px;
            margin-bottom: 15px;
        }
        .paw-divider span {
            margin: 0 5px;
            opacity: 0.6;
        }

        .form-group label {
            font-size: 1.1rem;
            font-weight: 600;
            margin-bottom: 6px;
            display: block;
        }

        .form-control {
            width: 100%;
            padding: 12px;
            font-size: 1rem;
            border: 2px solid #ffc7da;
            border-radius: 14px;
            transition: 0.3s ease;
        }
        .form-control:focus {
            border-color: #ff4d6d;
            box-shadow: 0 0 10px rgba(255, 77, 109, 0.4);
            outline: none;
        }

        input[type="file"] {
            cursor: pointer;
        }

        .btn-primary {
            background: #ff5c8a;
            border: none;
            padding: 12px 0;
            border-radius: 40px;
            font-size: 1.2rem;
            font-weight: 700;
            color: white;
            width: 100%;
            margin-top: 15px;
            transition: 0.3s;
            cursor: pointer;
        }
        .btn-primary:hover {
            background: #ff3c6a;
            transform: scale(1.05);
        }

        #<%= lblMessage.ClientID %> {
            font-weight: 700;
            color: #ff3c6a;
            font-size: 1rem;
            text-align: center;
            display: block;
            margin-bottom: 15px;
        }
    </style>

    <div class="form-container">
        <h2>Add Pet Details</h2>
        <div class="paw-divider"><span>🐾</span><span>🐾</span><span>🐾</span></div>

        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <div class="form-group">
            <label>🐶 Pet Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>🐾 Breed</label>
            <asp:TextBox ID="txtBreed" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>🎂 Age</label>
            <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>❤️ Medical History</label>
            <asp:TextBox ID="txtMedicalHistory" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>🍖 Diet</label>
            <asp:TextBox ID="txtDiet" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>📸 Pet Photo</label>
            <asp:FileUpload ID="fuPhoto" runat="server" CssClass="form-control" />
        </div>

        <asp:Button ID="btnSave" runat="server" Text="Save Pet 🐾" CssClass="btn-primary" OnClick="btnSave_Click" />
    </div>
</asp:Content>
