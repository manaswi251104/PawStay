<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="AdminReports.aspx.cs" Inherits="Admin_AdminReports" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" Runat="Server">

<link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />

<style>
    * {
        margin: 0;
        padding: 0;
        box-sizing: border-box;
    }

    .report-container {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        padding: 30px 20px;
        min-height: 100vh;
    }

    .container {
        max-width: 1200px;
        margin: 0 auto;
    }

    /* Header */
    .report-header {
        background: white;
        border-radius: 10px;
        padding: 25px;
        margin-bottom: 25px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    .page-title {
        color: #667eea;
        font-size: 28px;
        font-weight: bold;
        margin-bottom: 10px;
    }

    .page-subtitle {
        color: #6c757d;
        font-size: 14px;
    }

    /* Statistics Cards */
    .row {
        display: flex;
        flex-wrap: wrap;
        margin: 0 -10px;
    }

    .col-3 {
        width: 25%;
        padding: 0 10px;
        margin-bottom: 20px;
    }

    .col-4 {
        width: 33.33%;
        padding: 0 10px;
        margin-bottom: 20px;
    }

    .stat-card {
        background: white;
        border-radius: 10px;
        padding: 25px;
        text-align: center;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
        transition: transform 0.3s;
    }

    .stat-card:hover {
        transform: translateY(-5px);
    }

    .stat-icon {
        font-size: 48px;
        margin-bottom: 15px;
    }

    .stat-number {
        font-size: 36px;
        font-weight: bold;
        color: #667eea;
        margin: 10px 0;
    }

    .stat-label {
        color: #6c757d;
        font-size: 14px;
        font-weight: 500;
    }

    /* Filter Section */
    .filter-section {
        background: #f8f9fa;
        border-radius: 10px;
        padding: 20px;
        margin: 25px 0;
    }

    .filter-section h5 {
        margin-bottom: 15px;
        color: #333;
    }

    .filter-row {
        display: flex;
        gap: 15px;
        align-items: flex-end;
    }

    .filter-col {
        flex: 1;
    }

    .form-label {
        display: block;
        margin-bottom: 5px;
        font-weight: bold;
        color: #495057;
        font-size: 14px;
    }

    .form-control, .form-select {
        width: 100%;
        padding: 10px;
        border: 1px solid #ddd;
        border-radius: 5px;
        font-size: 14px;
    }

    .btn {
        padding: 10px 20px;
        border: none;
        border-radius: 5px;
        cursor: pointer;
        font-size: 14px;
        font-weight: 600;
        transition: all 0.3s;
    }

    .btn-primary {
        background: #667eea;
        color: white;
    }

    .btn-primary:hover {
        background: #5568d3;
    }

    /* Tables */
    .chart-card {
        background: white;
        border-radius: 10px;
        padding: 25px;
        margin-bottom: 25px;
        box-shadow: 0 2px 10px rgba(0,0,0,0.1);
    }

    .chart-card h4 {
        margin-bottom: 20px;
        font-size: 20px;
    }

    .table-responsive {
        overflow-x: auto;
    }

    table {
        width: 100%;
        border-collapse: collapse;
        background: white;
    }

    table thead {
        background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
        color: white;
    }

    table th {
        padding: 15px;
        text-align: center;
        font-weight: 600;
        border: none;
    }

    table td {
        padding: 12px;
        text-align: center;
        border-bottom: 1px solid #f0f0f0;
    }

    table tr:hover {
        background: #f8f9fa;
    }

    /* Badges */
    .badge {
        display: inline-block;
        padding: 6px 12px;
        border-radius: 15px;
        font-size: 12px;
        font-weight: 600;
    }

    .badge-pending {
        background: #fff3cd;
        color: #856404;
    }

    .badge-approved,
    .badge-completed {
        background: #d4edda;
        color: #155724;
    }

    .badge-paid {
        background: #c3e6cb;
        color: #155724;
    }

    .badge-warning {
        background: #fff3cd;
        color: #856404;
    }

    .badge-success {
        background: #d4edda;
        color: #155724;
    }

    /* Progress Bar */
    .progress {
        background: #e9ecef;
        border-radius: 10px;
        height: 25px;
        overflow: hidden;
    }

    .progress-bar {
        background: #17a2b8;
        color: white;
        display: flex;
        align-items: center;
        justify-content: center;
        height: 100%;
        font-size: 12px;
        font-weight: bold;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .col-3, .col-4 {
            width: 50%;
        }

        .filter-row {
            flex-direction: column;
        }

        .filter-col {
            width: 100%;
        }
    }

    @media (max-width: 480px) {
        .col-3, .col-4 {
            width: 100%;
        }

        .stat-number {
            font-size: 28px;
        }

        .stat-icon {
            font-size: 40px;
        }
    }
</style>

<div class="report-container">
    <div class="container">
        
        <!-- Header -->
        <div class="report-header">
            <h1 class="page-title">
                <i class="fas fa-chart-line"></i> Admin Dashboard Reports
            </h1>
            <p class="page-subtitle">
                <i class="fas fa-calendar-alt"></i> Generated on: <asp:Label ID="lblReportDate" runat="server"></asp:Label>
            </p>
        </div>

        <!-- Statistics Row 1 -->
        <div class="row">
            <div class="col-3">
                <div class="stat-card">
                    <div class="stat-icon" style="color: #667eea;">
                        <i class="fas fa-users"></i>
                    </div>
                    <div class="stat-number">
                        <asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="stat-label">Total Users</div>
                </div>
            </div>

            <div class="col-3">
                <div class="stat-card">
                    <div class="stat-icon" style="color: #f093fb;">
                        <i class="fas fa-user-nurse"></i>
                    </div>
                    <div class="stat-number" style="color: #f093fb;">
                        <asp:Label ID="lblTotalCaretakers" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="stat-label">Total Caretakers</div>
                </div>
            </div>

            <div class="col-3">
                <div class="stat-card">
                    <div class="stat-icon" style="color: #4facfe;">
                        <i class="fas fa-paw"></i>
                    </div>
                    <div class="stat-number" style="color: #4facfe;">
                        <asp:Label ID="lblTotalPets" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="stat-label">Total Pets</div>
                </div>
            </div>

            <div class="col-3">
                <div class="stat-card">
                    <div class="stat-icon" style="color: #43e97b;">
                        <i class="fas fa-calendar-check"></i>
                    </div>
                    <div class="stat-number" style="color: #43e97b;">
                        <asp:Label ID="lblTotalBookings" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="stat-label">Total Bookings</div>
                </div>
            </div>
        </div>

        <!-- Statistics Row 2 -->
        <div class="row">
            <div class="col-4">
                <div class="stat-card">
                    <div class="stat-icon" style="color: #fa709a;">
                        <i class="fas fa-rupee-sign"></i>
                    </div>
                    <div class="stat-number" style="color: #fa709a;">
                        ₹<asp:Label ID="lblTotalRevenue" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="stat-label">Total Revenue</div>
                </div>
            </div>

            <div class="col-4">
                <div class="stat-card">
                    <div class="stat-icon" style="color: #ffa726;">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div class="stat-number" style="color: #ffa726;">
                        <asp:Label ID="lblPendingBookings" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="stat-label">Pending Bookings</div>
                </div>
            </div>

            <div class="col-4">
                <div class="stat-card">
                    <div class="stat-icon" style="color: #26c6da;">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div class="stat-number" style="color: #26c6da;">
                        <asp:Label ID="lblCompletedBookings" runat="server" Text="0"></asp:Label>
                    </div>
                    <div class="stat-label">Completed Bookings</div>
                </div>
            </div>
        </div>

        <!-- Filter Section -->
        <div class="filter-section">
            <h5><i class="fas fa-filter"></i> Filter Reports</h5>
            <div class="filter-row">
                <div class="filter-col">
                    <label class="form-label">From Date:</label>
                    <asp:TextBox ID="txtFromDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="filter-col">
                    <label class="form-label">To Date:</label>
                    <asp:TextBox ID="txtToDate" runat="server" TextMode="Date" CssClass="form-control"></asp:TextBox>
                </div>
                <div class="filter-col">
                    <label class="form-label">Report Type:</label>
                    <asp:DropDownList ID="ddlReportType" runat="server" CssClass="form-select">
                        <asp:ListItem Value="All">All Reports</asp:ListItem>
                        <asp:ListItem Value="Bookings">Bookings Report</asp:ListItem>
                        <asp:ListItem Value="Caretakers">Caretakers Report</asp:ListItem>
                    </asp:DropDownList>
                </div>
                <div class="filter-col">
                    <asp:Button ID="btnFilter" runat="server" Text="Apply Filter" CssClass="btn btn-primary" OnClick="btnFilter_Click" style="width:100%;" />
                </div>
            </div>
        </div>

        <!-- Recent Bookings -->
        <div class="chart-card">
            <h4 style="color: #667eea;">
                <i class="fas fa-list-alt"></i> Recent Bookings
            </h4>
            <div class="table-responsive">
                <asp:GridView ID="gvRecentBookings" runat="server" AutoGenerateColumns="False" 
                    EmptyDataText="No bookings found" GridLines="None">
                    <HeaderStyle BackColor="#667eea" ForeColor="White" Font-Bold="true" Height="50px" />
                    <RowStyle Height="45px" />
                    <AlternatingRowStyle BackColor="#f8f9fa" />
                    <Columns>
                        <asp:BoundField DataField="HireId" HeaderText="ID" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="UserName" HeaderText="User" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="CaretakerName" HeaderText="Caretaker" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="ServiceName" HeaderText="Service" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="PackageType" HeaderText="Package" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="TotalPayment" HeaderText="Amount" DataFormatString="₹{0:N0}" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="DateCreated" HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="HireStatus" HeaderText="Status" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="PaymentStatus" HeaderText="Payment" ItemStyle-HorizontalAlign="Center" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- Top Caretakers -->
        <div class="chart-card">
            <h4 style="color: #f093fb;">
                <i class="fas fa-star"></i> Top Rated Caretakers
            </h4>
            <div class="table-responsive">
                <asp:GridView ID="gvTopCaretakers" runat="server" AutoGenerateColumns="False" 
                    EmptyDataText="No caretakers found" GridLines="None">
                    <HeaderStyle BackColor="#f093fb" ForeColor="White" Font-Bold="true" Height="50px" />
                    <RowStyle Height="45px" />
                    <AlternatingRowStyle BackColor="#f8f9fa" />
                    <Columns>
                        <asp:BoundField DataField="CaretakerId" HeaderText="ID" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="Name" HeaderText="Name" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="Email" HeaderText="Email" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="Mobile" HeaderText="Mobile" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="Experience" HeaderText="Experience" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="Rating" HeaderText="Rating" DataFormatString="⭐{0}/5" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="TotalBookings" HeaderText="Bookings" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="IsApproved" HeaderText="Status" ItemStyle-HorizontalAlign="Center" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

        <!-- Monthly Revenue -->
        <div class="chart-card">
            <h4 style="color: #43e97b;">
                <i class="fas fa-chart-bar"></i> Monthly Revenue
            </h4>
            <div class="table-responsive">
                <asp:GridView ID="gvMonthlyRevenue" runat="server" AutoGenerateColumns="False" 
                    EmptyDataText="No revenue data found" GridLines="None">
                    <HeaderStyle BackColor="#43e97b" ForeColor="White" Font-Bold="true" Height="50px" />
                    <RowStyle Height="45px" />
                    <AlternatingRowStyle BackColor="#f8f9fa" />
                    <Columns>
                        <asp:BoundField DataField="Month" HeaderText="Month" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="Year" HeaderText="Year" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="TotalBookings" HeaderText="Bookings" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="TotalRevenue" HeaderText="Total" DataFormatString="₹{0:N0}" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="PendingAmount" HeaderText="Pending" DataFormatString="₹{0:N0}" ItemStyle-HorizontalAlign="Center" />
                        <asp:BoundField DataField="CompletedAmount" HeaderText="Completed" DataFormatString="₹{0:N0}" ItemStyle-HorizontalAlign="Center" />
                    </Columns>
                </asp:GridView>
            </div>
        </div>

    </div>
</div>

</asp:Content>