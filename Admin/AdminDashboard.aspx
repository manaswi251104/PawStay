<%@ Page Title="Dashboard" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" 
    AutoEventWireup="true" CodeFile="~/Admin/AdminDashboard.aspx.cs" Inherits="Admin_Dashboard" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.4.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />


<style>
    /* Dashboard Hero */
    .dashboard-hero {
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.15) 0%, rgba(168, 85, 247, 0.15) 100%);
        border-radius: 24px;
        padding: 2.5rem;
        margin-bottom: 2.5rem;
        border: 1px solid rgba(59, 130, 246, 0.2);
        position: relative;
        overflow: hidden;
    }

    .dashboard-hero::before {
        content: '';
        position: absolute;
        top: -40%;
        right: -5%;
        width: 350px;
        height: 350px;
        background: radial-gradient(circle, rgba(168, 85, 247, 0.25) 0%, transparent 70%);
        border-radius: 50%;
        animation: float 10s ease-in-out infinite;
    }

    @keyframes float {
        0%, 100% { transform: translate(0, 0) rotate(0deg); }
        50% { transform: translate(-30px, -30px) rotate(10deg); }
    }

    .dashboard-hero h2 {
        font-size: 2.2rem;
        font-weight: 900;
        background: linear-gradient(135deg, #3b82f6 0%, #a855f7 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin: 0 0 0.75rem;
        position: relative;
        z-index: 1;
    }

    .dashboard-hero p {
        color: #94a3b8;
        font-size: 1.1rem;
        margin: 0 0 0.5rem;
        position: relative;
        z-index: 1;
    }

    .hero-stats {
        display: flex;
        gap: 2rem;
        margin-top: 1.5rem;
        flex-wrap: wrap;
        position: relative;
        z-index: 1;
    }

    .hero-stat-item {
        display: flex;
        align-items: center;
        gap: 0.75rem;
        padding: 0.75rem 1.5rem;
        background: rgba(15, 23, 42, 0.4);
        backdrop-filter: blur(10px);
        border-radius: 12px;
        border: 1px solid rgba(148, 163, 184, 0.2);
    }

    .hero-stat-icon {
        font-size: 1.8rem;
    }

    .hero-stat-label {
        font-size: 0.8rem;
        color: #94a3b8;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .hero-stat-value {
        font-size: 1.3rem;
        font-weight: 800;
        color: #f8fafc;
    }

    /* Stats Grid */
    .stats-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
        gap: 1.5rem;
        margin-bottom: 2.5rem;
    }

    /* Stat Card */
    .stat-card {
        background: rgba(15, 23, 42, 0.8);
        backdrop-filter: blur(20px);
        border-radius: 20px;
        padding: 2rem;
        border: 1px solid rgba(148, 163, 184, 0.1);
        position: relative;
        overflow: hidden;
        transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
        cursor: pointer;
    }

    .stat-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        right: 0;
        height: 4px;
        transition: height 0.3s ease;
    }

    .stat-card:hover {
        transform: translateY(-8px);
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
    }

    .stat-card:hover::before {
        height: 6px;
    }

    /* Card Colors */
    .stat-card.card-users::before {
        background: linear-gradient(90deg, #3b82f6, #2563eb);
    }

    .stat-card.card-caretakers::before {
        background: linear-gradient(90deg, #8b5cf6, #7c3aed);
    }

    .stat-card.card-bookings::before {
        background: linear-gradient(90deg, #06b6d4, #0891b2);
    }

    .stat-card.card-revenue::before {
        background: linear-gradient(90deg, #10b981, #059669);
    }

    .stat-card.card-pets::before {
        background: linear-gradient(90deg, #f59e0b, #d97706);
    }

    .stat-card.card-reviews::before {
        background: linear-gradient(90deg, #ec4899, #db2777);
    }

    .stat-card.card-pending::before {
        background: linear-gradient(90deg, #fbbf24, #f59e0b);
    }

    .stat-card.card-approved::before {
        background: linear-gradient(90deg, #10b981, #059669);
    }

    .stat-card.card-services::before {
        background: linear-gradient(90deg, #6366f1, #4f46e5);
    }

    /* Card Header */
    .card-header-content {
        display: flex;
        justify-content: space-between;
        align-items: flex-start;
        margin-bottom: 1.5rem;
    }

    .card-icon-wrapper {
        width: 60px;
        height: 60px;
        border-radius: 16px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 2rem;
        transition: transform 0.3s ease;
        position: relative;
    }

    .stat-card:hover .card-icon-wrapper {
        transform: scale(1.15) rotate(-5deg);
    }

    /* Icon Background Colors */
    .card-users .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(37, 99, 235, 0.2));
    }

    .card-caretakers .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(139, 92, 246, 0.2), rgba(124, 58, 237, 0.2));
    }

    .card-bookings .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(6, 182, 212, 0.2), rgba(8, 145, 178, 0.2));
    }

    .card-revenue .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(16, 185, 129, 0.2), rgba(5, 150, 105, 0.2));
    }

    .card-pets .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(245, 158, 11, 0.2), rgba(217, 119, 6, 0.2));
    }

    .card-reviews .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(236, 72, 153, 0.2), rgba(219, 39, 119, 0.2));
    }

    .card-pending .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(251, 191, 36, 0.2), rgba(245, 158, 11, 0.2));
    }

    .card-approved .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(16, 185, 129, 0.2), rgba(5, 150, 105, 0.2));
    }

    .card-services .card-icon-wrapper {
        background: linear-gradient(135deg, rgba(99, 102, 241, 0.2), rgba(79, 70, 229, 0.2));
    }

    .card-title {
        font-size: 0.9rem;
        font-weight: 600;
        color: #94a3b8;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        margin-bottom: 0.5rem;
    }

    .card-value {
        font-size: 2.5rem;
        font-weight: 900;
        color: #f8fafc;
        line-height: 1;
        margin-bottom: 1rem;
        transition: transform 0.3s ease;
    }

    .stat-card:hover .card-value {
        transform: scale(1.05);
    }

    /* Card Footer */
    .card-footer-content {
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding-top: 1rem;
        border-top: 1px solid rgba(148, 163, 184, 0.1);
        font-size: 0.85rem;
        color: #cbd5e1;
    }

    .trend-indicator {
        display: flex;
        align-items: center;
        gap: 0.4rem;
        font-weight: 600;
    }

    .trend-up {
        color: #10b981;
    }

    .trend-down {
        color: #ef4444;
    }

    /* Quick Actions */
    .quick-actions {
        background: rgba(15, 23, 42, 0.8);
        backdrop-filter: blur(20px);
        border-radius: 24px;
        padding: 2rem;
        border: 1px solid rgba(148, 163, 184, 0.1);
        margin-bottom: 2.5rem;
    }

    .quick-actions-header {
        display: flex;
        align-items: center;
        gap: 0.75rem;
        margin-bottom: 1.5rem;
    }

    .quick-actions-header h3 {
        font-size: 1.4rem;
        font-weight: 700;
        color: #f8fafc;
        margin: 0;
    }

    .quick-actions-header i {
        color: #3b82f6;
        font-size: 1.5rem;
    }

    .actions-grid {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
        gap: 1rem;
    }

    .action-btn {
        display: flex;
        align-items: center;
        gap: 0.75rem;
        padding: 1rem 1.5rem;
        background: rgba(59, 130, 246, 0.1);
        border: 1px solid rgba(59, 130, 246, 0.2);
        border-radius: 12px;
        color: #cbd5e1;
        text-decoration: none;
        font-weight: 600;
        transition: all 0.3s ease;
    }

    .action-btn:hover {
        background: rgba(59, 130, 246, 0.2);
        border-color: #3b82f6;
        color: #fff;
        transform: translateX(5px);
    }

    .action-btn i {
        font-size: 1.3rem;
        color: #3b82f6;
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

    .stat-card {
        animation: fadeInUp 0.6s ease backwards;
    }

    .stat-card:nth-child(1) { animation-delay: 0.1s; }
    .stat-card:nth-child(2) { animation-delay: 0.2s; }
    .stat-card:nth-child(3) { animation-delay: 0.3s; }
    .stat-card:nth-child(4) { animation-delay: 0.4s; }
    .stat-card:nth-child(5) { animation-delay: 0.5s; }
    .stat-card:nth-child(6) { animation-delay: 0.6s; }
    .stat-card:nth-child(7) { animation-delay: 0.7s; }
    .stat-card:nth-child(8) { animation-delay: 0.8s; }
    .stat-card:nth-child(9) { animation-delay: 0.9s; }

    /* Responsive */
    @media (max-width: 768px) {
        .dashboard-hero {
            padding: 1.5rem;
        }

        .dashboard-hero h2 {
            font-size: 1.6rem;
        }

        .hero-stats {
            flex-direction: column;
            gap: 1rem;
        }

        .stats-grid {
            grid-template-columns: 1fr;
            gap: 1rem;
        }

        .stat-card {
            padding: 1.5rem;
        }

        .card-value {
            font-size: 2rem;
        }

        .actions-grid {
            grid-template-columns: 1fr;
        }
    }
</style>

<!-- Dashboard Hero -->
<div class="dashboard-hero">
    <h2>📊 Admin Dashboard</h2>
    <p>Welcome back! Here's what's happening with PetCare today.</p>
    <div class="hero-stats">
        <div class="hero-stat-item">
            <span class="hero-stat-icon">💰</span>
            <div>
                <div class="hero-stat-label">Total Revenue</div>
                <div class="hero-stat-value">₹<asp:Label ID="lblTotalRevenue" runat="server" Text="0"></asp:Label></div>
            </div>
        </div>
        <div class="hero-stat-item">
            <span class="hero-stat-icon">📅</span>
            <div>
                <div class="hero-stat-label">Today's Bookings</div>
                <div class="hero-stat-value"><asp:Label ID="lblTodayBookings" runat="server" Text="0"></asp:Label></div>
            </div>
        </div>
    </div>
</div>

<!-- Stats Grid -->
<div class="stats-grid">
    
    <!-- Total Users -->
    <div class="stat-card card-users">
        <div class="card-header-content">
            <div>
                <div class="card-title">Total Users</div>
            </div>
            <div class="card-icon-wrapper">👥</div>
        </div>
        <div class="card-value">
            <asp:Label ID="lblTotalUsers" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>Registered users</span>
            <a href="ManageUsers.aspx" style="color: #3b82f6; text-decoration: none;">View →</a>
        </div>
    </div>

    <!-- Total Caretakers -->
    <div class="stat-card card-caretakers">
        <div class="card-header-content">
            <div>
                <div class="card-title">Total Caretakers</div>
            </div>
            <div class="card-icon-wrapper">👨‍⚕️</div>
        </div>
        <div class="card-value">
            <asp:Label ID="lblTotalCaretakers" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>Service providers</span>
            <a href="ManageCaretaker.aspx" style="color: #8b5cf6; text-decoration: none;">View →</a>
        </div>
    </div>

    <!-- Total Bookings -->
    <div class="stat-card card-bookings">
        <div class="card-header-content">
            <div>
                <div class="card-title">Total Bookings</div>
            </div>
            <div class="card-icon-wrapper">📋</div>
        </div>
        <div class="card-value">
            <asp:Label ID="lblTotalBookings" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>All time bookings</span>
        </div>
    </div>

    <!-- Total Revenue -->
    <div class="stat-card card-revenue">
        <div class="card-header-content">
            <div>
                <div class="card-title">Total Revenue</div>
            </div>
            <div class="card-icon-wrapper">💵</div>
        </div>
        <div class="card-value">
            ₹<asp:Label ID="lblTotalPayments" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>Total earnings</span>
        </div>
    </div>

    <!-- Total Pets -->
    <div class="stat-card card-pets">
        <div class="card-header-content">
            <div>
                <div class="card-title">Total Pets</div>
            </div>
            <div class="card-icon-wrapper">🐾</div>
        </div>
        <div class="card-value">
            <asp:Label ID="lblTotalPets" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>Registered pets</span>
        </div>
    </div>

    <!-- Total Reviews -->
    <div class="stat-card card-reviews">
        <div class="card-header-content">
            <div>
                <div class="card-title">Total Reviews</div>
            </div>
            <div class="card-icon-wrapper">⭐</div>
        </div>
        <div class="card-value">
            <asp:Label ID="lblTotalReviews" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>Customer feedback</span>
        </div>
    </div>

    <!-- Pending Approvals -->
    <div class="stat-card card-pending">
        <div class="card-header-content">
            <div>
                <div class="card-title">Pending Approvals</div>
            </div>
            <div class="card-icon-wrapper">⏳</div>
        </div>
        <div class="card-value">
            <asp:Label ID="lblPendingCaretakers" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>Awaiting approval</span>
            <a href="ManageCaretaker.aspx" style="color: #fbbf24; text-decoration: none;">Review →</a>
        </div>
    </div>

    <!-- Approved Caretakers -->
    <div class="stat-card card-approved">
        <div class="card-header-content">
            <div>
                <div class="card-title">Approved Caretakers</div>
            </div>
            <div class="card-icon-wrapper">✅</div>
        </div>
        <div class="card-value">
            <asp:Label ID="lblApprovedCaretakers" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>Active providers</span>
        </div>
    </div>

    <!-- Total Services -->
    <div class="stat-card card-services">
        <div class="card-header-content">
            <div>
                <div class="card-title">Total Services</div>
            </div>
            <div class="card-icon-wrapper">🛠️</div>
        </div>
        <div class="card-value">
            <asp:Label ID="lblTotalServices" runat="server" Text="0"></asp:Label>
        </div>
        <div class="card-footer-content">
            <span>Available services</span>
        </div>
    </div>

</div>

<!-- Quick Actions -->
<div class="quick-actions">
    <div class="quick-actions-header">
        <i class="bi bi-lightning-charge-fill"></i>
        <h3>Quick Actions</h3>
    </div>
    <div class="actions-grid">
        <a href="ManageUsers.aspx" class="action-btn">
            <i class="bi bi-people-fill"></i>
            Manage Users
        </a>
        <a href="ManageCaretaker.aspx" class="action-btn">
            <i class="bi bi-person-badge-fill"></i>
            Manage Caretakers
        </a>
        <a href="Report.aspx" class="action-btn">
            <i class="bi bi-bar-chart-fill"></i>
            View Reports
        </a>
        <a href="ChangePassword.aspx" class="action-btn">
            <i class="bi bi-gear-fill"></i>
            Settings
        </a>
    </div>
</div>

</asp:Content>