<%@ Page Title="Payment" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="Pay.aspx.cs" Inherits="User_Pay" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
    <style>
        body { background-color: #f4f6f8; }
        .card { border-radius: 12px; box-shadow: 0 8px 20px rgba(0,0,0,0.08); }
        .payment-section { background-color: #ffffff; padding: 25px; border-radius: 12px; box-shadow: 0 6px 15px rgba(0,0,0,0.05); }
        .payment-section h4 { margin-bottom: 25px; font-weight: 600; color: #111827; }
        .btn-pay { background-color: #10b981; color: white; font-weight: 600; border-radius: 8px; width: 100%; padding: 12px; font-size: 1rem; transition: 0.3s; }
        .btn-pay:hover { background-color: #059669; box-shadow: 0 5px 15px rgba(0,0,0,0.2); }
        .form-control { border-radius: 8px; padding: 10px; font-size: 0.95rem; }
        .payment-label { font-weight: 600; color: #374151; margin-bottom: 5px; }
        .section-title { font-size: 1.3rem; font-weight: 700; margin-bottom: 20px; color: #111827; }
        .total-amount { font-size: 1.8rem; font-weight: 700; color: #10b981; }
        .badge-paid { background-color: #10b981; color: #fff; padding: 6px 12px; font-size: 0.9rem; border-radius: 20px; }
        .badge-pending { background-color: #facc15; color: #111827; padding: 6px 12px; font-size: 0.9rem; border-radius: 20px; }
        .card-header { font-weight: 700; color: #111827; margin-bottom: 15px; }
        .card-body td { vertical-align: middle; }
        .card-body th { width: 40%; font-weight: 600; color: #374151; }
        .card-body tr:hover { background-color: #f9fafb; }
        .logos img { max-height: 40px; margin-right: 10px; }
    </style>
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container mt-5">
        <div class="row g-4">

            <!-- Booking Details -->
            <div class="col-lg-6">
                <div class="card p-4">
                    <div class="card-header section-title"><i class="fas fa-info-circle"></i> Booking Details</div>
                    <div class="card-body">
                        <table class="table table-borderless mb-0">
                            <tr>
                                <th>Booking ID:</th>
                                <td><asp:Label ID="lblHireId" runat="server" Text=""></asp:Label></td>
                            </tr>
                            <tr>
                                <th>Service Name:</th>
                                <td><asp:Label ID="lblServiceName" runat="server" Text=""></asp:Label></td>
                            </tr>
                            <tr>
                                <th>Hire Status:</th>
                                <td><asp:Label ID="lblHireStatus" runat="server" Text=""></asp:Label></td>
                            </tr>
                            <tr>
                                <th>Package Type:</th>
                                <td><asp:Label ID="lblPackageType" runat="server" Text=""></asp:Label></td>
                            </tr>
                            <tr>
                                <th>Total Payment:</th>
                                <td class="total-amount">₹<asp:Label ID="lblTotalPayment" runat="server" Text=""></asp:Label></td>
                            </tr>
                            <tr>
                                <th>Payment Status:</th>
                                <td>
                                    <asp:Label ID="lblPaymentStatus" runat="server" Text=""></asp:Label>
                                    <asp:Label ID="lblAlreadyPaid" runat="server" CssClass="badge-paid ms-2" Visible="false" Text="Payment Completed ✅"></asp:Label>
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Payment Form -->
            <div class="col-lg-6">
                <div class="payment-section">
                    <h4 class="section-title"><i class="fas fa-credit-card"></i> Payment Gateway (Dummy)</h4>

                    <div class="mb-3 logos text-center">
                        <img src="https://img.icons8.com/color/48/000000/visa.png" />
                        <img src="https://img.icons8.com/color/48/000000/mastercard.png" />
                        <img src="https://img.icons8.com/color/48/000000/amex.png" />
                    </div>

                    <div class="mb-3">
                        <label class="payment-label">Card Number</label>
                        <input type="text" class="form-control" placeholder="1234 5678 9012 3456" maxlength="19" />
                    </div>

                    <div class="row mb-3">
                        <div class="col-md-6">
                            <label class="payment-label">Expiry</label>
                            <input type="text" class="form-control" placeholder="MM/YY" maxlength="5" />
                        </div>
                        <div class="col-md-6">
                            <label class="payment-label">CVV</label>
                            <input type="password" class="form-control" placeholder="123" maxlength="3" />
                        </div>
                    </div>

                    <asp:Button ID="btnPayNow" runat="server" CssClass="btn btn-dark" Text="Pay Now" OnClick="btnPayNow_Click" />
                </div>
            </div>

        </div>
    </div>

    <script src="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/js/all.min.js"></script>
</asp:Content>