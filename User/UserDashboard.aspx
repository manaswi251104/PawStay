<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="UserDashboard.aspx.cs" Inherits="User_UserDashboard" %>

<asp:Content ID="StyleContent" ContentPlaceHolderID="HeadContent" runat="Server">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet" />

    <style>
        body {
            background: #f5f5f5;
            font-family: 'Poppins', sans-serif;
        }

        /* Dashboard Title */
        .dashboard-title {
            font-size: 32px;
            font-weight: 700;
            letter-spacing: 1px;
            color: #333;
            margin-bottom: 25px;
        }

        /* Card Design */
        .stat-card {
            background: white;
            padding: 25px;
            border-radius: 16px;
            box-shadow: 0 6px 14px rgba(0,0,0,0.08);
            transition: all .3s;
            text-align: center;
        }

            .stat-card:hover {
                transform: translateY(-6px);
                box-shadow: 0 10px 20px rgba(0,0,0,0.12);
            }

        .stat-icon {
            font-size: 40px;
            margin-bottom: 10px;
            color: #6c63ff;
        }

        .stat-card h3 {
            font-size: 18px;
            margin-bottom: 5px;
            font-weight: 600;
            color: #444;
        }

        .stat-value {
            font-size: 28px;
            font-weight: 700;
            color: #222;
        }

        .section-title {
            margin-top: 50px;
            font-size: 24px;
            font-weight: 600;
            color: #333;
        }

        .divider {
            width: 100%;
            height: 2px;
            background: #ddd;
            margin: 10px 0 25px 0;
        }

    </style>

</asp:Content>

<asp:Content ID="MainContent" ContentPlaceHolderID="MainContent" runat="Server">
    <div class="dashboard-title">User Dashboard</div>

    <!-- Main Stats -->
    <div class="row g-4">

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-paw stat-icon"></i>
                <h3>Total Caretakers</h3>
                <div class="stat-value">
                    <asp:Label ID="lblTotalCaretakers" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-dog stat-icon"></i>
                <h3>Total Pets</h3>
                <div class="stat-value">
                    <asp:Label ID="lblTotalPets" runat="server" />
                </div>
            </div>
        </div>
        
        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-calendar-check stat-icon"></i>
                <h3>Total Bookings</h3>
                <div class="stat-value">
                    <asp:Label ID="lblTotalBookings" runat="server" />
                </div>
            </div>
        </div>

    </div>

    <!-- Booking Status Section -->
  <%--  <div class="section-title">Booking Status</div>
    <div class="divider"></div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-hourglass-half stat-icon"></i>
                <h3>Pending</h3>
                <div class="stat-value">
                    <asp:Label ID="lblPendingBookings" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-circle-check stat-icon"></i>
                <h3>Accepted</h3>
                <div class="stat-value">
                    <asp:Label ID="lblAcceptedBookings" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-ban stat-icon"></i>
                <h3>Rejected</h3>
                <div class="stat-value">
                    <asp:Label ID="lblRejectedBookings" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="stat-card">
                <i class="fa-solid fa-check-double stat-icon"></i>
                <h3>Completed</h3>
                <div class="stat-value">
                    <asp:Label ID="lblCompletedBookings" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="stat-card">
                <i class="fa-solid fa-xmark stat-icon"></i>
                <h3>Cancelled</h3>
                <div class="stat-value">
                    <asp:Label ID="lblCancelledBookings" runat="server" />
                </div>
            </div>
        </div>

    </div>--%>

    <!-- Hire Section -->
    <div class="section-title">Hire Caretaker Stats</div>
    <div class="divider"></div>

    <div class="row g-4">
          <div class="col-md-4">
            <div class="stat-card">
            <i class="fa-solid fa-calendar-days stat-icon"></i>

                <h3>Total Booking Dates</h3>
                <div class="stat-value">
                    <asp:Label ID="totaldates" runat="server" />
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-user-tie stat-icon"></i>
                <h3>Total Hires</h3>
                <div class="stat-value">
                    <asp:Label ID="lblTotalHires" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-hourglass-start stat-icon"></i>
                <h3>Pending</h3>
                <div class="stat-value">
                    <asp:Label ID="lblHirePending" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-thumbs-up stat-icon"></i>
                <h3>Accepted</h3>
                <div class="stat-value">
                    <asp:Label ID="lblHireAccepted" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-6">
            <div class="stat-card">
                <i class="fa-solid fa-thumbs-down stat-icon"></i>
                <h3>Rejected</h3>
                <div class="stat-value">
                    <asp:Label ID="lblHireRejected" runat="server" />
                </div>
            </div>
        </div>

    </div>

    <!-- Hire Date Section -->
    <div class="section-title">Hire Dates Status</div>
    <div class="divider"></div>

    <div class="row g-4">

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-clock stat-icon"></i>
                <h3>Pending Dates</h3>
                <div class="stat-value">
                    <asp:Label ID="lblDatePending" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-check stat-icon"></i>
                <h3>Completed Dates</h3>
                <div class="stat-value">
                    <asp:Label ID="lblDateCompleted" runat="server" />
                </div>
            </div>
        </div>

        <div class="col-md-4">
            <div class="stat-card">
                <i class="fa-solid fa-circle-xmark stat-icon"></i>
                <h3>Cancelled Dates</h3>
                <div class="stat-value">
                    <asp:Label ID="lblDateCancelled" runat="server" />
                </div>
            </div>
        </div>

    </div>

    <!-- Payment -->
    <div class="section-title">Total Payment</div>
    <div class="divider"></div>

    <div class="stat-card">
        <i class="fa-solid fa-indian-rupee-sign stat-icon"></i>
        <h3>Total Amount Paid</h3>
        <div class="stat-value">
            ₹
            <asp:Label ID="lblTotalPayment" runat="server" />
        </div>
    </div>
</asp:Content>
