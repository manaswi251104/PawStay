<%@ Page Title="Add Pet" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="AddPetDetails.aspx.cs" Inherits="User_AddPetDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server"></asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">

<style>
    @import url('https://fonts.googleapis.com/css2?family=Baloo+2:wght@400;600;700&display=swap');

    body {
        font-family: 'Baloo 2', cursive !important;
    }

    .page-container {
        display: flex;
        gap: 40px;
        max-width: 1050px;
        margin: 40px auto;
    }

    /* ---- Cute Form Card ---- */
    .form-container {
        flex: 1 1 40%;
        background: #fff7fb;
        padding: 30px;
        border-radius: 20px;
        box-shadow: 0 6px 20px rgba(255, 172, 196, 0.3);
        border: 3px dashed #ffb3c6;
        position: relative;
    }

    /* Cute paw icon floating */
    .form-container:before {
        content: "🐾";
        position: absolute;
        right: 15px;
        top: -10px;
        font-size: 40px;
        opacity: .4;
    }

    .list-container {
        flex: 1 1 60%;
        background: #fef9ff;
        padding: 30px;
        border-radius: 20px;
        box-shadow: 0 6px 20px rgba(255, 172, 196, 0.2);
        border: 3px dashed #ffd1e0;
        position: relative;
    }

    .list-container:before {
        content: "🐶";
        position: absolute;
        left: 15px;
        top: -10px;
        font-size: 40px;
        opacity: .35;
    }

    h2 {
        font-size: 28px;
        font-weight: 700;
        color: #ff5c8a;
        text-align: center;
        margin-bottom: 20px;
    }

    /* Cute paw separator */
    .paw-divider {
        text-align: center;
        font-size: 22px;
        margin-bottom: 15px;
    }

    .paw-divider span {
        margin: 0 5px;
        opacity: .6;
    }

    .form-group label {
        font-size: 1.1rem;
        color: #ff5c8a;
        font-weight: 600;
    }

    .form-control {
        border: 2px solid #ffc7da;
        border-radius: 14px;
        padding: 12px;
        font-size: 1rem;
        transition: 0.3s ease;
    }

    .form-control:focus {
        border-color: #ff4d6d;
        box-shadow: 0 0 10px rgba(255, 77, 109, 0.4);
    }

    .btn-primary {
        background: #ff5c8a;
        border: none;
        padding: 12px 30px;
        border-radius: 40px;
        font-size: 1.2rem;
        font-weight: 700;
        color: white;
        width: 100%;
        max-width: 320px;
        margin-top: 10px;
        transition: 0.3s;
    }

    .btn-primary:hover {
        background: #ff3c6a;
        transform: scale(1.05);
    }

    /* ---- Table Cute Style ---- */
    table {
        width: 100%;
        border-collapse: collapse;
        border-radius: 15px;
        overflow: hidden;
        font-size: 1rem;
    }

    th {
        background: #ffbcd4;
        color: #7a2e52;
        padding: 12px;
        text-align: left;
        font-size: 1.1rem;
    }

    th:before {
        content: "🐾 ";
    }

    td {
        padding: 12px;
        border-bottom: 1px solid #ffd6e7;
    }

    .action-btn {
        background: #ff5c8a;
        color: white;
        border-radius: 8px;
        padding: 5px 10px;
        text-decoration: none;
        font-size: .9rem;
        transition: .3s;
    }

    .action-btn:hover {
        background: #ff3c6a;
    }

    /* Pet image cute styling */
    .pet-img {
        width: 80px;
        height: 80px;
        border-radius: 14px;
        border: 3px solid #ff9fba;
        object-fit: cover;
        background: white;
    }

    /* Message Label */
    #<%= lblMessage.ClientID %> {
        font-weight: 700;
        color: #ff3c6a;
        font-size: 1rem;
        text-align: center;
        display: block;
        margin-bottom: 10px;
    }

    /* Mobile */
    @media (max-width: 768px) {
        .page-container {
            flex-direction: column;
            max-width: 95%;
            gap: 20px;
        }
    }
    .pet-grid {
    width: 100%;
    border-collapse: collapse;
    font-family: 'Nunito', sans-serif;
}

.pet-grid th {
    background: #ffe6ef;
    color: #ff6f91;
    padding: 12px;
    font-weight: 700;
}

.pet-grid td {
    padding: 12px;
    border-bottom: 1px solid #ffd3e0;
    color: #663399;
}

.pet-img {
    width: 65px;
    height: 65px;
    border-radius: 10px;
    object-fit: cover;
    border: 3px solid #ffbcd1;
}

/* Cute Buttons */
.btn-edit, .btn-delete, .btn-save, .btn-cancel {
    padding: 7px 10px;
    margin-right: 5px;
    border-radius: 8px;
    font-size: 16px;
    cursor: pointer;
    text-decoration: none;
    transition: 0.25s ease;
}

/* Edit = Paw Icon */
.btn-edit {
    background: #ffe6fa;
    color: #d63384;
}

.btn-edit:hover {
    background: #ffb8e2;
    transform: scale(1.15);
}

/* Delete = Heart Trash */
.btn-delete {
    background: #ffe6e9;
    color: #d9534f;
}

.btn-delete:hover {
    background: #ffb4bb;
    transform: scale(1.15);
}

/* Save */
.btn-save {
    background: #d4f8d4;
    color: #1d7a1d;
}

.btn-save:hover {
    background: #aef3ae;
    transform: scale(1.15);
}

/* Cancel */
.btn-cancel {
    background: #ffe0cc;
    color: #cc5200;
}

.btn-cancel:hover {
    background: #ffbf99;
    transform: scale(1.15);
}

</style>

<div class="page-container">

    <!-- Left = Cute Form -->
    <div class="form-container">
        <h2><i class="fa-solid fa-paw"></i> Add Pet Details</h2>

        <div class="paw-divider">
            <span>🐾</span><span>🐾</span><span>🐾</span>
        </div>

        <asp:Label ID="lblMessage" runat="server"></asp:Label>

        <div class="form-group">
            <label>🐶 Pet Name</label>
            <asp:TextBox ID="txtName" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>🐾 Breed</label>
            <asp:TextBox ID="txtBreed" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>🎂 Age</label>
            <asp:TextBox ID="txtAge" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>❤️ Medical History</label>
            <asp:TextBox ID="txtMedicalHistory" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>🍖 Diet</label>
            <asp:TextBox ID="txtDiet" runat="server" CssClass="form-control" />
        </div>

        <div class="form-group">
            <label>📸 Pet Photo</label>
            <asp:FileUpload ID="fuPhoto" runat="server" CssClass="form-control" />
        </div>

        <asp:Button ID="btnSave" runat="server" Text="Save Pet 🐾" CssClass="btn btn-primary" OnClick="btnSave_Click" />
    </div>

    <!-- Right = Cute List -->
    <!-- 🐾 Bootstrap Modal for Edit/Delete -->

    <div class="list-container">
        <h2><i class="fa-solid fa-dog"></i> My Pets</h2>

<asp:GridView ID="gvPets" runat="server"
    AutoGenerateColumns="False"
    DataKeyNames="PetId"
    OnRowEditing="gvPets_RowEditing"
    OnRowUpdating="gvPets_RowUpdating"
    OnRowCancelingEdit="gvPets_RowCancelingEdit"
    OnRowDeleting="gvPets_RowDeleting">

    <Columns>
        <asp:BoundField DataField="PetId" HeaderText="ID" Visible="False" ReadOnly="True" />

        <asp:BoundField HeaderText="Name" DataField="Name" />
        <asp:BoundField HeaderText="Breed" DataField="Breed" />
        <asp:BoundField HeaderText="Age" DataField="Age" />
        <asp:BoundField HeaderText="Medical History" DataField="MedicalHistory" />
        <asp:BoundField HeaderText="Diet" DataField="Diet" />

        <asp:TemplateField HeaderText="Photo">
            <ItemTemplate>
               <asp:Image ID="imgPet" runat="server" CssClass="pet-img"
    ImageUrl='<%# Eval("Photo") == null 
        ? ResolveUrl("~/images/no-image.png") 
        : (Eval("Photo").ToString().StartsWith("~") 
              ? ResolveUrl(Eval("Photo").ToString()) 
              : ResolveUrl("~/Uploads/Petimg/" + Eval("Photo").ToString())) %>' />

            </ItemTemplate>
        </asp:TemplateField>

<asp:TemplateField HeaderText="Actions">
    <ItemTemplate>
        <!-- Edit Button -->
        <asp:LinkButton ID="btnEdit" runat="server" CommandName="Edit" CssClass="btn-edit">
            <i class="fa-solid fa-pen-to-square"></i>
        </asp:LinkButton>

        <!-- Delete Button -->
        <asp:LinkButton ID="btnDelete" runat="server" CommandName="Delete" CssClass="btn-delete"
            OnClientClick="return confirm('Delete this pet? 🐾');">
            <i class="fa-solid fa-trash"></i>
        </asp:LinkButton>
    </ItemTemplate>

    <EditItemTemplate>
        <asp:LinkButton ID="btnUpdate" runat="server" CommandName="Update" CssClass="btn-save">
            <i class="fa-solid fa-check"></i>
        </asp:LinkButton>

        <asp:LinkButton ID="btnCancel" runat="server" CommandName="Cancel" CssClass="btn-cancel">
            <i class="fa-solid fa-xmark"></i>
        </asp:LinkButton>
    </EditItemTemplate>
</asp:TemplateField>

    </Columns>
</asp:GridView>
    </div>
</div>

</asp:Content>
