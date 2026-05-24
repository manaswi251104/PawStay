<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="ManageUsers.aspx.cs" Inherits="Admin_ManageUsers" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.4.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />


<style>
    /* Page Hero */
    .page-hero {
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.1) 0%, rgba(168, 85, 247, 0.1) 100%);
        border-radius: 24px;
        padding: 2rem;
        margin-bottom: 2rem;
        border: 1px solid rgba(59, 130, 246, 0.2);
        position: relative;
        overflow: hidden;
    }

    .page-hero::before {
        content: '';
        position: absolute;
        top: -50%;
        left: -10%;
        width: 300px;
        height: 300px;
        background: radial-gradient(circle, rgba(168, 85, 247, 0.2) 0%, transparent 70%);
        border-radius: 50%;
        animation: float 8s ease-in-out infinite;
    }

    @keyframes float {
        0%, 100% { transform: translate(0, 0) rotate(0deg); }
        50% { transform: translate(20px, -20px) rotate(5deg); }
    }

    .page-hero h2 {
        font-size: 2rem;
        font-weight: 800;
        background: linear-gradient(135deg, #3b82f6 0%, #a855f7 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
        margin: 0 0 0.5rem;
        position: relative;
        z-index: 1;
    }

    .page-hero p {
        color: #94a3b8;
        font-size: 1rem;
        margin: 0;
        position: relative;
        z-index: 1;
    }

    /* Stats Bar */
    .stats-bar {
        display: grid;
        grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
        gap: 1rem;
        margin-bottom: 2rem;
    }

    .stat-card {
        background: rgba(15, 23, 42, 0.6);
        backdrop-filter: blur(10px);
        border-radius: 16px;
        padding: 1.5rem;
        border: 1px solid rgba(148, 163, 184, 0.1);
        transition: all 0.3s ease;
        position: relative;
        overflow: hidden;
    }

    .stat-card::before {
        content: '';
        position: absolute;
        top: 0;
        left: 0;
        width: 100%;
        height: 3px;
        background: linear-gradient(90deg, #3b82f6, #a855f7);
    }

    .stat-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 10px 30px rgba(59, 130, 246, 0.2);
        border-color: rgba(59, 130, 246, 0.3);
    }

    .stat-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 0.75rem;
    }

    .stat-icon {
        width: 45px;
        height: 45px;
        border-radius: 12px;
        display: flex;
        align-items: center;
        justify-content: center;
        font-size: 1.5rem;
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.2), rgba(168, 85, 247, 0.2));
    }

    .stat-label {
        font-size: 0.85rem;
        color: #94a3b8;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
    }

    .stat-value {
        font-size: 2rem;
        font-weight: 800;
        background: linear-gradient(135deg, #3b82f6 0%, #a855f7 100%);
        -webkit-background-clip: text;
        -webkit-text-fill-color: transparent;
        background-clip: text;
    }

    /* Table Card */
    .table-card {
        background: rgba(15, 23, 42, 0.8);
        backdrop-filter: blur(20px);
        border-radius: 24px;
        padding: 2rem;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.4);
        border: 1px solid rgba(148, 163, 184, 0.1);
        overflow: hidden;
    }

    .table-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 1.5rem;
        padding-bottom: 1rem;
        border-bottom: 1px solid rgba(148, 163, 184, 0.1);
        flex-wrap: wrap;
        gap: 1rem;
    }

    .table-title {
        font-size: 1.3rem;
        font-weight: 700;
        color: #f8fafc;
        display: flex;
        align-items: center;
        gap: 0.5rem;
    }

    .table-title i {
        color: #3b82f6;
        font-size: 1.5rem;
    }

    /* Filter Buttons */
    .filter-group {
        display: flex;
        gap: 0.5rem;
        flex-wrap: wrap;
    }

    .filter-btn {
        padding: 0.6rem 1.2rem;
        border-radius: 10px;
        border: 1px solid rgba(148, 163, 184, 0.2);
        background: rgba(15, 23, 42, 0.6);
        color: #cbd5e1;
        font-size: 0.85rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .filter-btn:hover,
    .filter-btn.active {
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.3), rgba(168, 85, 247, 0.3));
        border-color: #3b82f6;
        color: #fff;
    }

    /* Search Box */
    .search-box {
        position: relative;
        flex: 1;
        min-width: 250px;
        max-width: 400px;
    }

    .search-box input {
        width: 100%;
        padding: 0.75rem 1rem 0.75rem 2.5rem;
        border: 2px solid rgba(148, 163, 184, 0.2);
        border-radius: 12px;
        background: rgba(15, 23, 42, 0.6);
        color: #f8fafc;
        font-size: 0.9rem;
        transition: all 0.3s ease;
    }

    .search-box input:focus {
        outline: none;
        border-color: #3b82f6;
        box-shadow: 0 0 0 4px rgba(59, 130, 246, 0.1);
    }

    .search-box i {
        position: absolute;
        left: 1rem;
        top: 50%;
        transform: translateY(-50%);
        color: #94a3b8;
    }

    /* Table Wrapper */
    .table-wrapper {
        overflow-x: auto;
        border-radius: 12px;
    }

    .table-wrapper::-webkit-scrollbar {
        height: 8px;
    }

    .table-wrapper::-webkit-scrollbar-track {
        background: rgba(148, 163, 184, 0.1);
        border-radius: 4px;
    }

    .table-wrapper::-webkit-scrollbar-thumb {
        background: linear-gradient(90deg, #3b82f6, #a855f7);
        border-radius: 4px;
    }

    /* Table Styling */
    .users-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0;
        min-width: 1000px;
    }

    .users-table thead {
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.2) 0%, rgba(168, 85, 247, 0.2) 100%);
        position: sticky;
        top: 0;
        z-index: 10;
    }

    .users-table th {
        padding: 1rem;
        text-align: left;
        font-size: 0.85rem;
        font-weight: 700;
        color: #f8fafc;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        border-bottom: 2px solid rgba(59, 130, 246, 0.3);
    }

    .users-table td {
        padding: 1rem;
        font-size: 0.9rem;
        color: #cbd5e1;
        border-bottom: 1px solid rgba(148, 163, 184, 0.1);
        background: rgba(15, 23, 42, 0.4);
    }

    .users-table tbody tr {
        transition: all 0.3s ease;
    }

    .users-table tbody tr:hover {
        background: rgba(59, 130, 246, 0.1);
        transform: scale(1.005);
    }

    /* User Profile Cell */
    .user-profile {
        display: flex;
        align-items: center;
        gap: 1rem;
    }

    .user-avatar {
        width: 50px;
        height: 50px;
        border-radius: 12px;
        object-fit: cover;
        border: 2px solid rgba(59, 130, 246, 0.3);
        transition: all 0.3s ease;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
    }

    .user-avatar:hover {
        transform: scale(1.15);
        border-color: #3b82f6;
        box-shadow: 0 8px 24px rgba(59, 130, 246, 0.4);
    }

    .user-info {
        display: flex;
        flex-direction: column;
    }

    .user-name {
        font-weight: 700;
        color: #f8fafc;
        font-size: 0.95rem;
    }

    .user-email {
        font-size: 0.8rem;
        color: #94a3b8;
    }

    /* Role Badge */
    .role-badge {
        display: inline-block;
        padding: 0.4rem 0.8rem;
        border-radius: 8px;
        font-size: 0.8rem;
        font-weight: 600;
        text-transform: uppercase;
    }

    .role-user {
        background: rgba(59, 130, 246, 0.2);
        color: #3b82f6;
        border: 1px solid rgba(59, 130, 246, 0.3);
    }

    .role-admin {
        background: rgba(168, 85, 247, 0.2);
        color: #a855f7;
        border: 1px solid rgba(168, 85, 247, 0.3);
    }

    /* Status Badge */
    .status-badge {
        display: inline-flex;
        align-items: center;
        gap: 0.4rem;
        padding: 0.4rem 0.8rem;
        border-radius: 8px;
        font-size: 0.8rem;
        font-weight: 600;
    }

    .status-verified {
        background: rgba(16, 185, 129, 0.2);
        color: #10b981;
        border: 1px solid rgba(16, 185, 129, 0.3);
    }

    .status-unverified {
        background: rgba(251, 191, 36, 0.2);
        color: #fbbf24;
        border: 1px solid rgba(251, 191, 36, 0.3);
    }

    .status-indicator {
        width: 6px;
        height: 6px;
        border-radius: 50%;
        animation: pulse 2s ease-in-out infinite;
    }

    .status-verified .status-indicator {
        background: #10b981;
        box-shadow: 0 0 8px #10b981;
    }

    .status-unverified .status-indicator {
        background: #fbbf24;
        box-shadow: 0 0 8px #fbbf24;
    }

    @keyframes pulse {
        0%, 100% { opacity: 1; transform: scale(1); }
        50% { opacity: 0.6; transform: scale(1.2); }
    }

    /* Action Button */
    .action-btn {
        padding: 0.6rem 1.2rem;
        border-radius: 10px;
        border: none;
        font-size: 0.85rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .btn-verify {
        background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        color: #fff;
        box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
    }

    .btn-verify:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(16, 185, 129, 0.5);
    }

    .btn-unverify {
        background: linear-gradient(135deg, #f59e0b 0%, #d97706 100%);
        color: #fff;
        box-shadow: 0 4px 15px rgba(245, 158, 11, 0.3);
    }

    .btn-unverify:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(245, 158, 11, 0.5);
    }

    /* Date Display */
    .date-display {
        display: flex;
        flex-direction: column;
        gap: 0.2rem;
    }

    .date-value {
        font-weight: 600;
        color: #f8fafc;
    }

    .date-time {
        font-size: 0.75rem;
        color: #94a3b8;
    }

    /* Location Display */
    .location-display {
        display: flex;
        align-items: center;
        gap: 0.4rem;
    }

    .location-display i {
        color: #3b82f6;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .page-hero {
            padding: 1.5rem;
        }

        .page-hero h2 {
            font-size: 1.5rem;
        }

        .stats-bar {
            grid-template-columns: 1fr;
        }

        .table-card {
            padding: 1rem;
        }

        .table-header {
            flex-direction: column;
            align-items: stretch;
        }

        .search-box {
            max-width: 100%;
        }

        .filter-group {
            width: 100%;
            justify-content: center;
        }
    }
</style>

<!-- Page Hero -->
<%--<div class="page-hero">
    <h2>👤 Manage Users</h2>
    <p>View and manage user accounts and verification status</p>
</div>--%>

<!-- Stats Bar -->
<div class="stats-bar">
    <div class="stat-card">
        <div class="stat-header">
            <div class="stat-label">Total Users</div>
            <div class="stat-icon">👥</div>
        </div>
        <div class="stat-value" id="totalUsers">0</div>
    </div>
    <div class="stat-card">
        <div class="stat-header">
            <div class="stat-label">Verified</div>
            <div class="stat-icon">✅</div>
        </div>
        <div class="stat-value" id="verifiedUsers">0</div>
    </div>
    <div class="stat-card">
        <div class="stat-header">
            <div class="stat-label">Unverified</div>
            <div class="stat-icon">⏳</div>
        </div>
        <div class="stat-value" id="unverifiedUsers">0</div>
    </div>
</div>

<!-- Table Card -->
<div class="table-card">
    <div class="table-header">
        <div class="table-title">
            <i class="bi bi-people-fill"></i>
            User Directory
        </div>

        <div class="filter-group">
            <button class="filter-btn active" data-filter="all">All Users</button>
            <button class="filter-btn" data-filter="verified">Verified</button>
            <button class="filter-btn" data-filter="unverified">Unverified</button>
        </div>

        <div class="search-box">
            <i class="bi bi-search"></i>
            <input type="text" id="searchInput" placeholder="Search users..." />
        </div>
    </div>

    <div class="table-wrapper">
        <asp:Repeater ID="rptUsers" runat="server" OnItemCommand="rptUsers_ItemCommand">
            <HeaderTemplate>
                <table class="users-table">
                    <thead>
                        <tr>
                            <th>ID</th>
                            <th>User</th>
                            <th>Phone</th>
                            <th>Location</th>
                            <th>Role</th>
                            <th>Joined</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
            </HeaderTemplate>
            <ItemTemplate>
                <tr class="user-row" data-verified='<%# Eval("IsVerified") != null && Eval("IsVerified").ToString().Equals("Checked", StringComparison.OrdinalIgnoreCase) ? "true" : "false" %>'>
                    <td><strong>#<%# Eval("UserId") %></strong></td>
                    
                    <td>
                        <div class="user-profile">
                            <img src='<%# ResolveUrl("~/Uploads/Users/" + Eval("Photo")) %>' 
                                 class="user-avatar" alt="Avatar" />
                            <div class="user-info">
                                <span class="user-name"><%# Eval("FullName") %></span>
                                <span class="user-email"><%# Eval("Email") %></span>
                            </div>
                        </div>
                    </td>
                    
                    <td><%# Eval("Phone") %></td>
                    
                    <td>
                        <div class="location-display">
                            <i class="bi bi-geo-alt-fill"></i>
                            <%# Eval("Location") %>
                        </div>
                    </td>
                    
                    <td>
                        <span class='<%# Eval("Role").ToString().ToLower() == "admin" ? "role-badge role-admin" : "role-badge role-user" %>'>
                            <%# Eval("Role") %>
                        </span>
                    </td>
                    
                    <td>
                        <div class="date-display">
                            <span class="date-value"><%# Eval("CreatedAt", "{0:dd MMM yyyy}") %></span>
                            <span class="date-time"><%# Eval("CreatedAt", "{0:hh:mm tt}") %></span>
                        </div>
                    </td>
                    
                    <td>
                        <span class='<%# Eval("IsVerified") != null && Eval("IsVerified").ToString().Equals("Checked", StringComparison.OrdinalIgnoreCase) ? "status-badge status-verified" : "status-badge status-unverified" %>'>
                            <span class="status-indicator"></span>
                            <%# Eval("IsVerified") != null && Eval("IsVerified").ToString().Equals("Checked", StringComparison.OrdinalIgnoreCase) ? "Verified" : "Unverified" %>
                        </span>
                    </td>
                    
                    <td>
                        <asp:Button ID="btnToggleVerify" runat="server"
                            CommandName="ToggleVerify"
                            CommandArgument='<%# Eval("UserId") %>'
                            Text='<%# Eval("IsVerified") != null && Eval("IsVerified").ToString().Equals("Checked", StringComparison.OrdinalIgnoreCase) ? "✖ Unverify" : "✓ Verify" %>'
                            CssClass='<%# Eval("IsVerified") != null && Eval("IsVerified").ToString().Equals("Checked", StringComparison.OrdinalIgnoreCase) ? "action-btn btn-unverify" : "action-btn btn-verify" %>' />
                    </td>
                </tr>
            </ItemTemplate>
            <FooterTemplate>
                    </tbody>
                </table>
            </FooterTemplate>
        </asp:Repeater>
    </div>
</div>

<script>
    // Update stats
    function updateStats() {
        const rows = document.querySelectorAll('.user-row');
        const total = rows.length;
        const verified = Array.from(rows).filter(row => row.dataset.verified === 'true').length;
        const unverified = total - verified;
        
        document.getElementById('totalUsers').textContent = total;
        document.getElementById('verifiedUsers').textContent = verified;
        document.getElementById('unverifiedUsers').textContent = unverified;
    }

    // Filter functionality
    document.querySelectorAll('.filter-btn').forEach(btn => {
        btn.addEventListener('click', function() {
            // Update active state
            document.querySelectorAll('.filter-btn').forEach(b => b.classList.remove('active'));
            this.classList.add('active');
            
            const filter = this.dataset.filter;
            const rows = document.querySelectorAll('.user-row');
            
            rows.forEach(row => {
                if (filter === 'all') {
                    row.style.display = '';
                } else if (filter === 'verified') {
                    row.style.display = row.dataset.verified === 'true' ? '' : 'none';
                } else if (filter === 'unverified') {
                    row.style.display = row.dataset.verified === 'false' ? '' : 'none';
                }
            });
        });
    });

    // Search functionality
    document.getElementById('searchInput').addEventListener('input', function(e) {
        const searchTerm = e.target.value.toLowerCase();
        const rows = document.querySelectorAll('.user-row');
        
        rows.forEach(row => {
            const text = row.textContent.toLowerCase();
            row.style.display = text.includes(searchTerm) ? '' : 'none';
        });
    });

    // Initialize
    document.addEventListener('DOMContentLoaded', updateStats);
</script>

</asp:Content>