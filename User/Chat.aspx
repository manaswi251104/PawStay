<%@ Page Title="Chat" Language="C#" MasterPageFile="~/User/UserMasterPage.master"
    AutoEventWireup="true" CodeFile="Chat.aspx.cs" Inherits="User_Chat" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
   
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="MainContent" runat="server">
     <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.11.1/font/bootstrap-icons.css" rel="stylesheet" />

    <style>
        body { background: #f4f6f9; }

        .chat-wrapper {
            max-width: 900px;
            margin: auto;
            height: 85vh;
            display: flex;
            flex-direction: column;
            background: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.1);
            overflow: hidden;
        }

        .chat-header {
            background: linear-gradient(135deg, #11998e, #38ef7d);
            color: white;
            padding: 15px 20px;
            display: flex;
            align-items: center;
        }

        .chat-header i {
            font-size: 1.5rem;
            margin-right: 10px;
        }

        .chat-body {
            flex: 1;
            padding: 20px;
            overflow-y: auto;
            background: #f9fafb;
        }

        .msg {
            max-width: 70%;
            padding: 12px 16px;
            border-radius: 18px;
            margin-bottom: 6px;
            animation: fadeIn 0.3s ease;
            word-wrap: break-word;
        }

        .user {
            background: linear-gradient(135deg, #11998e, #38ef7d);
            color: white;
            margin-left: auto;
            border-bottom-right-radius: 4px;
        }

        .caretaker {
            background: white;
            border: 1px solid #e1e1e1;
            border-bottom-left-radius: 4px;
        }

        .msg-time {
            font-size: 11px;
            color: #888;
            margin-bottom: 15px;
        }

        .chat-footer {
            padding: 15px;
            border-top: 1px solid #eaeaea;
            background: #fff;
        }

        .send-btn {
            background: linear-gradient(135deg, #11998e, #38ef7d);
            color: white;
            border: none;
        }

        .send-btn:hover { opacity: 0.9; }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }
    </style>
    <div class="chat-wrapper mt-4">

        <!-- Header -->
        <div class="chat-header">
            <i class="bi bi-person-heart"></i>
            <div>
                <h6 class="mb-0">Chat with Caretaker</h6>
                <small>Secure & private conversation</small>
            </div>
        </div>

        <!-- Status -->
        <asp:Label ID="lblStatus" runat="server" CssClass="text-danger text-center mt-2"></asp:Label>

        <!-- Messages -->
        <div class="chat-body">
            <asp:Repeater ID="rptChat" runat="server">
                <ItemTemplate>
                    <div class='<%# Eval("SenderRole").ToString() == "User" ? "text-end" : "text-start" %>'>
                        <div class='msg <%# Eval("SenderRole").ToString() == "User" ? "user" : "caretaker" %>'>
                            <%# Eval("Message") %>
                        </div>
                        <div class="msg-time">
                            <%# Eval("SentOn") %>
                        </div>
                    </div>
                </ItemTemplate>
            </asp:Repeater>
        </div>

        <!-- Send -->
        <div class="chat-footer">
            <div class="input-group">
                <asp:TextBox ID="txtMessage" runat="server"
                    CssClass="form-control"
                    placeholder="Type your message..."
                    TextMode="MultiLine"
                    Rows="1"></asp:TextBox>

                <asp:LinkButton ID="btnSend" runat="server"
                    CssClass="btn send-btn px-4"
                    OnClick="btnSend_Click">
                    <i class="bi bi-send-fill"></i>
                </asp:LinkButton>
            </div>
        </div>

    </div>

</asp:Content>
