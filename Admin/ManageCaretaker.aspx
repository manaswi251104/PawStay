<%@ Page Title="Manage Caretakers" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master"
    AutoEventWireup="true" CodeFile="ManageCaretaker.aspx.cs" Inherits="Admin_ManageCaretaker" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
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
        right: -10%;
        width: 300px;
        height: 300px;
        background: radial-gradient(circle, rgba(168, 85, 247, 0.2) 0%, transparent 70%);
        border-radius: 50%;
        animation: float 8s ease-in-out infinite;
    }

    @keyframes float {
        0%, 100% { transform: translate(0, 0); }
        50% { transform: translate(-20px, -20px); }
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
        grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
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
    }

    .stat-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 10px 30px rgba(59, 130, 246, 0.2);
        border-color: rgba(59, 130, 246, 0.3);
    }

    .stat-label {
        font-size: 0.85rem;
        color: #94a3b8;
        font-weight: 600;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        margin-bottom: 0.5rem;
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

    /* Search Bar */
    .search-box {
        position: relative;
        width: 300px;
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
        font-size: 1rem;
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
    .custom-table {
        width: 100%;
        border-collapse: separate;
        border-spacing: 0;
        min-width: 1200px;
    }

    .custom-table thead {
        background: linear-gradient(135deg, rgba(59, 130, 246, 0.2) 0%, rgba(168, 85, 247, 0.2) 100%);
        position: sticky;
        top: 0;
        z-index: 10;
    }

    .custom-table th {
        padding: 1rem;
        text-align: left;
        font-size: 0.85rem;
        font-weight: 700;
        color: #f8fafc;
        text-transform: uppercase;
        letter-spacing: 0.5px;
        border-bottom: 2px solid rgba(59, 130, 246, 0.3);
    }

    .custom-table td {
        padding: 1rem;
        font-size: 0.9rem;
        color: #cbd5e1;
        border-bottom: 1px solid rgba(148, 163, 184, 0.1);
        background: rgba(15, 23, 42, 0.4);
    }

    .custom-table tbody tr {
        transition: all 0.3s ease;
    }

    .custom-table tbody tr:hover {
        background: rgba(59, 130, 246, 0.1);
        transform: scale(1.01);
    }

    /* Profile Image */
    .profile-img {
        width: 60px;
        height: 60px;
        border-radius: 12px;
        object-fit: cover;
        border: 2px solid rgba(59, 130, 246, 0.3);
        cursor: pointer;
        transition: all 0.3s ease;
        box-shadow: 0 4px 12px rgba(0, 0, 0, 0.3);
    }

    .profile-img:hover {
        transform: scale(1.1);
        border-color: #3b82f6;
        box-shadow: 0 8px 24px rgba(59, 130, 246, 0.4);
    }

    /* Document Image */
    .doc-img {
        width: 50px;
        height: 50px;
        border-radius: 8px;
        object-fit: cover;
        border: 2px solid rgba(168, 85, 247, 0.3);
        cursor: pointer;
        transition: all 0.3s ease;
    }

    .doc-img:hover {
        transform: scale(1.15);
        border-color: #a855f7;
        box-shadow: 0 4px 16px rgba(168, 85, 247, 0.5);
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

    .status-approved {
        background: rgba(16, 185, 129, 0.2);
        color: #10b981;
        border: 1px solid rgba(16, 185, 129, 0.3);
    }

    .status-pending {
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

    .status-approved .status-indicator {
        background: #10b981;
        box-shadow: 0 0 8px #10b981;
    }

    .status-pending .status-indicator {
        background: #fbbf24;
        box-shadow: 0 0 8px #fbbf24;
    }

    /* Rating Stars */
    .rating-display {
        display: flex;
        align-items: center;
        gap: 0.3rem;
    }

    .rating-stars {
        color: #fbbf24;
        font-size: 1rem;
    }

    .rating-value {
        font-weight: 700;
        color: #f8fafc;
        margin-left: 0.3rem;
    }

    /* Action Buttons */
    .action-buttons {
        display: flex;
        gap: 0.5rem;
    }

    .action-btn {
        padding: 0.6rem 1.2rem;
        border-radius: 10px;
        border: none;
        font-size: 0.85rem;
        font-weight: 600;
        cursor: pointer;
        transition: all 0.3s ease;
        display: inline-flex;
        align-items: center;
        gap: 0.4rem;
    }

    .btn-approve {
        background: linear-gradient(135deg, #10b981 0%, #059669 100%);
        color: #fff;
        box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
    }

    .btn-approve:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(16, 185, 129, 0.5);
    }

    .btn-reject {
        background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
        color: #fff;
        box-shadow: 0 4px 15px rgba(239, 68, 68, 0.3);
    }

    .btn-reject:hover {
        transform: translateY(-2px);
        box-shadow: 0 6px 20px rgba(239, 68, 68, 0.5);
    }

    /* Modal */
    #imageModal {
        display: none;
        position: fixed;
        z-index: 10000;
        left: 0;
        top: 0;
        width: 100%;
        height: 100%;
        background: rgba(0, 0, 0, 0.95);
        backdrop-filter: blur(10px);
        justify-content: center;
        align-items: center;
        animation: fadeIn 0.3s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; }
        to { opacity: 1; }
    }

    #imageModalContent {
        max-width: 90%;
        max-height: 90%;
        border-radius: 16px;
        box-shadow: 0 20px 60px rgba(0, 0, 0, 0.8);
        animation: zoomIn 0.3s ease;
    }

    @keyframes zoomIn {
        from { transform: scale(0.8); opacity: 0; }
        to { transform: scale(1); opacity: 1; }
    }

    #imageModalClose {
        position: absolute;
        top: 30px;
        right: 40px;
        font-size: 3rem;
        font-weight: 300;
        color: #fff;
        cursor: pointer;
        transition: all 0.3s ease;
        z-index: 10001;
        width: 50px;
        height: 50px;
        display: flex;
        align-items: center;
        justify-content: center;
        background: rgba(239, 68, 68, 0.2);
        border-radius: 50%;
        backdrop-filter: blur(10px);
    }

    #imageModalClose:hover {
        background: rgba(239, 68, 68, 0.4);
        transform: rotate(90deg);
    }

    /* Empty State */
    .empty-state {
        text-align: center;
        padding: 4rem 2rem;
        color: #94a3b8;
    }

    .empty-state i {
        font-size: 5rem;
        margin-bottom: 1.5rem;
        opacity: 0.3;
    }

    .empty-state h4 {
        color: #cbd5e1;
        font-weight: 600;
        margin-bottom: 0.5rem;
    }

    /* Responsive */
    @media (max-width: 768px) {
        .page-hero {
            padding: 1.5rem;
        }

        .page-hero h2 {
            font-size: 1.5rem;
        }

        .table-card {
            padding: 1rem;
        }

        .table-header {
            flex-direction: column;
            gap: 1rem;
            align-items: stretch;
        }

        .search-box {
            width: 100%;
        }

        .stats-bar {
            grid-template-columns: 1fr;
        }

        #imageModalClose {
            top: 15px;
            right: 15px;
            font-size: 2rem;
            width: 40px;
            height: 40px;
        }
    }

    /* Loading Animation */
    @keyframes pulse {
        0%, 100% { opacity: 1; transform: scale(1); }
        50% { opacity: 0.7; transform: scale(1.05); }
    }
</style>

<!-- Page Hero -->
<%--<div class="page-hero">
    <h2>👥 Manage Caretakers</h2>
    <p>Review and approve caretaker applications</p>
</div>--%>

<!-- Stats Bar -->
<div class="stats-bar">
    <div class="stat-card">
        <div class="stat-label">Total Caretakers</div>
        <div class="stat-value" id="totalCount">0</div>
    </div>
    <div class="stat-card">
        <div class="stat-label">Approved</div>
        <div class="stat-value" id="approvedCount">0</div>
    </div>
    <div class="stat-card">
        <div class="stat-label">Pending Approval</div>
        <div class="stat-value" id="pendingCount">0</div>
    </div>
</div>

<!-- Table Card -->
<div class="table-card">
    <div class="table-header">
        <div class="table-title">
            <i class="bi bi-table"></i>
            Caretaker List
        </div>
        <div class="search-box">
            <i class="bi bi-search"></i>
            <input type="text" id="searchInput" placeholder="Search caretakers..." />
        </div>
    </div>

    <div class="table-wrapper">
        <table class="custom-table">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>Profile</th>
                    <th>Name</th>
                    <th>Email</th>
                    <th>Mobile</th>
                    <th>Experience</th>
                    <th>Rating</th>
                    <th>Documents</th>
                    <th>Status</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <asp:Repeater ID="rptCaretakers" runat="server" OnItemCommand="rptCaretakers_ItemCommand">
                    <ItemTemplate>
                        <tr class="caretaker-row" data-approved='<%# Eval("IsApproved") %>'>
                            <td><strong><%# Eval("CaretakerId") %></strong></td>
                            
                            <td>
                                <img src='<%# ResolveClientUrl("~/Uploads/Caretakers/" + Eval("Photo")) %>' 
                                     class="profile-img clickable-image" alt="Profile" />
                            </td>
                            
                            <td>
                                <strong style="color: #f8fafc;"><%# Eval("Name") %></strong><br />
                                <small style="color: #94a3b8;"><%# Eval("Address") %></small>
                            </td>
                            
                            <td><%# Eval("Email") %></td>
                            <td><%# Eval("Mobile") %></td>
                            <td><strong><%# Eval("Experience") %></strong> years</td>
                            
                            <td>
                                <div class="rating-display">
                                    <span class="rating-stars">★</span>
                                    <span class="rating-value"><%# string.Format("{0:N1}", Eval("Rating")) %></span>
                                </div>
                            </td>
                            
                            <td>
                                <div style="display: flex; gap: 0.5rem; justify-content: center;">
                                    <img src='<%# ResolveClientUrl("~/Uploads/Caretakers/" + Eval("Idproof")) %>' 
                                         class="doc-img clickable-image" alt="ID" title="ID Proof" />
                                    <img src='<%# ResolveClientUrl("~/Uploads/Caretakers/" + Eval("Certificate")) %>' 
                                         class="doc-img clickable-image" alt="Cert" title="Certificate" />
                                </div>
                            </td>
                            
                            <td>
                                <span class='<%# Eval("IsApproved").ToString() == "1" ? "status-badge status-approved" : "status-badge status-pending" %>'>
                                    <span class="status-indicator"></span>
                                    <%# Eval("IsApproved").ToString() == "1" ? "Approved" : "Pending" %>
                                </span>
                            </td>
                            
                            <td>
                                <div class="action-buttons">
                                    <asp:Button ID="btnToggle" runat="server"
                                        Text='<%# Eval("IsApproved").ToString() == "1" ? "✖ Reject" : "✓ Approve" %>'
                                        CommandName="ToggleApprove"
                                        CommandArgument='<%# Eval("CaretakerId") %>'
                                        CssClass='<%# Eval("IsApproved").ToString() == "1" ? "action-btn btn-reject" : "action-btn btn-approve" %>' />
                                </div>
                            </td>
                        </tr>
                    </ItemTemplate>
                </asp:Repeater>
            </tbody>
        </table>
    </div>
</div>

<!-- Image Modal -->
<div id="imageModal">
    <span id="imageModalClose">&times;</span>
    <img id="imageModalContent" src="" alt="Enlarged Image" />
</div>

<script>
    // Update stats
    function updateStats() {
        const rows = document.querySelectorAll('.caretaker-row');
        const total = rows.length;
        const approved = Array.from(rows).filter(row => row.dataset.approved === '1').length;
        const pending = total - approved;

        document.getElementById('totalCount').textContent = total;
        document.getElementById('approvedCount').textContent = approved;
        document.getElementById('pendingCount').textContent = pending;
    }

    // Search functionality
    document.getElementById('searchInput').addEventListener('input', function (e) {
        const searchTerm = e.target.value.toLowerCase();
        const rows = document.querySelectorAll('.caretaker-row');

        rows.forEach(row => {
            const text = row.textContent.toLowerCase();
            row.style.display = text.includes(searchTerm) ? '' : 'none';
        });
    });

    // Modal functionality
    const modal = document.getElementById('imageModal');
    const modalImg = document.getElementById('imageModalContent');
    const modalClose = document.getElementById('imageModalClose');

    document.querySelectorAll('.clickable-image').forEach(img => {
        img.addEventListener('click', () => {
            modal.style.display = 'flex';
            modalImg.src = img.src;
        });
    });

    modalClose.addEventListener('click', () => {
        modal.style.display = 'none';
        modalImg.src = '';
    });

    modal.addEventListener('click', e => {
        if (e.target === modal) {
            modal.style.display = 'none';
            modalImg.src = '';
        }
    });

    // Close modal with Escape key
    document.addEventListener('keydown', e => {
        if (e.key === 'Escape' && modal.style.display === 'flex') {
            modal.style.display = 'none';
            modalImg.src = '';
        }
    });

    // Initialize
    document.addEventListener('DOMContentLoaded', updateStats);
</script>

</asp:Content>