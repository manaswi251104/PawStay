<%@ Page Title="Manage Services" Language="C#" MasterPageFile="~/CareTaker/CareTakerMasterPage.master"
    AutoEventWireup="true" CodeFile="CareTakerServices.aspx.cs" Inherits="CareTaker_CareTakerServices" %>
   
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.4.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    
    <style>
        .services-hero {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            border-radius: 24px;
            padding: 2.5rem;
            margin-bottom: 2.5rem;
            border: 1px solid rgba(102, 126, 234, 0.2);
            position: relative;
            overflow: hidden;
        }

        .services-hero::before {
            content: '';
            position: absolute;
            top: -50%;
            right: -10%;
            width: 300px;
            height: 300px;
            background: radial-gradient(circle, rgba(252, 92, 125, 0.2) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px); }
            50% { transform: translateY(-20px); }
        }

        .services-hero h2 {
            font-size: 2.2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 0.5rem;
        }

        .services-hero p {
            color: #6b7280;
            font-size: 1.1rem;
            margin: 0;
        }

        /* Add Service Card */
        .add-service-card {
            background: #ffffff;
            border-radius: 20px;
            padding: 2rem;
            margin-bottom: 2rem;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(102, 126, 234, 0.1);
            transition: all 0.3s ease;
        }

        .add-service-card:hover {
            box-shadow: 0 15px 50px rgba(102, 126, 234, 0.15);
            transform: translateY(-2px);
        }

        .add-service-card h4 {
            font-size: 1.3rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .add-service-card h4 i {
            color: #667eea;
            font-size: 1.5rem;
        }

        /* Form Controls */
        .form-control, .form-select {
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            padding: 0.75rem 1rem;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            background: #f9fafb;
        }

        .form-control:focus, .form-select:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
            background: #ffffff;
        }

        .form-label {
            font-weight: 600;
            color: #374151;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
        }

        /* Buttons */
        .btn-gradient {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #fff;
            border: none;
            padding: 0.75rem 2rem;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
        }

        .btn-gradient:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
            color: #fff;
        }

        .btn-gradient:active {
            transform: translateY(0);
        }

        .btn-update {
            background: linear-gradient(135deg, #10b981 0%, #059669 100%);
            color: #fff;
            border: none;
            padding: 0.75rem 2rem;
            border-radius: 12px;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(16, 185, 129, 0.3);
        }

        .btn-update:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(16, 185, 129, 0.4);
            color: #fff;
        }

        /* Alert Message */
        .alert-custom {
            border-radius: 12px;
            border: none;
            padding: 1rem 1.5rem;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            animation: slideDown 0.3s ease;
        }

        @keyframes slideDown {
            from {
                opacity: 0;
                transform: translateY(-10px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .alert-custom i {
            font-size: 1.3rem;
        }

        .alert-success {
            background: #d1fae5;
            color: #065f46;
        }

        .alert-danger {
            background: #fee2e2;
            color: #991b1b;
        }

        /* Services List */
        .services-list-container {
            background: #ffffff;
            border-radius: 20px;
            padding: 2rem;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.08);
            border: 1px solid rgba(102, 126, 234, 0.1);
        }

        .services-list-container h4 {
            font-size: 1.5rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .services-list-container h4 i {
            color: #667eea;
        }

        .service-item {
            background: linear-gradient(135deg, #f9fafb 0%, #ffffff 100%);
            border: 2px solid #e5e7eb;
            border-radius: 16px;
            padding: 1.5rem;
            margin-bottom: 1rem;
            transition: all 0.3s ease;
            position: relative;
            overflow: hidden;
        }

        .service-item::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            width: 4px;
            height: 100%;
            background: linear-gradient(180deg, #667eea 0%, #764ba2 100%);
            transition: width 0.3s ease;
        }

        .service-item:hover {
            border-color: #667eea;
            box-shadow: 0 8px 30px rgba(102, 126, 234, 0.15);
            transform: translateX(5px);
        }

        .service-item:hover::before {
            width: 6px;
        }

        .service-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-start;
            margin-bottom: 0.75rem;
        }

        .service-title {
            font-size: 1.2rem;
            font-weight: 700;
            color: #1a1a2e;
            margin: 0;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .service-title i {
            color: #667eea;
            font-size: 1.1rem;
        }

        .service-price {
            font-size: 1.3rem;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .service-description {
            color: #6b7280;
            font-size: 0.95rem;
            margin-bottom: 1rem;
            line-height: 1.6;
        }

        .service-actions {
            display: flex;
            gap: 0.5rem;
            flex-wrap: wrap;
        }

        .btn-action {
            padding: 0.5rem 1.25rem;
            border-radius: 10px;
            font-size: 0.9rem;
            font-weight: 600;
            border: none;
            transition: all 0.3s ease;
        }

        .btn-edit {
            background: linear-gradient(135deg, #fbbf24 0%, #f59e0b 100%);
            color: #fff;
            box-shadow: 0 2px 10px rgba(251, 191, 36, 0.3);
        }

        .btn-edit:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(251, 191, 36, 0.4);
            color: #fff;
        }

        .btn-delete {
            background: linear-gradient(135deg, #ef4444 0%, #dc2626 100%);
            color: #fff;
            box-shadow: 0 2px 10px rgba(239, 68, 68, 0.3);
        }

        .btn-delete:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(239, 68, 68, 0.4);
            color: #fff;
        }

        .btn-cancel {
            background: linear-gradient(135deg, #6b7280 0%, #4b5563 100%);
            color: #fff;
            box-shadow: 0 2px 10px rgba(107, 114, 128, 0.3);
        }

        .btn-cancel:hover {
            transform: translateY(-2px);
            box-shadow: 0 4px 15px rgba(107, 114, 128, 0.4);
            color: #fff;
        }

        .empty-state {
            text-align: center;
            padding: 3rem 2rem;
            color: #9ca3af;
        }

        .empty-state i {
            font-size: 4rem;
            margin-bottom: 1rem;
            opacity: 0.5;
        }

        .empty-state h5 {
            color: #6b7280;
            font-weight: 600;
            margin-bottom: 0.5rem;
        }

        .empty-state p {
            color: #9ca3af;
            font-size: 0.95rem;
        }

        /* Responsive */
        @media (max-width: 768px) {
            .services-hero {
                padding: 1.5rem;
            }

            .services-hero h2 {
                font-size: 1.6rem;
            }

            .add-service-card, .services-list-container {
                padding: 1.5rem;
            }

            .service-header {
                flex-direction: column;
                gap: 0.5rem;
            }

            .service-actions {
                flex-direction: column;
            }

            .btn-action {
                width: 100%;
                justify-content: center;
            }
        }
    </style>

    <!-- Hero Section -->
<%--    <div class="services-hero">
        <h2><i class="bi bi-briefcase-fill"></i> Manage Your Services</h2>
        <p>Add, edit, and manage the services you offer to pet owners</p>
    </div>--%>

    <!-- Alert Message -->
    <asp:Panel ID="pnlMessage" runat="server" Visible="false">
        <div class="alert-custom alert-success">
            <i class="bi bi-check-circle-fill"></i>
            <asp:Label ID="lblMessage" runat="server"></asp:Label>
        </div>
    </asp:Panel>

    <!-- Add/Edit Service Card -->
    <div class="add-service-card">
        <h4>
            <i class="bi bi-plus-circle-fill"></i>
            <asp:Literal ID="litCardTitle" runat="server" Text="Add New Service"></asp:Literal>
        </h4>
        
        <asp:HiddenField ID="hfServiceId" runat="server" />
        
        <div class="row g-3">
            <div class="col-md-4">
                <label class="form-label">Service Name *</label>
                <asp:TextBox ID="txtServiceName" runat="server" CssClass="form-control" 
                    placeholder="e.g., Dog Walking, Pet Sitting"></asp:TextBox>
            </div>
            
            <div class="col-md-3">
                <label class="form-label">Price (₹) *</label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-control"
                    placeholder="500" TextMode="Number" Step="0.01" Min="0"></asp:TextBox>
            </div>
            
            <div class="col-md-5">
                <label class="form-label">Description</label>
                <asp:TextBox ID="txtDescription" runat="server" CssClass="form-control"
                    placeholder="Brief description of your service"></asp:TextBox>
            </div>
            
            <div class="col-12">
                <asp:Button ID="btnAddService" runat="server" Text="Add Service"
                    CssClass="btn btn-gradient" OnClick="btnAddService_Click" />
                <asp:Button ID="btnUpdateService" runat="server" Text="Update Service"
                    CssClass="btn btn-update ms-2"
                    Visible="false" OnClick="btnUpdateService_Click" />
            </div>
        </div>
    </div>

    <!-- Services List -->
    <div class="services-list-container">
        <h4><i class="bi bi-list-check"></i> Your Services</h4>
        
        <asp:Repeater ID="rptServices" runat="server" OnItemCommand="rptServices_ItemCommand">
            <ItemTemplate>
                <div class="service-item">
                    <div class="service-header">
                        <h5 class="service-title">
                            <i class="bi bi-star-fill"></i>
                            <%# Eval("ServiceName") %>
                        </h5>
                        <div class="service-price">₹<%# Eval("Price") %></div>
                    </div>
                    
                    <p class="service-description">
                        <%# string.IsNullOrEmpty(Eval("Description").ToString()) ? 
                            "<em>No description provided</em>" : Eval("Description") %>
                    </p>
                    
                    <div class="service-actions">
                        <asp:Button ID="btnEdit" runat="server" CommandName="EditService"
                            CommandArgument='<%# Eval("ServiceId") %>'
                            Text="✏️ Edit" CssClass="btn-action btn-edit" />
                        
                        <asp:Button ID="btnDelete" runat="server" CommandName="DeleteService"
                            CommandArgument='<%# Eval("ServiceId") %>'
                            Text="🗑️ Delete" CssClass="btn-action btn-delete"
                            OnClientClick="return confirm('Are you sure you want to delete this service?');" />
                        
                        <asp:Button ID="btnCancel" runat="server" CommandName="cancel"
                            CommandArgument='<%# Eval("ServiceId") %>'
                            Text="✖️ Cancel" CssClass="btn-action btn-cancel" />
                    </div>
                </div>
            </ItemTemplate>
        </asp:Repeater>

        <!-- Empty State -->
        <asp:Panel ID="pnlEmptyState" runat="server" CssClass="empty-state" Visible="false">
            <i class="bi bi-inbox"></i>
            <h5>No Services Yet</h5>
            <p>Start by adding your first service above</p>
        </asp:Panel>
    </div>

    <script>
        // Add smooth scroll to top when editing
        document.addEventListener('DOMContentLoaded', function () {
            const updateBtn = document.querySelector('[id$="btnUpdateService"]');
            if (updateBtn && updateBtn.style.display !== 'none') {
                window.scrollTo({ top: 0, behavior: 'smooth' });
            }
        });
    </script>
</asp:Content>