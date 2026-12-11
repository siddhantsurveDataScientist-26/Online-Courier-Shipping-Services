<%@ Page Title="Reschedule Parcel"
    Language="C#"
    MasterPageFile="~/Main.Master"
    AutoEventWireup="true"
    CodeBehind="RescheduleParcel.aspx.cs"
    Inherits="Online_Courier_Shipping.RescheduleParcel" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<!-- ===== FLATPICKR (Date & Time Picker) ===== -->
<link href="https://cdn.jsdelivr.net/npm/flatpickr/dist/flatpickr.min.css" rel="stylesheet" />
<script src="https://cdn.jsdelivr.net/npm/flatpickr"></script>

<style>
    body {
        background: linear-gradient(135deg, #eaf0f8, #d0e0ff);
        font-family: 'Segoe UI', sans-serif;
    }

    .card {
        max-width: 560px;
        margin: 60px auto;
        background: #ffffff;
        padding: 40px;
        border-radius: 20px;
        box-shadow: 0 25px 55px rgba(0,0,0,0.18);
        animation: fadeIn .5s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(15px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .title {
        text-align: center;
        font-size: 28px;
        font-weight: 800;
        color: #1a3c78;
        margin-bottom: 30px;
        border-bottom: 3px solid #1a73e8;
        padding-bottom: 8px;
    }

    .field {
        margin-bottom: 18px;
    }

    .field label {
        display: block;
        font-weight: 600;
        font-size: 14px;
        margin-bottom: 6px;
        color: #333;
    }

    .input-box {
        width: 100%;
        padding: 13px 15px;
        border-radius: 12px;
        border: 1px solid #c6d3eb;
        background: #f8faff;
        font-size: 14px;
        transition: 0.25s;
    }

    .input-box:focus {
        outline: none;
        border-color: #1a73e8;
        background: #fff;
        box-shadow: 0 0 0 3px rgba(26,115,232,0.18);
    }

    .error {
        color: #d93025;
        font-size: 12px;
        margin-top: 4px;
        display: block;
    }

    .btn {
        margin-top: 28px;
        width: 100%;
        padding: 15px;
        border: none;
        border-radius: 16px;
        background: linear-gradient(135deg, #1a73e8, #004aad);
        color: #fff;
        font-size: 18px;
        font-weight: 800;
        cursor: pointer;
    }

    .msg {
        margin-top: 22px;
        text-align: center;
        font-size: 14px;
        font-weight: 700;
        color: #0f9d58;
    }
</style>

<div class="card">

    <div class="title">📅 Schedule Parcel</div>

    <!-- PARCEL ID -->
    <div class="field">
        <label>Parcel ID</label>
        <asp:TextBox ID="txtParcelId" runat="server" CssClass="input-box" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtParcelId"
            ErrorMessage="Parcel ID is required"
            CssClass="error" />
    </div>

    <!-- NAME -->
    <div class="field">
        <label>Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="input-box" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtName"
            ErrorMessage="Name is required"
            CssClass="error" />
    </div>

    <!-- CONTACT -->
    <div class="field">
        <label>Contact No</label>
        <asp:TextBox ID="txtContact" runat="server" CssClass="input-box" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtContact"
            ErrorMessage="Contact number is required"
            CssClass="error" />
        <asp:RegularExpressionValidator runat="server"
            ControlToValidate="txtContact"
            ValidationExpression="^[6-9]\d{9}$"
            ErrorMessage="Enter valid 10-digit mobile number"
            CssClass="error" />
    </div>

    <!-- ADDRESS -->
    <div class="field">
        <label>Address</label>
        <asp:TextBox ID="txtAddress" runat="server"
            CssClass="input-box" TextMode="MultiLine" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtAddress"
            ErrorMessage="Address is required"
            CssClass="error" />
    </div>

    <!-- DATE PICKER -->
    <div class="field">
        <label>Select Date</label>
        <asp:TextBox ID="txtDate" runat="server"
            CssClass="input-box datepicker" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtDate"
            ErrorMessage="Date is required"
            CssClass="error" />
    </div>

    <!-- TIME PICKER -->
    <div class="field">
        <label>Select Time</label>
        <asp:TextBox ID="txtTime" runat="server"
            CssClass="input-box timepicker" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtTime"
            ErrorMessage="Time is required"
            CssClass="error" />
    </div>

    <asp:Button ID="btnSubmit" runat="server"
        Text="Reschedule Parcel"
        CssClass="btn"
        OnClick="btnSubmit_Click" />

    <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

</div>

<script>
    flatpickr(".datepicker", {
        dateFormat: "m/d/Y",
        minDate: "today"
    });

    flatpickr(".timepicker", {
        enableTime: true,
        noCalendar: true,
        dateFormat: "h:i K",
        time_24hr: false
    });
</script>

</asp:Content>
