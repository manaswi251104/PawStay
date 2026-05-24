<%@ Page Title="Edit Profile" Language="C#" MasterPageFile="~/CareTaker/CareTakerMasterPage.master"
    AutoEventWireup="true" CodeFile="EditProfile.aspx.cs" UnobtrusiveValidationMode="None" Inherits="CareTaker_EditProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .profile-hero {
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.1) 0%, rgba(118, 75, 162, 0.1) 100%);
            border-radius: 24px;
            padding: 2rem;
            margin-bottom: 2rem;
            border: 1px solid rgba(102, 126, 234, 0.2);
            text-align: center;
            position: relative;
            overflow: hidden;
        }

        .profile-hero::before {
            content: '';
            position: absolute;
            top: -50%;
            left: -10%;
            width: 300px;
            height: 300px;
            background: radial-gradient(circle, rgba(252, 92, 125, 0.2) 0%, transparent 70%);
            border-radius: 50%;
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0%, 100% { transform: translateY(0px) rotate(0deg); }
            50% { transform: translateY(-20px) rotate(5deg); }
        }

        .profile-hero h2 {
            font-size: 2.2rem;
            font-weight: 800;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
            background-clip: text;
            margin: 0;
            position: relative;
            z-index: 1;
        }

        .profile-hero p {
            color: #6b7280;
            font-size: 1rem;
            margin: 0.5rem 0 0;
            position: relative;
            z-index: 1;
        }

        /* Main Card */
        .profile-card {
            background: #ffffff;
            border-radius: 24px;
            padding: 2.5rem;
            box-shadow: 0 20px 60px rgba(0, 0, 0, 0.1);
            border: 1px solid rgba(102, 126, 234, 0.1);
            max-width: 900px;
            margin: 0 auto;
            animation: fadeInUp 0.6s ease;
        }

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

        /* Profile Photo Section */
        .photo-upload-container {
            text-align: center;
            margin: 0 0 2.5rem;
            padding: 2rem;
            background: linear-gradient(135deg, rgba(102, 126, 234, 0.05) 0%, rgba(118, 75, 162, 0.05) 100%);
            border-radius: 20px;
            border: 2px dashed rgba(102, 126, 234, 0.3);
            position: relative;
        }

        .photo-wrapper {
            position: relative;
            display: inline-block;
            margin-bottom: 1.5rem;
        }

        .photo-wrapper::before {
            content: '';
            position: absolute;
            top: -10px;
            left: -10px;
            right: -10px;
            bottom: -10px;
            background: linear-gradient(135deg, #667eea, #fc5c7d);
            border-radius: 50%;
            animation: pulse 3s ease-in-out infinite;
            z-index: 0;
        }

        @keyframes pulse {
            0%, 100% { transform: scale(1); opacity: 0.5; }
            50% { transform: scale(1.05); opacity: 0.8; }
        }

        .profile-photo {
            width: 180px;
            height: 180px;
            object-fit: cover;
            border-radius: 50%;
            border: 5px solid #ffffff;
            box-shadow: 0 10px 40px rgba(0, 0, 0, 0.15);
            position: relative;
            z-index: 1;
            transition: transform 0.3s ease;
        }

        .profile-photo:hover {
            transform: scale(1.05);
        }

        .photo-upload-label {
            font-size: 1.1rem;
            font-weight: 700;
            color: #1a1a2e;
            margin-bottom: 0.5rem;
            display: block;
        }

        .photo-upload-hint {
            color: #6b7280;
            font-size: 0.9rem;
            margin-bottom: 1rem;
        }

        /* Custom File Upload */
        .custom-file-upload {
            display: inline-block;
            padding: 0.75rem 2rem;
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            border-radius: 12px;
            cursor: pointer;
            font-weight: 600;
            transition: all 0.3s ease;
            box-shadow: 0 4px 15px rgba(102, 126, 234, 0.3);
        }

        .custom-file-upload:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.4);
        }

        .custom-file-upload i {
            margin-right: 0.5rem;
        }

        input[type="file"] {
            display: none;
        }

        /* Form Grid */
        .form-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 1.5rem;
            margin-bottom: 2rem;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }

        .form-group.full-width {
            grid-column: 1 / -1;
        }

        label {
            font-weight: 600;
            color: #374151;
            margin-bottom: 0.5rem;
            font-size: 0.95rem;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        label i {
            color: #667eea;
            font-size: 1.1rem;
        }

        .form-control {
            border: 2px solid #e5e7eb;
            border-radius: 12px;
            padding: 0.875rem 1rem;
            font-size: 0.95rem;
            transition: all 0.3s ease;
            background: #f9fafb;
            font-family: inherit;
        }

        .form-control:focus {
            border-color: #667eea;
            box-shadow: 0 0 0 4px rgba(102, 126, 234, 0.1);
            background: #ffffff;
            outline: none;
        }

        .form-control:read-only {
            background: #f3f4f6;
            color: #6b7280;
            cursor: not-allowed;
        }

        textarea.form-control {
            resize: vertical;
            min-height: 100px;
        }

        /* Buttons */
        .btn-save {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: #fff;
            border: none;
            padding: 1rem 3rem;
            border-radius: 14px;
            font-weight: 700;
            font-size: 1.05rem;
            cursor: pointer;
            transition: all 0.3s ease;
            box-shadow: 0 8px 25px rgba(102, 126, 234, 0.3);
            display: block;
            width: 100%;
            max-width: 300px;
            margin: 2rem auto 0;
        }

        .btn-save:hover {
            transform: translateY(-3px);
            box-shadow: 0 12px 35px rgba(102, 126, 234, 0.4);
        }

        .btn-save:active {
            transform: translateY(-1px);
        }

        /* Alert Messages */
        .alert-message {
            border-radius: 12px;
            border: none;
            padding: 1rem 1.5rem;
            margin-bottom: 1.5rem;
            display: flex;
            align-items: center;
            gap: 0.75rem;
            animation: slideDown 0.3s ease;
            font-weight: 500;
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

        .alert-success {
            background: linear-gradient(135deg, #d1fae5 0%, #a7f3d0 100%);
            color: #065f46;
            border-left: 4px solid #10b981;
        }

        .alert-error {
            background: linear-gradient(135deg, #fee2e2 0%, #fecaca 100%);
            color: #991b1b;
            border-left: 4px solid #ef4444;
        }

        .alert-message i {
            font-size: 1.5rem;
        }

        .error-label {
            color: #ef4444;
            font-size: 0.85rem;
            margin-top: 0.25rem;
            font-weight: 500;
        }

        /* Info Badge */
        .info-badge {
            display: inline-flex;
            align-items: center;
            gap: 0.4rem;
            background: linear-gradient(135deg, rgba(59, 130, 246, 0.1) 0%, rgba(99, 102, 241, 0.1) 100%);
            color: #3b82f6;
            padding: 0.4rem 0.8rem;
            border-radius: 8px;
            font-size: 0.85rem;
            font-weight: 600;
            border: 1px solid rgba(59, 130, 246, 0.2);
        }

        /* Responsive */
        @media (max-width: 768px) {
            .profile-hero {
                padding: 1.5rem;
            }

            .profile-hero h2 {
                font-size: 1.6rem;
            }

            .profile-card {
                padding: 1.5rem;
            }

            .form-grid {
                grid-template-columns: 1fr;
                gap: 1.25rem;
            }
           
            .profile-photo {
                width: 140px;
                height: 140px;
            }

            .btn-save {
                max-width: 100%;
            }
        }

        /* Loading State */
        .btn-save:disabled {
            opacity: 0.6;
            cursor: not-allowed;
            transform: none !important;
        }

        /* Field Icons */
        .field-icon {
            position: absolute;
            right: 1rem;
            top: 50%;
            transform: translateY(-50%);
            color: #9ca3af;
        }

        .form-group {
            position: relative;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager runat="server" ID="ScriptManager1" />
    <asp:HiddenField ID="hfCaretakerId" runat="server" />

    <!-- Hero Section -->
 <%--   <div class="profile-hero">
        <h2>✨ Edit Your Profile</h2>
        <p>Keep your information up to date for the best experience</p>
    </div>--%>

    <div class="profile-card">
        
        <!-- Alert Message -->
        <asp:Panel ID="pnlMessage" runat="server" Visible="false">
            <div class="alert-message alert-success">
                <i class="bi bi-check-circle-fill"></i>
                <asp:Label ID="lblMessage" runat="server"></asp:Label>
            </div>
        </asp:Panel>

        <!-- Profile Photo Upload -->
        <div class="photo-upload-container">
            <div class="photo-wrapper">
                <asp:Image ID="imgPhoto" runat="server" CssClass="profile-photo" 
                    ImageUrl="~/Uploads/Caretakers/Photo/default.png" />
            </div>
            <div>
                <span class="photo-upload-label">Profile Photo</span>
<%--                <p class="photo-upload-hint">Upload a clear photo of yourself (Max 5MB, JPG/PNG)</p>--%>
                <label for="fuPhoto" class="custom-file-upload">
                    <i class="bi bi-cloud-upload-fill"></i>
                    Choose Photo
                </label>
                <asp:FileUpload ID="fuPhoto" runat="server" />
                <asp:Label ID="lblPhotoError" runat="server" CssClass="error-label"></asp:Label>
            </div>
        </div>

        <!-- Form Fields -->
        <div class="form-grid">
            <div class="form-group">
                <label for="txtName">
                    <i class="bi bi-person-fill"></i>
                    Full Name
                </label>
                <asp:TextBox ID="txtName" runat="server" CssClass="form-control" 
                    placeholder="Enter your full name" />
            </div>

            <div class="form-group">
                <label for="txtEmail">
                    <i class="bi bi-envelope-fill"></i>
                    Email
                    <span class="info-badge">
                        <i class="bi bi-lock-fill"></i>
                        Read-only
                    </span>
                </label>
                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                    ReadOnly="true" />
            </div>

            <div class="form-group">
                <label for="txtexp">
                    <i class="bi bi-award-fill"></i>
                    Years of Experience
                </label>
                <asp:TextBox ID="txtexp" runat="server" CssClass="form-control" 
                    placeholder="e.g., 5 years" />
            </div>

            <div class="form-group">
                <label for="txtMobile">
                    <i class="bi bi-phone-fill"></i>
                    Mobile Number
                </label>
                <asp:TextBox ID="txtMobile" runat="server" MaxLength="10" CssClass="form-control" 
                    placeholder="+91 XXXXX XXXXX" />
            </div>

            <div class="form-group full-width">
                <label for="txtAddress">
                    <i class="bi bi-geo-alt-fill"></i>
                    Complete Address
                </label>
                <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control" 
                    TextMode="MultiLine" Rows="4" 
                    placeholder="Enter your full address including city, state, and pincode" />
            </div>
        </div>

        <!-- Save Button -->
        <asp:Button ID="btnSave" runat="server" Text="💾 Save Changes" 
            CssClass="btn-save" OnClick="btnSave_Click" />
    </div>

    <script>
        // Show selected file name
        document.addEventListener('DOMContentLoaded', function() {
            const fileInput = document.querySelector('input[type="file"]');
            const uploadLabel = document.querySelector('.custom-file-upload');
            
            if (fileInput && uploadLabel) {
                fileInput.addEventListener('change', function() {
                    if (this.files && this.files[0]) {
                        const fileName = this.files[0].name;
                        uploadLabel.innerHTML = '<i class="bi bi-check-circle-fill"></i> ' + fileName;
                        
                        // Preview image
                        const reader = new FileReader();
                        reader.onload = function(e) {
                            const img = document.querySelector('.profile-photo');
                            if (img) {
                                img.src = e.target.result;
                            }
                        };
                        reader.readAsDataURL(this.files[0]);
                    }
                });
            }

            // Add smooth scroll to errors
            const errorLabel = document.querySelector('.error-label');
            if (errorLabel && errorLabel.textContent.trim() !== '') {
                errorLabel.scrollIntoView({ behavior: 'smooth', block: 'center' });
            }
        });
    </script>
</asp:Content>