<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="Report.aspx.cs" Inherits="Admin_Report" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.4.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />

    <style>
        .report-container {
            width: 90%;
            margin: 20px auto;
            background: white;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .report-buttons {
            text-align: center;
            margin-bottom: 25px;
        }

        .report-buttons .btn {
            padding: 10px 20px;
            margin: 8px;
            background: #4CAF50;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 15px;
            transition: 0.3s ease;
        }

        .report-buttons .btn:hover {
            background: #3e8e41;
        }

        .grid {
            border: 1px solid #ddd;
            width: 100%;
        }

        .grid th {
            background: #4CAF50;
            color: white;
            padding: 10px;
        }

        .grid td {
            padding: 10px;
            border-bottom: 1px solid #eee;
        }
    </style>

    <div class="report-container">

        <h2>📊 Admin Reports</h2>

        <div class="report-buttons">
            <asp:Button ID="btnUsers" runat="server" Text="Users Report" CssClass="btn" OnClick="btnUsers_Click" />
            <asp:Button ID="btnCaretakers" runat="server" Text="Caretakers Report" CssClass="btn" OnClick="btnCaretakers_Click" />
            <asp:Button ID="btnBookings" runat="server" Text="Bookings Report" CssClass="btn" OnClick="btnBookings_Click" />
            <asp:Button ID="btnPayments" runat="server" Text="Payments Report" CssClass="btn" OnClick="btnPayments_Click" />
            <asp:Button ID="btnPets" runat="server" Text="Pets Report" CssClass="btn" OnClick="btnPets_Click" />
        </div>

        <asp:GridView ID="GridView1" runat="server" CssClass="grid"
            AutoGenerateColumns="true"
            GridLines="None"
            AlternatingRowStyle-BackColor="#f9f9f9">
        </asp:GridView>

    </div>

</asp:Content>
