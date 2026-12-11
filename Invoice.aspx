<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Invoice.aspx.cs" Inherits="Online_Courier_Shipping.Invoice" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
/* ===== SCREEN ===== */
body{
    background:#eef1f6;
    font-family:'Segoe UI',sans-serif;
}

/* ===== INVOICE ===== */
.invoice-wrapper {
    max-width: 850px;
    width: 100%;
    margin: 40px auto;
    background: #fff;
    padding: 25px;
    border-radius: 10px;
    box-shadow: 0 10px 25px rgba(0,0,0,.15);
    overflow: visible !important;   /* ADD THIS */
}

.invoice-header {
    display: flex;
    justify-content: space-between;
    align-items: flex-start;
    width: 100%;
}

.invoice-header div {
    width: auto;
    white-space: normal;
}
.invoice-header h2{
    margin:0;
    color:#0d6efd;
}

/* ===== TABLE LAYOUT ===== */
.section{
    margin-top:15px;
}
.section-title{
    font-weight:600;
    color:#333;
    border-bottom:1px solid #ddd;
    margin-bottom:6px;
    padding-bottom:4px;
}

table{
    width:100%;
    border-collapse:collapse;
}
td{
    padding:6px 4px;
    font-size:14px;
}
td.label{
    font-weight:600;
    color:#555;
    width:30%;
}
td.value{
    color:#222;
}

.total-row td{
    font-size:18px;
    font-weight:700;
    color:#198754;
    border-top:2px solid #ddd;
    padding-top:10px;
}

/* ===== BUTTONS ===== */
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
.pdf{background:#198754;margin-left:10px;}


@page{
    size:A4;
    margin:15mm;
}
</style>

<div class="invoice-wrapper" id="invoice">

    <!-- HEADER -->
   <table style="width:100%; margin-bottom:15px;">
    <tr>
        <td style="text-align:left;">
            <h2 style="margin:0; color:#0d6efd;">Courier Invoice</h2>
        </td>
        <td style="text-align:right;">
            <div style="width: 582px"><b>Date:</b> <asp:Label ID="lblDate" runat="server" /></div>
            <div style="width: 587px"><b>Booking ID:</b> <asp:Label ID="lblBookingID" runat="server" /></div>
        </td>
    </tr>
</table>

    <!-- SENDER -->
    <div class="section">
        <div class="section-title">Sender Details</div>
        <table>
            <tr><td class="label">Name</td><td class="value"><asp:Label ID="lblSenderName" runat="server" /></td></tr>
            <tr><td class="label">Phone</td><td class="value"><asp:Label ID="lblSenderPhone" runat="server" /></td></tr>
            <tr><td class="label">Address</td><td class="value"><asp:Label ID="lblSenderAddress" runat="server" /></td></tr>
        </table>
    </div>

    <!-- RECEIVER -->
    <div class="section">
        <div class="section-title">Receiver Details</div>
        <table>
            <tr><td class="label">Name</td><td class="value"><asp:Label ID="lblReceiverName" runat="server" /></td></tr>
            <tr><td class="label">Phone</td><td class="value"><asp:Label ID="lblReceiverPhone" runat="server" /></td></tr>
            <tr><td class="label">Address</td><td class="value"><asp:Label ID="lblReceiverAddress" runat="server" /></td></tr>
        </table>
    </div>

    <!-- PARCEL -->
    <div class="section">
        <div class="section-title">Parcel Information</div>
        <table>
            <tr><td class="label">Weight</td><td class="value"><asp:Label ID="lblWeight" runat="server" /></td></tr>
            <tr><td class="label">Dimensions</td><td class="value"><asp:Label ID="lblDimensions" runat="server" /></td></tr>
            <tr><td class="label">Content</td><td class="value"><asp:Label ID="lblContent" runat="server" /></td></tr>
            <tr><td class="label">Distance</td><td class="value"><asp:Label ID="lblDistance" runat="server" /></td></tr>
        </table>
    </div>

    <!-- PAYMENT -->
    <div class="section">
        <div class="section-title">Payment</div>
        <table>
            <tr><td class="label">Method</td><td class="value"><asp:Label ID="lblMethod" runat="server" /></td></tr>
            <tr><td class="label">UPI ID</td><td class="value"><asp:Label ID="lblUpi" runat="server" /></td></tr>
            <tr class="total-row">
                <td>Total Amount</td>
                <td>₹ <asp:Label ID="lblAmount" runat="server" /></td>
            </tr>
        </table>
    </div>

    <!-- ACTIONS -->
    <div class="actions">
        <button class="print" onclick="window.print()">Print</button>
        <button class="pdf" onclick="window.print()">Save as PDF</button>
    </div>

</div>
</asp:Content>
