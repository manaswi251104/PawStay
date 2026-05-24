<%@ Page Title="" Language="C#" MasterPageFile="~/Admin/AdminMasterPage.master" AutoEventWireup="true" CodeFile="ChangePassword.aspx.cs" Inherits="Admin_ChangePassword" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
 <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.4.3/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link href="https://cdn.jsdelivr.net/npm/bootstrap-icons@1.10.5/font/bootstrap-icons.css" rel="stylesheet" />
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700;800;900&display=swap" rel="stylesheet" />

    <style>
        * {
            font-family: 'Poppins', sans-serif;
        }

        .password-container {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 40px 20px;
            position: relative;
            overflow: hidden;
        }

        /* Animated Background Shapes */
        .password-container::before {
            content: '';
            position: absolute;
            width: 500px;
            height: 500px;
            background: rgba(255, 255, 255, 0.1);
            border-radius: 50%;
            top: -200px;
            right: -200px;
            animation: float 20s infinite ease-in-out;
        }

        .password-container::after {
            content: '';
            position: absolute;
            width: 400px;
            height: 400px;
            background: rgba(255, 255, 255, 0.08);
            border-radius: 50%;
            bottom: -150px;
            left: -150px;
            animation: float 15s infinite ease-in-out reverse;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0) rotate(0deg); }
            50% { transform: translateY(-30px) rotate(180deg); }
        }

        .password-card {
            background: rgba(255, 255, 255, 0.95);
            backdrop-filter: blur(20px);
            border-radius: 30px;
            padding: 50px 40px;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.3);
            width: 100%;
            max-width: 480px;
            position: relative;
            z-index: 10;
            animation: slideUp 0.6s ease;
        }

        @keyframes slideUp {
            from {
                opacity: 0;
                transform: translateY(30px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }

        .password-header {
            text-align: center;
            margin-bottom: 40px;
        }

        .lock-icon {
            width: 90px;
            height: 90px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            box-shadow: 0 10px 30px rgba(102, 126, 234, 0.4);
            animation: pulse 2s infinite;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); }
            50% { transform: scale(1.05); }
        }

        .lock-icon i {
            font-size: 40px;
            color: white;
        }

        .password-title {
            font-size: 32px;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin-bottom: 10px;
        }

        .password-subtitle {
            color: #6c757d;
            font-size: 14px;
            font-weight: 500;
        }

        .form-group {
            margin-bottom: 25px;
            position: relative;
        }

        .form-label {
            display: block;
            font-weight: 600;
            color: #495057;
            margin-bottom: 10px;
            font-size: 14px;
            letter-spacing: 0.5px;
        }

        .input-wrapper {
            position: relative;
        }

        .input-icon {
            position: absolute;
            left: 18px;
            top: 50%;
            transform: translateY(-50%);
            color: #667eea;
            font-size: 18px;
            z-index: 2;
        }

        .form-control {
            width: 100%;
            padding: 15px 20px 15px 50px;
            border: 2px solid #e0e6ed;
            border-radius: 15px;
            font-size: 15px;
            transition: all 0.3s ease;
            background: #f8f9fa;
        }

        .form-control:focus {
            outline: none;
            border-color: #667eea;
            background: white;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
        }

        .toggle-password {
            position: absolute;
            right: 18px;
            top: 50%;
            transform: translateY(-50%);
            cursor: pointer;
            color: #6c757d;
            font-size: 18px;
            transition: color 0.3s;
            z-index: 2;
        }

        .toggle-password:hover {
            color: #667eea;
        }

        .password-strength {
            margin-top: 10px;
        }

        .strength-bar {
            height: 6px;
            background: #e0e6ed;
            border-radius: 10px;
            overflow: hidden;
            margin-bottom: 8px;
        }

        .strength-fill {
            height: 100%;
            width: 0%;
            transition: all 0.3s ease;
            border-radius: 10px;
        }

        .strength-weak { 
            width: 33%; 
            background: linear-gradient(90deg, #f44336, #ff5252);
        }

        .strength-medium { 
            width: 66%; 
            background: linear-gradient(90deg, #ff9800, #ffc107);
        }

        .strength-strong { 
            width: 100%; 
            background: linear-gradient(90deg, #4caf50, #8bc34a);
        }

        .strength-text {
            font-size: 12px;
            font-weight: 600;
            text-align: right;
        }

        .password-requirements {
            background: #f0f4ff;
            border-left: 4px solid #667eea;
            border-radius: 10px;
            padding: 15px;
            margin-top: 15px;
        }

        .requirement-item {
            font-size: 13px;
            color: #495057;
            margin-bottom: 8px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .requirement-item:last-child {
            margin-bottom: 0;
        }

        .requirement-item i {
            font-size: 12px;
            width: 16px;
        }

        .requirement-met {
            color: #4caf50;
        }

        .requirement-unmet {
            color: #ccc;
        }

        .btn-change-password {
            width: 100%;
            padding: 16px;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            border: none;
            border-radius: 15px;
            color: white;
            font-size: 16px;
            font-weight: 700;
            letter-spacing: 0.5px;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 10px 25px rgba(102, 126, 234, 0.3);
            margin-top: 30px;
            text-transform: uppercase;
        }

        .btn-change-password:hover {
            transform: translateY(-2px);
            box-shadow: 0 15px 35px rgba(102, 126, 234, 0.4);
        }

        .btn-change-password:active {
            transform: translateY(0);
        }

        .btn-change-password:disabled {
            opacity: 0.6;
            cursor: not-allowed;
        }

        .message-box {
            margin-top: 20px;
            padding: 15px;
            border-radius: 12px;
            font-size: 14px;
            font-weight: 600;
            text-align: center;
            animation: fadeIn 0.3s ease;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(-10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .message-success {
            background: #d4edda;
            color: #155724;
            border: 1px solid #c3e6cb;
        }

        .message-error {
            background: #f8d7da;
            color: #721c24;
            border: 1px solid #f5c6cb;
        }

        .security-tips {
            background: #fff9e6;
            border-radius: 12px;
            padding: 20px;
            margin-top: 25px;
            border: 1px solid #ffe082;
        }

        .security-tips h5 {
            font-size: 14px;
            font-weight: 700;
            color: #f57c00;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .security-tips ul {
            margin: 0;
            padding-left: 20px;
        }

        .security-tips li {
            font-size: 12px;
            color: #6c5300;
            margin-bottom: 6px;
            line-height: 1.6;
        }

        /* Responsive */
        @media (max-width: 576px) {
            .password-card {
                padding: 40px 25px;
            }

            .password-title {
                font-size: 26px;
            }

            .lock-icon {
                width: 75px;
                height: 75px;
            }

            .lock-icon i {
                font-size: 35px;
            }
        }
    </style>

    <div class="password-container">
        <div class="password-card">
            
            <!-- Header -->
            <div class="password-header">
                <div class="lock-icon">
                    <i class="fas fa-shield-halved"></i>
                </div>
                <h1 class="password-title">Change Password</h1>
                <p class="password-subtitle">Keep your account secure with a strong password</p>
            </div>

            <!-- Current Password -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-key"></i> Current Password
                </label>
                <div class="input-wrapper">
                    <i class="fas fa-lock input-icon"></i>
                    <asp:TextBox ID="txtCurrentPassword" runat="server" 
                        CssClass="form-control"
                        TextMode="Password" 
                        placeholder="Enter your current password">
                    </asp:TextBox>
                    <i class="fas fa-eye toggle-password" onclick="togglePassword('txtCurrentPassword')"></i>
                </div>
            </div>

            <!-- New Password -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-key"></i> New Password
                </label>
                <div class="input-wrapper">
                    <i class="fas fa-lock-open input-icon"></i>
                    <asp:TextBox ID="txtNewPassword" runat="server" 
                        CssClass="form-control"
                        TextMode="Password" 
                        placeholder="Enter your new password"
                        onkeyup="checkPasswordStrength()">
                    </asp:TextBox>
                    <i class="fas fa-eye toggle-password" onclick="togglePassword('txtNewPassword')"></i>
                </div>
                
                <!-- Password Strength Indicator -->
                <div class="password-strength" id="passwordStrength" style="display: none;">
                    <div class="strength-bar">
                        <div class="strength-fill" id="strengthFill"></div>
                    </div>
                    <div class="strength-text" id="strengthText"></div>
                </div>
            </div>

            <!-- Confirm Password -->
            <div class="form-group">
                <label class="form-label">
                    <i class="fas fa-key"></i> Confirm New Password
                </label>
                <div class="input-wrapper">
                    <i class="fas fa-check-double input-icon"></i>
                    <asp:TextBox ID="txtConfirmPassword" runat="server" 
                        CssClass="form-control"
                        TextMode="Password" 
                        placeholder="Re-enter your new password">
                    </asp:TextBox>
                    <i class="fas fa-eye toggle-password" onclick="togglePassword('txtConfirmPassword')"></i>
                </div>
            </div>

            <!-- Password Requirements -->
          <%--  <div class="password-requirements">
                <div class="requirement-item" id="req-length">
                    <i class="fas fa-circle requirement-unmet"></i>
                    <span>At least 8 characters long</span>
                </div>
                <div class="requirement-item" id="req-uppercase">
                    <i class="fas fa-circle requirement-unmet"></i>
                    <span>Contains uppercase letter</span>
                </div>
                <div class="requirement-item" id="req-lowercase">
                    <i class="fas fa-circle requirement-unmet"></i>
                    <span>Contains lowercase letter</span>
                </div>
                <div class="requirement-item" id="req-number">
                    <i class="fas fa-circle requirement-unmet"></i>
                    <span>Contains number</span>
                </div>
                <div class="requirement-item" id="req-special">
                    <i class="fas fa-circle requirement-unmet"></i>
                    <span>Contains special character</span>
                </div>
            </div>--%>

            <!-- Submit Button -->
            <asp:Button ID="btnChangePassword" runat="server"
                CssClass="btn-change-password"
                Text="🔒 Update Password" 
                OnClick="btnChangePassword_Click" />

            <!-- Message -->
            <asp:Panel ID="pnlMessage" runat="server" Visible="false" CssClass="message-box">
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </asp:Panel>

            <!-- Security Tips -->
    <%--        <div class="security-tips">
                <h5>
                    <i class="fas fa-lightbulb"></i> Security Tips
                </h5>
                <ul>
                    <li>Use a unique password for each account</li>
                    <li>Never share your password with anyone</li>
                    <li>Change your password regularly</li>
                    <li>Enable two-factor authentication if available</li>
                </ul>
            </div>

        </div>--%>
    </div>

<%--    <script>
        // Toggle Password Visibility
        function togglePassword(inputId) {
            var input = document.getElementById('<%= ' + inputId + '.ClientID %>');
            var icon = event.target;
            
            if (input.type === 'password') {
                input.type = 'text';
                icon.classList.remove('fa-eye');
                icon.classList.add('fa-eye-slash');
            } else {
                input.type = 'password';
                icon.classList.remove('fa-eye-slash');
                icon.classList.add('fa-eye');
            }
        }

        // Check Password Strength
        function checkPasswordStrength() {
            var password = document.getElementById('<%= txtNewPassword.ClientID %>').value;
            var strength = 0;
            var strengthFill = document.getElementById('strengthFill');
            var strengthText = document.getElementById('strengthText');
            var passwordStrength = document.getElementById('passwordStrength');

            if (password.length === 0) {
                passwordStrength.style.display = 'none';
                return;
            }

            passwordStrength.style.display = 'block';

            // Check requirements
            var hasLength = password.length >= 8;
            var hasUpper = /[A-Z]/.test(password);
            var hasLower = /[a-z]/.test(password);
            var hasNumber = /[0-9]/.test(password);
            var hasSpecial = /[!@#$%^&*(),.?":{}|<>]/.test(password);

            // Update requirement indicators
            updateRequirement('req-length', hasLength);
            updateRequirement('req-uppercase', hasUpper);
            updateRequirement('req-lowercase', hasLower);
            updateRequirement('req-number', hasNumber);
            updateRequirement('req-special', hasSpecial);

            // Calculate strength
            if (hasLength) strength++;
            if (hasUpper) strength++;
            if (hasLower) strength++;
            if (hasNumber) strength++;
            if (hasSpecial) strength++;

            // Update strength bar
            strengthFill.className = 'strength-fill';
            if (strength <= 2) {
                strengthFill.classList.add('strength-weak');
                strengthText.textContent = 'Weak';
                strengthText.style.color = '#f44336';
            } else if (strength <= 4) {
                strengthFill.classList.add('strength-medium');
                strengthText.textContent = 'Medium';
                strengthText.style.color = '#ff9800';
            } else {
                strengthFill.classList.add('strength-strong');
                strengthText.textContent = 'Strong';
                strengthText.style.color = '#4caf50';
            }
        }

        function updateRequirement(id, met) {
            var element = document.getElementById(id);
            var icon = element.querySelector('i');
            
            if (met) {
                icon.classList.remove('fa-circle', 'requirement-unmet');
                icon.classList.add('fa-check-circle', 'requirement-met');
                element.classList.add('requirement-met');
            } else {
                icon.classList.remove('fa-check-circle', 'requirement-met');
                icon.classList.add('fa-circle', 'requirement-unmet');
                element.classList.remove('requirement-met');
            }
        }
    </script>--%>

</asp:Content>