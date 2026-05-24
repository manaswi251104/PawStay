<%@ Page Title="My Pets" Language="C#" MasterPageFile="~/User/UserMasterPage.master"
    AutoEventWireup="true" CodeFile="EditPet.aspx.cs" Inherits="User_EditPet" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    /* Cute Pastel Theme */
    .cute-card {
        border-radius: 20px;
        background: #fffafc;
        border: 2px solid #ffe3ed;
        transition: 0.3s;
    }

    .cute-card:hover {
        transform: translateY(-4px);
        box-shadow: 0 6px 18px rgba(255, 182, 193, 0.4);
    }

    .pet-title {
        font-family: 'Poppins', sans-serif;
        font-weight: 600;
        color: #ff6f91;
    }

    .cute-label {
        font-weight: bold;
        color: #ff9aae;
    }

    .cute-btn-primary {
        background: #ff8fb1;
        border: none;
        border-radius: 10px;
        padding: 6px 16px;
    }

    .cute-btn-primary:hover {
        background: #ff759e;
    }

    /* Edit Panel Cute Style */
    #pnlEdit {
        background: #fff0f5;
        border-radius: 18px;
        border: 2px solid #ffc2d1;
    }

    #pnlEdit h4 {
        color: #ff6f91;
        font-weight: 600;
    }

    .form-control {
        border-radius: 12px !important;
        border: 1.8px solid #ffcfe0;
    }

    .btn-success {
        background: #91e6c2;
        border-radius: 12px;
        border: none;
    }

    .btn-success:hover {
        background: #7bd9b3;
    }

    .btn-secondary {
        border-radius: 12px;
    }
</style>


<h3 class="mb-4" style="color:#ff6f91; font-weight:700;">🐾 Your Pets</h3>

<asp:Repeater ID="rptPets" runat="server" OnItemCommand="rptPets_ItemCommand">
    <ItemTemplate>
        <div class="card cute-card shadow-sm mb-3" style="max-width: 650px;">
            <div class="row g-0">
                <div class="col-md-4 p-2">
                    <img src='<%# ResolveUrl("~/Uploads/Petimg/" + Eval("Photo")) %>'
                         class="img-fluid rounded"
                         style="height:180px; width:100%; object-fit:cover; border-radius:16px;" />
                </div>

                <div class="col-md-8">
                    <div class="card-body">

                        <h5 class="pet-title"><%# Eval("Name") %></h5>

                        <p class="card-text mb-1"><span class="cute-label">Breed:</span> <%# Eval("Breed") %></p>
                        <p class="card-text mb-1"><span class="cute-label">Age:</span> <%# Eval("Age") %> years</p>
                        <p class="card-text mb-1"><span class="cute-label">Diet:</span> <%# Eval("Diet") %></p>
                        <p class="card-text mb-1"><span class="cute-label">Medical History:</span> <%# Eval("MedicalHistory") %></p>

                        <asp:LinkButton ID="btnEdit" runat="server" CommandName="EditPet"
                            CommandArgument='<%# Eval("PetId") %>'
                            CssClass="btn cute-btn-primary btn-sm mt-2">
                            ✏️ Edit
                        </asp:LinkButton>

                    </div>
                </div>
            </div>
        </div>
    </ItemTemplate>
</asp:Repeater>

<asp:Label ID="lblNoPets" runat="server" CssClass="text-danger fw-bold" Visible="false"></asp:Label>


<!-- Edit Panel -->
<asp:Panel ID="pnlEdit" runat="server" Visible="false" CssClass="card p-4 shadow-sm mt-4" style="max-width:650px;">
    <h4>✨ Edit Pet Details</h4>

    <asp:HiddenField ID="hfPetId" runat="server" />

    <div class="mb-3">
        <label class="cute-label">Pet Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
    </div>

    <div class="mb-3">
        <label class="cute-label">Breed</label>
        <asp:TextBox ID="txtBreed" runat="server" CssClass="form-control" />
    </div>

    <div class="mb-3">
        <label class="cute-label">Age</label>
        <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" />
    </div>
     <div class="mb-3">
        <label class="cute-label">MedicalHistory</label>
        <asp:TextBox ID="txtmedihistory" runat="server" CssClass="form-control" />
    </div>

    <div class="mb-3">
        <label class="cute-label">Diet</label>
        <asp:TextBox ID="txtDiet" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3" />
    </div>

    <div class="mb-3">
        <label class="cute-label">Current Photo</label><br />
        <asp:Image ID="imgCurrentPhoto" runat="server" Width="150" Height="150" CssClass="border rounded mb-2" 
                   style="border-radius:16px;" />
    </div>

    <div class="mb-3">
        <label class="cute-label">Upload New Photo (optional)</label>
        <asp:FileUpload ID="fileUploadPhoto" runat="server" CssClass="form-control" />
    </div>

    <asp:Button ID="btnSave" runat="server" Text="💾 Save Changes" CssClass="btn btn-success" OnClick="btnSave_Click" />
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="btn btn-secondary ms-2" OnClick="btnCancel_Click" />
</asp:Panel>

</asp:Content>
