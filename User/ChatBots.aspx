<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="ChatBots.aspx.cs" Inherits="User_ChatBots" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" Runat="Server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" Runat="Server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css">
</asp:Content>
<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" Runat="Server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" EnablePartialRendering="true"></asp:ScriptManager>
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-lg-8 col-xl-7">
                <!-- Header Card -->
                <div class="card shadow-lg border-0 mb-4 header-card">
                    <div class="card-body text-center py-4">
                        <div class="chat-icon mb-3">
                            <i class="bi bi-chat-heart-fill"></i>
                        </div>
                        <h2 class="mb-2 fw-bold gradient-text">Pet Care Chatbot</h2>
                        <p class="text-muted mb-0">Your AI companion for all pet care questions</p>
                    </div>
                </div>

                <!-- Chat Container -->
                <div class="card shadow-lg border-0 chat-card">
                    <div class="card-header bg-gradient text-white py-3">
                        <div class="d-flex align-items-center">
                            <i class="bi bi-robot me-2 fs-4"></i>
                            <div>
                                <h5 class="mb-0">AI Assistant</h5>
                                <small class="opacity-75">Always here to help</small>
                            </div>
                            <span class="ms-auto badge bg-success-subtle text-success border border-success">
                                <i class="bi bi-circle-fill pulse me-1"></i>Online
                            </span>
                        </div>
                    </div>
                    
                    <div class="card-body chat-body p-4" id="chatBody">
                        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                            <ContentTemplate>
                                <!-- Chat Messages Area -->
                                <div id="chatMessages">
                                    <asp:Repeater ID="rptChatHistory" runat="server">
                                        <ItemTemplate>
                                            <!-- User Message -->
                                            <div class="message-container">
                                                <div class="user-message">
                                                    <div class="message-content">
                                                        <%# Eval("Question") %>
                                                    </div>
                                                    <div class="message-avatar">
                                                        <i class="bi bi-person-circle"></i>
                                                    </div>
                                                </div>
                                            </div>
                                            
                                            <!-- Bot Message -->
                                            <div class="message-container">
                                                <div class="bot-message">
                                                    <div class="message-avatar">
                                                        <i class="bi bi-robot"></i>
                                                    </div>
                                                    <div class="message-content">
                                                        <%# Eval("Answer") %>
                                                    </div>
                                                </div>
                                            </div>
                                        </ItemTemplate>
                                    </asp:Repeater>
                                </div>

                                <!-- Welcome Message (shown when no chat history) -->
                                <asp:Panel ID="pnlWelcome" runat="server" CssClass="text-center py-5">
                                    <i class="bi bi-chat-dots display-1 text-muted opacity-25 mb-3"></i>
                                    <h5 class="text-muted">Start a conversation</h5>
                                    <p class="text-muted small">Ask me anything about pet care, nutrition, training, or health!</p>
                                </asp:Panel>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>

                    <!-- Input Area -->
                    <div class="card-footer bg-light border-0 p-4">
                        <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                            <ContentTemplate>
                                <div class="input-group input-group-lg shadow-sm">
                                    <span class="input-group-text bg-white border-end-0">
                                        <i class="bi bi-chat-left-text text-primary"></i>
                                    </span>
                                    <asp:TextBox ID="txtQuestion" runat="server" 
                                        CssClass="form-control border-start-0 border-end-0 ps-0" 
                                        placeholder="Type your pet care question here..."
                                        onkeydown="return handleEnterKey(event);"
                                        TextMode="SingleLine"></asp:TextBox>
                                    <asp:LinkButton ID="btnAsk" runat="server"
                                        CssClass="btn btn-primary px-4"
                                        OnClick="btnAsk_Click">
                                        <i class="bi bi-send-fill me-2"></i> Send
                                    </asp:LinkButton>
                                </div>
                                <small class="text-muted mt-2 d-block">
                                    <i class="bi bi-shield-check me-1"></i>
                                    Your questions are processed securely
                                </small>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                    </div>
                </div>

                <!-- Quick Tips -->
<%--                <div class="row g-3 mt-3">
                    <div class="col-md-4">
                        <div class="card border-0 bg-light h-100 hover-lift">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-heart-pulse text-danger fs-3 mb-2"></i>
                                <h6 class="mb-1">Health Tips</h6>
                                <small class="text-muted">Pet wellness advice</small>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card border-0 bg-light h-100 hover-lift">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-egg-fried text-warning fs-3 mb-2"></i>
                                <h6 class="mb-1">Nutrition</h6>
                                <small class="text-muted">Diet & feeding guides</small>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-4">
                        <div class="card border-0 bg-light h-100 hover-lift">
                            <div class="card-body text-center p-3">
                                <i class="bi bi-stars text-primary fs-3 mb-2"></i>
                                <h6 class="mb-1">Training</h6>
                                <small class="text-muted">Behavior & tricks</small>
                            </div>
                        </div>
                    </div>
                </div>--%>
            </div>
        </div>
    </div>

    <style>
        :root {
            --primary-gradient: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            --success-gradient: linear-gradient(135deg, #11998e 0%, #38ef7d 100%);
        }

        .bg-gradient {
            background: var(--primary-gradient);
        }

        .gradient-text {
            background: var(--primary-gradient);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
        }

        .header-card {
            border-radius: 20px;
            background: linear-gradient(135deg, #f5f7fa 0%, #c3cfe2 100%);
        }

        .chat-icon i {
            font-size: 4rem;
            color: #667eea;
            animation: heartbeat 2s ease-in-out infinite;
        }

        @keyframes heartbeat {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.1); }
        }

        .chat-card {
            border-radius: 20px;
            overflow: hidden;
            min-height: 500px;
        }

        .card-header {
            border-bottom: 2px solid rgba(255,255,255,0.2);
        }

        .chat-body {
            background: linear-gradient(to bottom, #ffffff 0%, #f8f9fa 100%);
            min-height: 400px;
            max-height: 500px;
            overflow-y: auto;
        }

        .message-container {
            animation: fadeInUp 0.4s ease-out;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(20px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .bot-message, .user-message {
            display: flex;
            align-items: flex-start;
            margin-bottom: 1.5rem;
            gap: 0.75rem;
        }

        .user-message {
            flex-direction: row-reverse;
        }

        .message-avatar {
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.25rem;
            flex-shrink: 0;
        }

        .bot-message .message-avatar {
            background: var(--primary-gradient);
            color: white;
            box-shadow: 0 4px 10px rgba(102, 126, 234, 0.3);
        }

        .user-message .message-avatar {
            background: var(--success-gradient);
            color: white;
            box-shadow: 0 4px 10px rgba(17, 153, 142, 0.3);
        }

        .message-content {
            max-width: 75%;
            padding: 1rem 1.25rem;
            border-radius: 18px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.1);
            line-height: 1.6;
        }

        .bot-message .message-content {
            background: white;
            border: 1px solid #e9ecef;
            border-bottom-left-radius: 4px;
        }

        .user-message .message-content {
            background: var(--primary-gradient);
            color: white;
            border-bottom-right-radius: 4px;
        }

        .input-group {
            border-radius: 15px;
            overflow: hidden;
            background: white;
        }

        .input-group-text {
            border: 1px solid #e9ecef;
        }

        .form-control {
            border: 1px solid #e9ecef;
            resize: none;
        }

        .form-control:focus {
            box-shadow: none;
            border-color: #667eea;
        }

        .btn-primary {
            background: var(--primary-gradient);
            border: none;
            border-radius: 0 15px 15px 0;
            transition: all 0.3s ease;
            text-decoration: none;
        }

        .btn-primary:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(102, 126, 234, 0.4);
            background: var(--primary-gradient);
        }

        .pulse {
            animation: pulse 2s ease-in-out infinite;
        }

        @keyframes pulse {
            0%, 100% { opacity: 1; }
            50% { opacity: 0.5; }
        }

        .hover-lift {
            transition: all 0.3s ease;
            cursor: pointer;
        }

        .hover-lift:hover {
            transform: translateY(-5px);
            box-shadow: 0 8px 20px rgba(0,0,0,0.1);
        }

        /* Scrollbar Styling */
        .chat-body::-webkit-scrollbar {
            width: 6px;
        }

        .chat-body::-webkit-scrollbar-track {
            background: #f1f1f1;
            border-radius: 10px;
        }

        .chat-body::-webkit-scrollbar-thumb {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 10px;
        }

        .chat-body::-webkit-scrollbar-thumb:hover {
            background: #764ba2;
        }

        /* Responsive adjustments */
        @media (max-width: 768px) {
            .message-content {
                max-width: 85%;
            }
            
            .chat-icon i {
                font-size: 3rem;
            }
        }
    </style>

    <script type="text/javascript">
        function handleEnterKey(event) {
            if (event.keyCode === 13 && !event.shiftKey) {
                event.preventDefault();
                document.getElementById('<%= btnAsk.ClientID %>').click();
                return false;
            }
            return true;
        }

        function scrollToBottom() {
            var chatBody = document.getElementById('chatBody');
            if (chatBody) {
                chatBody.scrollTop = chatBody.scrollHeight;
            }
        }

        // Scroll to bottom on page load and after update
        window.onload = function() {
            scrollToBottom();
        };

        var prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_endRequest(function() {
            scrollToBottom();
        });
    </script>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/js/bootstrap.bundle.min.js"></script>
</asp:Content>