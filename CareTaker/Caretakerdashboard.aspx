<%@ Page Title="" Language="C#" MasterPageFile="~/CareTaker/CareTakerMasterPage.master" AutoEventWireup="true" CodeFile="Caretakerdashboard.aspx.cs" Inherits="CareTaker_Caretakerdashboard" %>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <style>
        /* Dashboard Hero */
        .dashboard-hero {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            border-radius: 24px;
            padding: 2rem;
            margin-bottom: 2.5rem;
            border: 1px solid rgba(102, 126, 234, 0.2);
            position: relative;
            overflow: hidden;
        }

        .dashboard-hero::before {
            content: '';
            position: absolute;
            top: -30%;
            right: -5%;
            width: 250px;
            height: 250px;
            background: radial-gradient(circle, rgba(252, 92, 125, 0.2) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 8s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translate(0, 0) scale(1); }
            50% { transform: translate(-20px, -20px) scale(1.1); }
        }

        .dashboard-hero h2 {
            font-size: 2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin: 0 0 0.5rem;
            position: relative;
            z-index: 1;
        }

        .dashboard-hero p {
            color: #6b7280;
            font-size: 1rem;
            margin: 0;
            position: relative;
            z-index: 1;
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(280px, 1fr));
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        /* Dashboard Card Base */
        .dashboard-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(0, 0, 0, 0.05);
            position: relative;
            overflow: hidden;
            transition: all 0.4s cubic-bezier(0.175, 0.885, 0.32, 1.275);
            cursor: pointer;
            min-height: 200px;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }

        .dashboard-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            transition: height 0.3s ease;
        }

        .dashboard-card:hover {
            transform: translateY(-8px);
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.15);
        }

        .dashboard-card:hover::before {
            height: 8px;
        }

        /* Card Header */
        .card-header-content {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 1.5rem;
        }

        .card-icon {
            width: 60px;
            height: 60px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.8rem;
            transition: transform 0.3s ease;
        }

        .dashboard-card:hover .card-icon {
            transform: scale(1.1) rotate(5deg);
        }

        .card-title {
            font-size: 0.95rem;
            font-weight: 600;
            color: #6b7280;
            margin: 0;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        /* Card Value */
        .card-value {
            font-size: 3rem;
            font-weight: 800;
            line-height: 1;
            margin: 0;
            transition: transform 0.3s ease;
        }

        .dashboard-card:hover .card-value {
            transform: scale(1.05);
        }

        /* Card Footer */
        .card-footer-content {
            display: flex;
            align-items: center;
            gap: 0.5rem;
            font-size: 0.85rem;
            margin-top: 1rem;
            padding-top: 1rem;
            border-top: 1px solid rgba(0, 0, 0, 0.08);
        }

        .trend-indicator {
            display: flex;
            align-items: center;
            gap: 0.25rem;
            font-weight: 600;
        }

        /* Individual Card Styles */
        .card-total {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }

        .card-total::before {
            background: linear-gradient(90deg, #fc5c7d, #6a82fb);
        }

        .card-total .card-icon {
            background: rgba(255, 255, 255, 0.2);
        }

        .card-total .card-title {
            color: rgba(255, 255, 255, 0.9);
        }

        .card-total .card-footer-content {
            border-top-color: rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.9);
        }

        .card-pending {
            background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%);
            color: white;
        }

        .card-pending::before {
            background: linear-gradient(90deg, #fcd34d, #f59e0b);
        }

        .card-pending .card-icon {
            background: rgba(255, 255, 255, 0.2);
        }

        .card-pending .card-title {
            color: rgba(255, 255, 255, 0.9);
        }

        .card-pending .card-footer-content {
            border-top-color: rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.9);
        }

        .card-accepted {
            background: linear-gradient(135deg, #06b6d4 0%, #0891b2 100%);
            color: white;
        }

        .card-accepted::before {
            background: linear-gradient(90deg, #22d3ee, #0891b2);
        }

        .card-accepted .card-icon {
            background: rgba(255, 255, 255, 0.2);
        }

        .card-accepted .card-title {
            color: rgba(255, 255, 255, 0.9);
        }

        .card-accepted .card-footer-content {
            border-top-color: rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.9);
        }

        .card-cancelled {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: white;
        }

        .card-cancelled::before {
            background: linear-gradient(90deg, #f87171, #dc2626);
        }

        .card-cancelled .card-icon {
            background: rgba(255, 255, 255, 0.2);
        }

        .card-cancelled .card-title {
            color: rgba(255, 255, 255, 0.9);
        }

        .card-cancelled .card-footer-content {
            border-top-color: rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.9);
        }

        .card-completed {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: white;
        }

        .card-completed::before {
            background: linear-gradient(90deg, #34d399, #059669);
        }

        .card-completed .card-icon {
            background: rgba(255, 255, 255, 0.2);
        }

        .card-completed .card-title {
            color: rgba(255, 255, 255, 0.9);
        }

        .card-completed .card-footer-content {
            border-top-color: rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.9);
        }

        .card-pending-dates {
            background: linear-gradient(135deg, #1f2937 0%, #111827 100%);
            color: white;
        }

        .card-pending-dates::before {
            background: linear-gradient(90deg, #374151, #111827);
        }

        .card-pending-dates .card-icon {
            background: rgba(255, 255, 255, 0.2);
        }

        .card-pending-dates .card-title {
            color: rgba(255, 255, 255, 0.9);
        }

        .card-pending-dates .card-footer-content {
            border-top-color: rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.9);
        }

        .card-completed-dates {
            background: linear-gradient(135deg, #8b5cf6 0%, #7c3aed 100%);
            color: white;
        }

        .card-completed-dates::before {
            background: linear-gradient(90deg, #a78bfa, #7c3aed);
        }

        .card-completed-dates .card-icon {
            background: rgba(255, 255, 255, 0.2);
        }

        .card-completed-dates .card-title {
            color: rgba(255, 255, 255, 0.9);
        }

        .card-completed-dates .card-footer-content {
            border-top-color: rgba(255, 255, 255, 0.2);
            color: rgba(255, 255, 255, 0.9);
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

        .dashboard-card {
            animation: fadeInUp 0.6s ease backwards;
        }

        .dashboard-card:nth-child(1) { animation-delay: 0.1s; }
        .dashboard-card:nth-child(2) { animation-delay: 0.2s; }
        .dashboard-card:nth-child(3) { animation-delay: 0.3s; }
        .dashboard-card:nth-child(4) { animation-delay: 0.4s; }
        .dashboard-card:nth-child(5) { animation-delay: 0.5s; }
        .dashboard-card:nth-child(6) { animation-delay: 0.6s; }
        .dashboard-card:nth-child(7) { animation-delay: 0.7s; }

        /* Responsive */
        @media (max-width: 768px) {
            .dashboard-hero {
                padding: 1.5rem;
            }

            .dashboard-hero h2 {
                font-size: 1.5rem;
            }

            .stats-grid {
                grid-template-columns: 1fr;
                gap: 1rem;
            }

            .dashboard-card {
                min-height: 180px;
                padding: 1.5rem;
            }

            .card-value {
                font-size: 2.5rem;
            }

            .card-icon {
                width: 50px;
                height: 50px;
                font-size: 1.5rem;
            }
        }

        /* Label Styling */
        .card-value-label {
            font-size: 3rem;
            font-weight: 800;
            line-height: 1;
            display: block;
        }
        .card-total-earnings {
    background: linear-gradient(135deg, #f97316 0%, #f43f5e 100%);
    color: white;
}

.card-total-earnings::before {
    background: linear-gradient(90deg, #fb923c, #f43f5e);
}

.card-total-earnings .card-icon {
    background: rgba(255, 255, 255, 0.2);
}

.card-total-earnings .card-title {
    color: rgba(255, 255, 255, 0.9);
}

.card-total-earnings .card-footer-content {
    border-top-color: rgba(255, 255, 255, 0.2);
    color: rgba(255, 255, 255, 0.9);
}
    </style>

    <!-- Dashboard Hero -->
   <%-- <div class="dashboard-hero">
        <h2>📊 Dashboard Overview</h2>
        <p>Track your bookings and performance at a glance</p>
    </div>--%>

    <!-- Stats Grid -->
    <div class="stats-grid">
        
        <!-- Total Bookings Card -->
        <div class="dashboard-card card-total">
            <div>
                <div class="card-header-content">
                    <div>
                        <h4 class="card-title">Total Bookings</h4>
                    </div>
                    <div class="card-icon">
                        📋
                    </div>
                </div>
                <asp:Label ID="lblTotalHires" runat="server" CssClass="card-value-label"></asp:Label>
            </div>
            <div class="card-footer-content">
                <span>All-time bookings</span>
            </div>
        </div>
        <div class="dashboard-card card-total-earnings">
    <div>
        <div class="card-header-content">
            <div>
                <h4 class="card-title">Total Earnings</h4>
            </div>
            <div class="card-icon">
                💰
            </div>
        </div>
        <asp:Label ID="lblTotalEarnings" runat="server" CssClass="card-value-label"></asp:Label>
    </div>
    <div class="card-footer-content">
        <span>All-time earnings</span>
    </div>
</div>
        <!-- Pending Card -->
        <div class="dashboard-card card-pending">
            <div>
                <div class="card-header-content">
                    <div>
                        <h4 class="card-title">Pending</h4>
                    </div>
                    <div class="card-icon">
                        ⏳
                    </div>
                </div>
                <asp:Label ID="lblPending" runat="server" CssClass="card-value-label"></asp:Label>
            </div>
            <div class="card-footer-content">
                <span>Awaiting response</span>
            </div>
        </div>

        <!-- Accepted Card -->
        <div class="dashboard-card card-accepted">
            <div>
                <div class="card-header-content">
                    <div>
                        <h4 class="card-title">Accepted</h4>
                    </div>
                    <div class="card-icon">
                        ✅
                    </div>
                </div>
                <asp:Label ID="lblAccepted" runat="server" CssClass="card-value-label"></asp:Label>
            </div>
            <div class="card-footer-content">
                <span>Confirmed bookings</span>
            </div>
        </div>

        <!-- Cancelled Card -->
        <div class="dashboard-card card-cancelled">
            <div>
                <div class="card-header-content">
                    <div>
                        <h4 class="card-title">Cancelled</h4>
                    </div>
                    <div class="card-icon">
                        ❌
                    </div>
                </div>
                <asp:Label ID="lblCancelled" runat="server" CssClass="card-value-label"></asp:Label>
            </div>
            <div class="card-footer-content">
                <span>Declined or cancelled</span>
            </div>
        </div>

        <!-- Completed Card -->
        <div class="dashboard-card card-completed">
            <div>
                <div class="card-header-content">
                    <div>
                        <h4 class="card-title">Completed</h4>
                    </div>
                    <div class="card-icon">
                        🎉
                    </div>
                </div>
                <asp:Label ID="lblCompleted" runat="server" CssClass="card-value-label"></asp:Label>
            </div>
            <div class="card-footer-content">
                <span>Successfully finished</span>
            </div>
        </div>

        <!-- Pending Work Dates Card -->
        <div class="dashboard-card card-pending-dates">
            <div>
                <div class="card-header-content">
                    <div>
                        <h4 class="card-title">Pending Work Dates</h4>
                    </div>
                    <div class="card-icon">
                        📅
                    </div>
                </div>
                <asp:Label ID="lblPendingDates" runat="server" CssClass="card-value-label"></asp:Label>
            </div>
            <div class="card-footer-content">
                <span>Upcoming scheduled dates</span>
            </div>
        </div>

        <!-- Completed Work Dates Card -->
        <div class="dashboard-card card-completed-dates">
            <div>
                <div class="card-header-content">
                    <div>
                        <h4 class="card-title">Completed Work Dates</h4>
                    </div>
                    <div class="card-icon">
                        ✔️
                    </div>
                </div>
                <asp:Label ID="lblCompletedDates" runat="server" CssClass="card-value-label"></asp:Label>
            </div>
            <div class="card-footer-content">
                <span>Finished work dates</span>
            </div>
        </div>

    </div>

    <script>
        // Add pulse animation to cards on load
        document.addEventListener('DOMContentLoaded', function() {
            const cards = document.querySelectorAll('.dashboard-card');
            
            cards.forEach((card, index) => {
                setTimeout(() => {
                    card.style.opacity = '1';
                }, index * 100);
            });
        });
    </script>
</asp:Content>