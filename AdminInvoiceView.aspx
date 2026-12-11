<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminInvoiceView.aspx.cs" Inherits="Online_Courier_Shipping.AdminInvoiceView" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>
    body{
        background:#eef1f6;
        font-family:'Segoe UI',sans-serif;
    }

    .invoice-wrapper{
        max-width:850px;
        margin:20px auto;
        background:#fff;
        padding:25px;
        border-radius:10px;
        box-shadow:0 10px 25px rgba(0,0,0,.15);
    }

    .invoice-header{
        display:flex;
        justify-content:space-between;
        border-bottom:2px solid #ddd;
        padding-bottom:10px;
        margin-bottom:15px;
    }

    h2{ color:#0d6efd; }

    .section{ margin-top:15px; }
    .section-title{
        font-weight:600;
        border-bottom:1px solid #ddd;
        margin-bottom:6px;
        padding-bottom:4px;
    }

    table{ width:100%; border-collapse:collapse; }
    td{ padding:6px 4px; }
    .label{ font-weight:600; color:#555; width:30%; }

    .total-row td{
        font-size:18px;
        font-weight:700;
        color:#198754;
        border-top:2px solid #ddd;
        padding-top:10px;
    }

    .actions{
        text-align:center;
        margin-top:25px;
    }

    .actions button{
        padding:10px 22px;
        border:none;
        border-radius:6px;
        font-size:14px;
        cursor:pointer;
        color:#fff;
    }

    .print{background:#0d6efd;}
</style>

<div class="invoice-wrapper">

    <!-- HEADER -->
    <div class="invoice-header">
        <h2>Courier Invoice</h2>
        <div>
            <div><b>Invoice ID:</b> <asp:Label ID="lblInvoiceID" runat="server" /></div>
            <div><b>Date:</b> <asp:Label ID="lblInvoiceDate" runat="server" /></div>
            <div><b>Booking ID:</b> <asp:Label ID="lblBookingID" runat="server" /></div>
        </div>
    </div>

    <!-- SENDER -->
    <div class="section">
        <div class="section-title">Sender Details</div>
        <table>
            <tr><td class="label">Name</td><td><asp:Label ID="lblSenderName" runat="server" /></td></tr>
            <tr><td class="label">Phone</td><td><asp:Label ID="lblSenderPhone" runat="server" /></td></tr>
            <tr><td class="label">Address</td><td><asp:Label ID="lblSenderAddress" runat="server" /></td></tr>
        </table>
    </div>

    <!-- RECEIVER -->
    <div class="section">
        <div class="section-title">Receiver Details</div>
        <table>
            <tr><td class="label">Name</td><td><asp:Label ID="lblReceiverName" runat="server" /></td></tr>
            <tr><td class="label">Phone</td><td><asp:Label ID="lblReceiverPhone" runat="server" /></td></tr>
            <tr><td class="label">Address</td><td><asp:Label ID="lblReceiverAddress" runat="server" /></td></tr>
        </table>
    </div>

    <!-- PARCEL -->
    <div class="section">
        <div class="section-title">Parcel Information</div>
        <table>
            <tr><td class="label">Weight</td><td><asp:Label ID="lblWeight" runat="server" /></td></tr>
            <tr><td class="label">Dimensions</td><td><asp:Label ID="lblDimensions" runat="server" /></td></tr>
            <tr><td class="label">Content</td><td><asp:Label ID="lblContent" runat="server" /></td></tr>
            <tr><td class="label">Distance</td><td><asp:Label ID="lblDistance" runat="server" /></td></tr>
        </table>
    </div>

    <!-- PAYMENT -->
    <div class="section">
        <div class="section-title">Payment Details</div>
        <table>
            <tr><td class="label">Method</td><td><asp:Label ID="lblMethod" runat="server" /></td></tr>
            <tr><td class="label">UPI ID</td><td><asp:Label ID="lblUpi" runat="server" /></td></tr>
            <tr class="total-row">
                <td>Total Amount</td>
                <td>₹ <asp:Label ID="lblAmount" runat="server" /></td>
            </tr>
        </table>
    </div>

    <div class="actions">
        <button class="print" onclick="window.print()">Print Invoice</button>
    </div>

</div>
</asp:Content>
