<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="MAbout.aspx.cs" Inherits="Online_Courier_Shipping.MAbout" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
/* HERO SECTION */
.about-hero {
    background: linear-gradient(135deg,#0b3c5d,#1976d2);
    color: #fff;
    padding: 90px 40px;
    border-radius: 22px;
    text-align: center;
    margin-bottom: 60px;
}
.about-hero h1 {
    font-size: 48px;
    font-weight: 800;
}
.about-hero p {
    max-width: 760px;
    margin: 18px auto 0;
    font-size: 20px;
}

/* STORY */
.story {
    display: grid;
    grid-template-columns: 1fr 1fr;
    gap: 40px;
    align-items: center;
    margin-bottom: 80px;
}
.story h2 {
    font-size: 34px;
    color: #0b3c5d;
}
.story p {
    color: #555;
    font-size: 17px;
    line-height: 1.7;
}

/* STATS */
.stats {
    display: grid;
    grid-template-columns: repeat(4,1fr);
    gap: 25px;
    margin: 70px 0;
}
.stat-box {
    background: #f1f5fb;
    border-radius: 18px;
    padding: 30px;
    text-align: center;
    transition: 0.3s;
}
.stat-box:hover {
    transform: translateY(-8px);
}
.stat-box h2 {
    font-size: 38px;
    color: #0b3c5d;
}
.stat-box span {
    color: #666;
    font-weight: 600;
}

/* TIMELINE */
.timeline {
    margin: 80px 0;
}
.timeline h2 {
    text-align: center;
    font-size: 34px;
    color: #0b3c5d;
    margin-bottom: 40px;
}
.timeline-box {
    background: #ffffff;
    border-left: 5px solid #1976d2;
    padding: 25px 30px;
    border-radius: 14px;
    margin-bottom: 22px;
    box-shadow: 0 10px 25px rgba(0,0,0,0.08);
}

/* TEAM */
.team {
    margin: 80px 0;
}
.team h2 {
    text-align: center;
    font-size: 34px;
    color: #0b3c5d;
    margin-bottom: 40px;
}
.team-grid {
    display: grid;
    grid-template-columns: repeat(3,1fr);
    gap: 30px;
}
.team-card {
    background: #fff;
    padding: 30px;
    border-radius: 18px;
    text-align: center;
    box-shadow: 0 12px 28px rgba(0,0,0,0.1);
    transition: 0.3s;
}
.team-card:hover {
    transform: translateY(-6px);
}
.team-card h3 {
    margin-top: 12px;
    color: #0b3c5d;
}
.team-card span {
    color: #777;
    font-size: 14px;
}

/* RESPONSIVE */
@media(max-width:900px) {
    .story, .stats, .team-grid {
        grid-template-columns: 1fr;
    }
}
</style>

<!-- HERO -->
<div class="about-hero">
    <h1>About Smart Courier Services</h1>
    <p>
        Delivering trust, speed, and reliability across India with technology-driven
        logistics solutions for modern businesses.
    </p>
</div>

<!-- STORY -->
<div class="story">
    <div>
        <h2>Who We Are</h2>
        <p>
            Smart Courier Services is a next-generation logistics platform built to
            simplify shipping for individuals, startups, and enterprises.
            We combine technology, speed, and service excellence to deliver parcels
            safely and on time.
        </p>
    </div>
    <div>
        <h2>Our Mission</h2>
        <p>
            To redefine courier services in India by offering transparent pricing,
            real-time tracking, and customer-first logistics solutions.
        </p>
    </div>
</div>

<!-- STATS -->
<div class="stats">
    <div class="stat-box">
        <h2>12+</h2>
        <span>Happy Clients</span>
    </div>
    <div class="stat-box">
        <h2>20+</h2>
        <span>Shipments Delivered</span>
    </div>
    <div class="stat-box">
        <h2>99%</h2>
        <span>On-Time Delivery</span>
    </div>
    <div class="stat-box">
        <h2>24×7</h2>
        <span>Customer Support</span>
    </div>
</div>

<!-- TIMELINE -->
<div class="timeline">
    <h2>Our Journey</h2>

    <div class="timeline-box">
        <strong>2019</strong> – Company founded with a vision to modernize courier services
    </div>
    <div class="timeline-box">
        <strong>2021</strong> – Expanded to Pan-India delivery network
    </div>
    <div class="timeline-box">
        <strong>2023</strong> – Introduced corporate logistics & API integrations
    </div>
    <div class="timeline-box">
        <strong>2025</strong> – Serving millions of shipments with AI-powered tracking
    </div>
</div>

<!-- TEAM -->
<div class="team">
    <h2>Leadership Team</h2>

    <div class="team-grid">
        <div class="team-card">
            <h3>Rajesh Sharma</h3>
            <span>Founder & CEO</span>
        </div>
        <div class="team-card">
            <h3>Anita Verma</h3>
            <span>Operations Head</span>
        </div>
        <div class="team-card">
            <h3>Vikas Patel</h3>
            <span>Technology Lead</span>
        </div>
    </div>
</div>

</asp:Content>

