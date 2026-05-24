<%@ Page Title="" Language="C#" MasterPageFile="~/User/UserMasterPage.master" AutoEventWireup="true" CodeFile="HireCaretaker.aspx.cs" Inherits="User_HireCaretaker" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="HeadContent" runat="server">
</asp:Content>

<asp:Content ID="Content3" ContentPlaceHolderID="MainContent" runat="server">
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet" />
    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

    <style>
        .time-slot-section {
            background: linear-gradient(135deg, #fff5f7 0%, #ffe8f0 100%);
            border-radius: 15px;
            padding: 20px;
            border: 2px solid #ffd6e8;
            margin-bottom: 20px;
        }

        .selected-dates-box {
            max-height: 200px;
            overflow-y: auto;
            background: white;
            border-radius: 12px;
            padding: 15px;
            border: 2px solid #ffe3ee;
        }

        .package-option-card {
            background: white;
            border: 2px solid #ffe3ee;
            border-radius: 15px;
            padding: 20px;
            margin-bottom: 15px;
            transition: all 0.3s;
        }

        .package-option-card:hover {
            border-color: #ff8fb1;
            box-shadow: 0 5px 15px rgba(255, 111, 145, 0.2);
        }

        .calendar-wrapper {
            border-radius: 15px;
            overflow: hidden;
        }

        .btn-add-date {
            background: linear-gradient(135deg, #ff8fb1 0%, #ff6f91 100%);
            border: none;
            color: white;
            padding: 10px 30px;
            border-radius: 12px;
            font-weight: 600;
            transition: transform 0.2s;
        }

        .btn-add-date:hover {
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(255, 111, 145, 0.3);
        }

        .btn-remove-date {
            background: linear-gradient(135deg, #dc3545 0%, #c82333 100%);
            border: none;
            color: white;
            padding: 8px 20px;
            border-radius: 10px;
            font-size: 14px;
        }

        .instruction-box {
            background: #fff9e6;
            border-left: 4px solid #ffc107;
            padding: 15px;
            border-radius: 8px;
            margin-bottom: 20px;
        }

        .package-badge {
            display: inline-block;
            padding: 5px 15px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-left: 10px;
        }

        .discount-badge {
            background: linear-gradient(135deg, #28a745 0%, #20c997 100%);
            color: white;
        }
    </style>

    <div class="container mt-4 mb-5">
        <h3 class="mb-4" style="color: #ff6f91;">
            <i class="fas fa-user-nurse"></i>Hire Caretaker
        </h3>

        <!-- MAIN CARD -->
        <div class="card shadow-sm p-4" style="border-radius: 22px; background: #fff8fb; border: 2px solid #ffd6e8; max-width: 1100px;">

            <!-- HEADER DETAILS -->
            <div class="row mb-4">
                <div class="col-md-3 text-center">
                    <asp:Image ID="imgCaretaker" runat="server" CssClass="img-fluid rounded"
                        Style="height: 180px; width: 100%; object-fit: cover; border-radius: 18px; border: 3px solid #ffd6e8;" />
                </div>
                <div class="col-md-9">
                    <h3 class="fw-bold" style="color: #ff6f91;">
                        <asp:Label ID="lblName" runat="server"></asp:Label>
                    </h3>
                    <p>
                        <strong>Service:</strong>
                        <asp:Label ID="lblService" runat="server"></asp:Label>
                    </p>
                    <p>
                        <strong>Price per Day:</strong>
                        <asp:Label ID="lblPrice" runat="server"></asp:Label>
                    </p>
                    <p>
                        <strong>Rating:</strong> ⭐
                        <asp:Label ID="lblRating" runat="server"></asp:Label>/5
                    </p>
                </div>
            </div>

            <hr />

            <!-- PACKAGE TYPE SELECTION -->
            <div class="package-option-card">
                <h4 style="color: #ff6f91;" class="mb-3">
                    <i class="fas fa-box-open"></i>Select Booking Type
                </h4>
                <div class="row align-items-center">
                    <div class="col-md-8">
                        <asp:DropDownList ID="ddlPackageType" runat="server"
                            CssClass="form-select form-select-lg"
                            AutoPostBack="true"
                            OnSelectedIndexChanged="ddlPackageType_SelectedIndexChanged"
                            Style="border-radius: 12px; border: 2px solid #ffe3ee; padding: 12px;">
                        </asp:DropDownList>
                    </div>
                    <div class="col-md-4 text-end">
                        <asp:Label ID="lblDiscountInfo" runat="server"
                            CssClass="package-badge discount-badge"
                            Visible="false">
                        </asp:Label>
                    </div>
                </div>

                <div class="alert alert-info mt-3" style="border-radius: 12px;">
                    <strong>💡 Package Benefits:</strong><br />
                    • Weekly: Save 10% | Monthly: Save 15% <br />
                    • Package bookings apply the same time slot for all days
                </div>
            </div>

            <hr />

            <!-- DAILY BOOKING PANEL -->
            <asp:Panel ID="pnlDailyBooking" runat="server" Visible="true">
                <div class="time-slot-section">
                    <h4 style="color: #ff6f91;" class="mb-3">
                        <i class="fas fa-calendar-day"></i>Daily Booking - Select Individual Dates
                    </h4>

                    <div class="instruction-box">
                        <h6 class="mb-2"><i class="fas fa-info-circle"></i><strong>How to Book:</strong></h6>
                        <ol class="mb-0" style="padding-left: 20px;">
                            <li>Click on dates in the calendar below</li>
                            <li>Choose a time slot for each date</li>
                            <li>Click "Add Date & Time" to confirm</li>
                            <li>Repeat for multiple dates as needed</li>
                        </ol>
                    </div>

                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>

                            <div class="row">
                                <!-- CALENDAR SECTION -->
                                <div class="col-md-6 mb-3">
                                    <h6 class="mb-2" style="color: #ff6f91;">Step 1: Choose Date</h6>
                                    <div class="calendar-wrapper border p-2" style="border-radius: 15px; border: 2px solid #ffe3ee; background: white;">
                                        <asp:Calendar ID="Calendar1" runat="server"
                                            OnSelectionChanged="Calendar1_SelectionChanged"
                                            SelectionMode="Day"
                                            CssClass="w-100 text-center"
                                            TitleStyle-BackColor="#ff8fb1"
                                            TitleStyle-ForeColor="white"
                                            TitleStyle-Font-Bold="true"
                                            DayHeaderStyle-BackColor="#ffe3ee"
                                            DayHeaderStyle-ForeColor="#ff6f91"
                                            DayHeaderStyle-Font-Bold="true"
                                            SelectedDayStyle-BackColor="#ff6f91"
                                            SelectedDayStyle-ForeColor="white"
                                            TodayDayStyle-BackColor="#fff0f6"
                                            BorderColor="#ffd6e8"
                                            BorderWidth="0"></asp:Calendar>
                                    </div>
                                </div>

                                <!-- TIME SLOT SECTION -->
                                <div class="col-md-6">
                                    <h6 class="mb-2" style="color: #ff6f91;">Step 2: Choose Time Slot</h6>

                                    <div class="mb-3">
                                        <label class="form-label fw-bold">Selected Date:</label>
                                        <asp:TextBox ID="txtCurrentDate" runat="server" CssClass="form-control"
                                            ReadOnly="true" Style="border-radius: 12px; border: 2px solid #ffe3ee;">
                                        </asp:TextBox>
                                    </div>

                                    <div class="mb-3">
                                        <label class="form-label fw-bold">Time Slot:</label>
                                        <asp:DropDownList ID="ddlTimeSlot" runat="server" CssClass="form-select"
                                            Style="border-radius: 12px; border: 2px solid #ffe3ee; padding: 10px;">
                                        </asp:DropDownList>
                                    </div>

                                    <div class="d-flex gap-2">
                                        <asp:Button ID="btnAddDateTime" runat="server"
                                            Text="Add Date & Time"
                                            CssClass="btn-add-date flex-fill"
                                            OnClick="btnAddDateTime_Click" />

                                        <asp:Button ID="btnRemoveDateTime" runat="server"
                                            Text="Remove"
                                            CssClass="btn-remove-date"
                                            OnClick="btnRemoveDateTime_Click" />
                                    </div>
                                </div>
                            </div>

                            <!-- SELECTED DATES BOX -->
                            <h5 style="color: #ff6f91;" class="mb-3 mt-4">
                                <i class="fas fa-list-check"></i>Your Selected Dates & Time Slots
                            </h5>

                            <div class="selected-dates-box mb-3">
                                <asp:TextBox ID="txtSelectedDates" runat="server"
                                    CssClass="form-control border-0"
                                    TextMode="MultiLine"
                                    ReadOnly="true"
                                    Style="background: transparent; min-height: 100px;">
                                </asp:TextBox>
                            </div>

                            <asp:HiddenField ID="hfCurrentDate" runat="server" />
<%--                            <asp:HiddenField ID="hfSelectedDates" runat="server" />--%>

                        </ContentTemplate>

                        <Triggers>
                            <asp:AsyncPostBackTrigger ControlID="Calendar1" EventName="SelectionChanged" />
                            <asp:AsyncPostBackTrigger ControlID="btnAddDateTime" EventName="Click" />
                            <asp:AsyncPostBackTrigger ControlID="btnRemoveDateTime" EventName="Click" />
                        </Triggers>
                    </asp:UpdatePanel>
                </div>
            </asp:Panel>

            <!-- PACKAGE BOOKING PANEL -->
            <asp:Panel ID="pnlPackageBooking" runat="server" Visible="false">
                <div class="time-slot-section">
                    <h4 style="color: #ff6f91;" class="mb-3">
                        <i class="fas fa-calendar-check"></i>Package Booking Details
                    </h4>

                    <div class="alert alert-success" style="border-radius: 12px;">
                        <strong>📦 Package Benefits:</strong> Your selected package will automatically cover consecutive days 
                        with the same time slot. Great for consistent care!
                    </div>

                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-bold">
                                <i class="fas fa-calendar-alt"></i>Package Start Date
                            </label>
                            <asp:TextBox ID="txtPackageStartDate" runat="server"
                                TextMode="Date"
                                CssClass="form-control form-control-lg"
                                Style="border-radius: 12px; border: 2px solid #ffe3ee; padding: 12px;">
                            </asp:TextBox>
                            <small class="text-muted">Select when you want the package to begin</small>
                        </div>

                        <div class="col-md-6 mb-3">
                            <label class="form-label fw-bold">
                                <i class="fas fa-clock"></i>Time Slot (For All Days)
                            </label>
                            <asp:DropDownList ID="ddlPackageTimeSlot" runat="server"
                                CssClass="form-select form-select-lg"
                                Style="border-radius: 12px; border: 2px solid #ffe3ee; padding: 12px;">
                                <asp:ListItem Value="">Select Time Slot</asp:ListItem>
                                <asp:ListItem Value="Morning">Morning (6 AM - 12 PM)</asp:ListItem>
                                <asp:ListItem Value="Afternoon">Afternoon (12 PM - 6 PM)</asp:ListItem>
                                <asp:ListItem Value="Evening">Evening (6 PM - 10 PM)</asp:ListItem>
                                <asp:ListItem Value="Full Day">Full Day (6 AM - 10 PM)</asp:ListItem>
                            </asp:DropDownList>
                            <small class="text-muted">This time slot applies to all package days</small>
                        </div>
                    </div>

                    <div class="alert alert-warning" style="border-radius: 12px;">
                        <i class="fas fa-info-circle"></i><strong>Note:</strong>
                        The package will run continuously from your start date. 
                        Weekly = 7 days | Monthly = 30 days 
                    </div>
                </div>
            </asp:Panel>

            <hr />

            <!-- TOTAL AMOUNT - ESTIMATED -->
            <div class="mt-4 p-3" style="border-radius: 12px; border: 2px solid #ffd6e8; background: #fff0f6;">
                <h5 style="color: #ff6f91;"><i class="fas fa-calculator"></i>Booking Summary (Estimated)</h5>
                <div class="row mt-3">
                    <div class="col-md-4">
                        <p class="mb-2">
                            <strong>Days/Sessions:</strong>
                            <span class="badge bg-primary ms-2" style="font-size: 16px;">
                                <asp:Label ID="lblDays" runat="server" Text="0"></asp:Label>
                            </span>
                        </p>
                    </div>
                    <div class="col-md-4">
                        <p class="mb-2">
                            <strong>Rate per Day:</strong>
                            <span class="badge bg-info ms-2" style="font-size: 16px;">₹<asp:Label ID="Label1" runat="server"></asp:Label>
                            </span>
                        </p>
                    </div>
                    <div class="col-md-4">
                        <p class="mb-2">
                            <strong>Estimated Total:</strong>
                            <span class="badge bg-warning ms-2" style="font-size: 18px;">₹<asp:Label ID="lblTotalAmount" runat="server" Text="0"></asp:Label>
                            </span>
                        </p>
                    </div>
                </div>
                <div class="alert alert-warning mt-3 mb-0" style="border-radius: 12px;">
                    <small>
                        <i class="fas fa-info-circle"></i><strong>Note:</strong>
                        This is an estimated amount. Payment will be required only after the caretaker approves your request.
                    </small>
                </div>
            </div>

            <hr />

            <!-- ACTION BUTTON - VISIBLE FOR ALL PACKAGE TYPES -->
            <div class="text-center mt-4">
                <asp:Label ID="lblBookingTypeInfo" runat="server" CssClass="text-muted mb-2 d-block" 
                    Text="Click below to send booking request for your selected package"></asp:Label>
                <asp:Button ID="btnConfirmHire" runat="server"
                    Text="📋 Send Booking Request to Caretaker"
                    CssClass="btn"
                    Style="background: linear-gradient(135deg, #ff8fb1 0%, #ff6f91 100%); color: white; padding: 15px 60px; border-radius: 14px; font-size: 18px; font-weight: 600; border: none; box-shadow: 0 4px 10px rgba(255, 111, 145, 0.3);"
                    OnClick="btnConfirmHire_Click" />
            </div>

            <div class="alert alert-info mt-3" style="border-radius: 12px;">
                <small>
                    <strong><i class="fas fa-lightbulb"></i>How it works:</strong><br />
                    1. Send your booking request with dates and time slots to the caretaker<br />
                    2. Wait for the caretaker to review and approve your request<br />
                    3. Once approved, you'll receive a notification with a payment link<br />
                    4. Complete the payment to confirm your booking
                </small>
            </div>
        </div>

    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" />
</asp:Content>