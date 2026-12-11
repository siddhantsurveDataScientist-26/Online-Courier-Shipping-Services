<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="Online_Courier_Shipping.AdminDashboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
.dashboard {
    padding: 30px;
}

.title {
    font-size: 32px;
    font-weight: 800;
    color: #0b3c5d;
    margin-bottom: 25px;
}

.cards {
    display: grid;
    grid-template-columns: repeat(auto-fit,minmax(240px,1fr));
    gap: 22px;
}

.card {
    background: linear-gradient(135deg,#ffffff,#f4f7fb);
    border-radius: 18px;
    padding: 26px;
    box-shadow: 0 15px 35px rgba(0,0,0,.08);
    position: relative;
}

.card h3 {
    font-size: 15px;
    font-weight: 700;
    color: #666;
}

.card .count {
    font-size: 34px;
    font-weight: 900;
    margin-top: 10px;
}

.users { color: #1e88e5; }
.booking { color: #6a1b9a; }
.payment { color: #2e7d32; }
.cancel { color: #c62828; }
.reschedule { color: #ef6c00; }
.invoice { color: #00838f; }

.icon {
    position: absolute;
    right: 20px;
    top: 20px;
    font-size: 34px;
    opacity: 0.15;
}
</style>

<div class="dashboard">

    <div class="title">📊 Admin Dashboard</div>

    <div class="cards">

        <div class="card users">
            <span class="icon">👤</span>
            <h3>Total Users</h3>
            <div class="count"><asp:Label ID="lblUsers" runat="server" /></div>
        </div>

        <div class="card booking">
            <span class="icon">📦</span>
            <h3>Total Bookings</h3>
            <div class="count"><asp:Label ID="lblBookings" runat="server" /></div>
        </div>

        <div class="card payment">
            <span class="icon">💰</span>
            <h3>Total Revenue (₹)</h3>
            <div class="count"><asp:Label ID="lblRevenue" runat="server" /></div>
        </div>

        <div class="card cancel">
            <span class="icon">❌</span>
            <h3>Cancelled Orders</h3>
            <div class="count"><asp:Label ID="lblCancel" runat="server" /></div>
        </div>

        <div class="card reschedule">
            <span class="icon">⏰</span>
            <h3>Reschedule Requests</h3>
            <div class="count"><asp:Label ID="lblReschedule" runat="server" /></div>
        </div>

        <div class="card invoice">
            <span class="icon">🧾</span>
            <h3>Total Invoices</h3>
            <div class="count"><asp:Label ID="lblInvoice" runat="server" /></div>
        </div>

    </div>
</div>

</asp:Content>

