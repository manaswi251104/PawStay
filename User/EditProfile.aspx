<%@ Page Title="Edit Profile" Language="C#" MasterPageFile="~/User/UserMasterPage.master"
    AutoEventWireup="true" CodeFile="EditProfile.aspx.cs" Inherits="User_EditProfile" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <style>
        .profile-card {
            max-width: 650px;
            margin: auto;
            padding: 30px;
            background: #fff;
            border-radius: 20px;
            box-shadow: 0px 4px 18px rgba(0,0,0,0.1);
        }

        .profile-img {
            width: 140px;
            height: 140px;
            border-radius: 50%;
            object-fit: cover;
            border: 4px solid #ddd;
            margin-bottom: 15px;
        }

        .form-label {
            font-weight: 600;
            color: #333;
        }

        .btn-save {
            background: #4E73DF;
            color: white;
            border-radius: 10px;
            padding: 10px 30px;
            font-size: 16px;
        }

        .btn-save:hover {
            background: #3759c8;
        }
    </style>

    <script>
        function previewImage(input) {
            if (input.files && input.files[0]) {
                var reader = new FileReader();
                reader.onload = function (e) {
                    document.getElementById("imgPreview").src = e.target.result;
                };
                reader.readAsDataURL(input.files[0]);
            }
        }
    </script>
    <div class="container py-5">
        <div class="profile-card">

            <h3 class="text-center mb-4">Edit Profile</h3>

            <!-- Profile Image -->
            <div class="text-center">
                <asp:Image ID="imgPreview" CssClass="profile-img" runat="server" />
                <br />
                <asp:FileUpload ID="filePhoto" CssClass="form-control mt-3"
                    onchange="previewImage(this)" runat="server" />
            </div>
            <asp:HiddenField ID="HiddenPhoto" runat="server" />

            <hr />

            <div class="row g-3">

                <div class="col-md-12">
                    <label class="form-label">Full Name</label>
                    <asp:TextBox ID="txtFullName" CssClass="form-control" runat="server"></asp:TextBox>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Email</label>
                    <asp:TextBox ID="txtEmail" CssClass="form-control" Enabled="false" runat="server"></asp:TextBox>
                </div>

                <div class="col-md-6">
                    <label class="form-label">Phone</label>
                    <asp:TextBox ID="txtPhone" CssClass="form-control" runat="server"></asp:TextBox>
                </div>

                <div class="col-md-12">
                    <label class="form-label">Location</label>
                    <asp:TextBox ID="txtLocation" CssClass="form-control" runat="server"></asp:TextBox>
                </div>

            </div>

            <div class="text-center mt-4">
                <asp:Button ID="btnUpdate" runat="server" Text="Save Changes"
                    CssClass="btn btn-save" OnClick="btnUpdate_Click" />
            </div>

        </div>
    </div>

</asp:Content>
