<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="MHome.aspx.cs" Inherits="Online_Courier_Shipping.MHome" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
/* HERO */
.hero-box {
    background: linear-gradient(135deg, #0b3c5d, #1565c0);
    color: #fff;
    padding: 80px 50px;
    border-radius: 22px;
}

.hero-box h1 {
    font-size: 48px;
    font-weight: 800;
    margin-bottom: 15px;
}

.hero-box p {
    font-size: 20px;
    max-width: 700px;
}

/* MARQUEE */
.update-strip {
    background: #ffcc00;
    padding: 10px;
    border-radius: 10px;
    margin: 30px 0;
    font-weight: 700;
}

/* AD ROTATOR */
.ad-zone {
    margin: 40px 0;
    text-align: center;
}

.ad-zone img {
    max-width: 100%;
    border-radius: 18px;
    box-shadow: 0 15px 35px rgba(0,0,0,0.18);
}

/* SERVICES */
.services {
    display: grid;
    grid-template-columns: repeat(3, 1fr);
    gap: 30px;
    margin-top: 50px;
}

.service-card {
    background: #fff;
    padding: 35px;
    border-radius: 18px;
    box-shadow: 0 12px 28px rgba(0,0,0,0.1);
    transition: 0.3s ease;
}

.service-card:hover {
    transform: translateY(-6px);
}

.service-card h3 {
    color: #0b3c5d;
    margin-bottom: 10px;
}

.service-card p {
    color: #555;
    line-height: 1.6;
}

/* STATS */
.metrics {
    margin: 70px 0;
    display: grid;
    grid-template-columns: repeat(4, 1fr);
    gap: 20px;
    text-align: center;
}

.metric {
    background: #eef2f7;
    padding: 30px;
    border-radius: 16px;
}

.metric h2 {
    color: #0b3c5d;
    font-size: 34px;
}

@media(max-width: 900px) {
    .services, .metrics {
        grid-template-columns: 1fr;
    }
}
</style>

<!-- HERO -->
<div class="hero-box">
    <h1>Logistics Built for the Modern World</h1>
    <p>
        Ship smarter with enterprise-grade courier solutions trusted by
        businesses and individuals across India.
    </p>
</div>

<!-- MARQUEE -->
<div class="update-strip">
    <marquee>
        🚚 Same-Day Metro Delivery • 🌍 Pan-India Coverage • 🔐 Secure Corporate Shipping • 💼 Dedicated Business Accounts
    </marquee>
</div>

<!-- AD ROTATOR -->
<div class="ad-zone">
    <asp:ScriptManager runat="server" />
    <asp:UpdatePanel runat="server">
    <ContentTemplate>
 <asp:AdRotator 
    ID="AdRotator1"
    runat="server"
    AdvertisementFile="~/App_Data/Ads.xml"
    Width="100%"
    Height="300px"
/> <asp:Timer 
            ID="AdTimer"
            runat="server"
            Interval="3000" />

    </ContentTemplate>
</asp:UpdatePanel>

</div>

<!-- SERVICES -->
<div class="services">
    <div class="service-card">
        <h3>📦 Smart Booking</h3>
        <p>Instant shipment booking with automated pricing and secure order confirmation.</p>
    </div>

    <div class="service-card">
        <h3>🚛 Doorstep Pickup</h3>
        <p>Flexible pickup scheduling with trained logistics partners.</p>
    </div>

    <div class="service-card">
        <h3>📍 Real-Time Tracking</h3>
        <p>Track shipments live with precise location updates and delivery status.</p>
    </div>

    <div class="service-card">
        <h3>🏢 Corporate Logistics</h3>
        <p>Bulk shipping, account management, and priority support for businesses.</p>
    </div>

    <div class="service-card">
        <h3>❌ Easy Control</h3>
        <p>Modify, reschedule, or cancel shipments with zero operational friction.</p>
    </div>

    <div class="service-card">
        <h3>📞 24×7 Assistance</h3>
        <p>Always-on customer support from logistics professionals.</p>
    </div>
</div>

<!-- METRICS -->
<div class="metrics">
    <div class="metric"><h2>12K+</h2>Target Clients</div>
    <div class="metric"><h2>2M+</h2>Target Shipments</div>
    <div class="metric"><h2>99%</h2>On-Time</div>
    <div class="metric"><h2>24×7</h2>Support</div>
</div>
    <!-- TERMS & CONDITIONS LINK -->
<div style="text-align:center; margin:40px 0;">
    <a href="MTermsAndConditions.aspx" style="color:#1565c0; font-weight:600; text-decoration:underline;">
        Terms and Conditions
    </a>
</div>

</asp:Content>
