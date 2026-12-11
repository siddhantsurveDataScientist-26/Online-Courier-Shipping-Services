<%@ Page Title="Cancel Booking"
    Language="C#"
    MasterPageFile="~/Main.Master"
    AutoEventWireup="true"
    CodeBehind="CancelBooking.aspx.cs"
    Inherits="Online_Courier_Shipping.CancelBooking" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body {
        background: linear-gradient(135deg, #edf2f8, #d6e4f5);
        font-family: 'Segoe UI', sans-serif;
    }

    .cancel-card {
        max-width: 520px;
        margin: 60px auto;
        background: #ffffff;
        padding: 38px 42px;
        border-radius: 18px;
        box-shadow: 0 22px 50px rgba(0,0,0,0.18);
        animation: fadeIn 0.5s ease;
    }

    @keyframes fadeIn {
        from { opacity: 0; transform: translateY(12px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .title {
        text-align: center;
        font-size: 26px;
        font-weight: 800;
        color: #1f3b6e;
        margin-bottom: 28px;
        border-bottom: 3px solid #1a73e8;
        display: inline-block;
        padding-bottom: 6px;
        width: 100%;
    }

    .field {
        margin-bottom: 18px;
    }

    .field label {
        font-weight: 600;
        font-size: 14px;
        color: #333;
        display: block;
        margin-bottom: 6px;
    }

    .input-box {
        width: 100%;
        padding: 13px 15px;
        border-radius: 12px;
        border: 1px solid #c9d3e3;
        background: #f7f9fc;
        font-size: 14px;
        transition: all 0.2s ease;
    }

    .input-box:focus {
        outline: none;
        border-color: #1a73e8;
        background: #fff;
        box-shadow: 0 0 0 3px rgba(26,115,232,0.15);
    }

    textarea.input-box {
        resize: none;
        height: 95px;
    }

    .error {
        color: #d93025;
        font-size: 12px;
        margin-top: 4px;
        display: block;
    }

    .btn {
        margin-top: 26px;
        width: 100%;
        padding: 15px;
        border: none;
        border-radius: 14px;
        background: linear-gradient(135deg, #1a73e8, #0b5ed7);
        color: #fff;
        font-size: 17px;
        font-weight: 800;
        cursor: pointer;
        letter-spacing: 0.4px;
    }

    .btn:hover {
        opacity: 0.95;
    }

    .msg {
        margin-top: 20px;
        text-align: center;
        font-weight: 700;
        font-size: 14px;
    }

    .success {
        color: #0f9d58;
    }
</style>

<div class="cancel-card">

    <div class="title">Cancel Booking</div>

    <!-- NAME -->
    <div class="field">
        <label>Name</label>
        <asp:TextBox ID="txtName" runat="server" CssClass="input-box" />
        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtName"
            ErrorMessage="Name is required"
            CssClass="error"
            Display="Dynamic" />
    </div>

    <!-- BILL ID -->
    <div class="field">
        <label>Bill ID</label>
        <asp:TextBox ID="txtBillId" runat="server" CssClass="input-box" />
        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtBillId"
            ErrorMessage="Bill ID is required"
            CssClass="error"
            Display="Dynamic" />
    </div>

    <!-- REASON -->
    <div class="field">
        <label>Reason for Cancellation</label>
        <asp:TextBox
            ID="txtReason"
            runat="server"
            CssClass="input-box"
            TextMode="MultiLine" />
        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtReason"
            ErrorMessage="Please provide a reason"
            CssClass="error"
            Display="Dynamic" />
    </div>

    <!-- SUBMIT -->
    <asp:Button
        ID="btnCancel"
        runat="server"
        Text="Submit Cancellation"
        CssClass="btn"
        OnClick="btnCancel_Click" />

    <!-- MESSAGE -->
    <asp:Label ID="lblMsg" runat="server" CssClass="msg" />

</div>

</asp:Content>
