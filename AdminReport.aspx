<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminReport.aspx.cs" Inherits="Online_Courier_Shipping.AdminReport" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
  
<style>

body{
background:#f2f5f9;
font-family:'Segoe UI';
}

.report-wrapper{
width:95%;
margin:auto;
}

/* DASHBOARD METERS */

.dashboard-meters{
display:flex;
gap:20px;
margin-bottom:20px;
flex-wrap:wrap;
}

.meter-card{
flex:1;
min-width:220px;
background:linear-gradient(135deg,#1b4f72,#2e86c1);
color:white;
padding:20px;
border-radius:12px;
box-shadow:0 4px 15px rgba(0,0,0,0.2);
transition:0.3s;
}

.meter-card:hover{
transform:translateY(-5px);
}

.meter-title{
font-size:14px;
opacity:0.9;
}

.meter-value{
font-size:30px;
font-weight:bold;
margin-top:5px;
}

.meter-icon{
font-size:30px;
float:right;
}

/* REPORT BOX */

.report-box{
background:white;
padding:25px;
border-radius:12px;
box-shadow:0 6px 18px rgba(0,0,0,0.1);
}

/* HEADER */

.company-header{
display:flex;
flex-wrap:wrap;
justify-content:space-between;
align-items:center;
border-bottom:3px solid #1b4f72;
padding-bottom:10px;
}

.company-name{
font-size:26px;
font-weight:700;
color:#1b4f72;
}

.company-info{
text-align:right;
font-size:14px;
}

.report-title{
text-align:center;
font-size:24px;
font-weight:600;
margin-top:15px;
}

/* FILTER */

.filter-box{
margin-top:20px;
padding:15px;
background:#eef3f8;
border-radius:8px;
}

.filter-box label{
font-weight:600;
}

.filter-box input,
.filter-box select{
padding:6px;
border-radius:5px;
border:1px solid #ccc;
}

.btn-search{
background:#1b4f72;
color:white;
border:none;
padding:7px 14px;
border-radius:5px;
}

/* TABLE */

.report-table{
width:100%;
margin-top:20px;
border-collapse:collapse;
}

.report-table th{
background:#1b4f72;
color:white;
padding:10px;
}

.report-table td{
padding:8px;
border-bottom:1px solid #ddd;
}

.report-table tr:hover{
background:#f1f1f1;
}

/* SUMMARY */

.summary-box{
margin-top:15px;
font-size:16px;
font-weight:600;
}

/* FOOTER */

.report-footer{
margin-top:25px;
border-top:2px solid #ccc;
padding-top:10px;
text-align:center;
font-size:14px;
}

/* PRINT BUTTON */

.print-btn{
margin-top:15px;
padding:8px 15px;
background:#27ae60;
color:white;
border:none;
border-radius:5px;
}

/* PRINT SETTINGS */

@media print{

body *{
visibility:hidden;
}

#printReport,
#printReport *{
visibility:visible;
}

#printReport{
position:relative;
width:100%;
margin:0;
padding:20px;
box-shadow:none;
}

.no-print{
display:none;
}

}
/* TARGET SPEED METERS */

.target-meters{
display:flex;
justify-content:center;
gap:30px;
flex-wrap:wrap;
margin-bottom:25px;
}

.speed-meter{
width:260px;
background:white;
border-radius:12px;
padding:20px;
text-align:center;
box-shadow:0 6px 18px rgba(0,0,0,0.15);
}

.speed-meter:hover{
transform:translateY(-5px);
transition:.3s;
}

.meter-title{
font-size:17px;
font-weight:600;
margin-bottom:15px;
color:#1b4f72;
}

.gauge{
width:220px;
height:110px;
margin:auto;
position:relative;
overflow:hidden;
}

.gauge-body{
width:220px;
height:220px;
border-radius:50%;
background:#e6e6e6;
position:absolute;
top:-110px;
}

.gauge-fill{
width:220px;
height:220px;
border-radius:50%;
position:absolute;
top:-110px;
background:conic-gradient(#27ae60 0deg,#e6e6e6 0deg);
transition:all 1.5s ease;
}

.gauge-cover{
width:170px;
height:170px;
background:white;
border-radius:50%;
position:absolute;
top:-85px;
left:25px;
}

.gauge-value{
position:absolute;
top:-8px;
width:100%;
font-size:24px;
font-weight:bold;
color:#1b4f72;
}

.target-text{
margin-top:20px;
font-size:13px;
color:#666;
}
/* Dashboard card title fix */

.dashboard-meters .meter-title{
color:white;
font-size:14px;
opacity:0.95;
}
</style>


<div class="report-wrapper">
<div class="target-meters no-print">

<!-- BOOKING TARGET -->

<div class="speed-meter">

<div class="meter-title">Booking Target</div>

<div class="gauge">

<div class="gauge-body"></div>

<div class="gauge-fill" id="bookingGauge"></div>

<div class="gauge-cover"></div>

<div class="gauge-value">
<asp:Label ID="lblBookingCount2" runat="server"></asp:Label>
</div>

</div>

<div class="target-text">
Target : 150 Bookings
</div>

</div>


<!-- USER TARGET -->

<div class="speed-meter">

<div class="meter-title">User Target</div>

<div class="gauge">

<div class="gauge-body"></div>

<div class="gauge-fill" id="userGauge"></div>

<div class="gauge-cover"></div>

<div class="gauge-value">
<asp:Label ID="lblUserCount2" runat="server"></asp:Label>
</div>

</div>

<div class="target-text">
Target : 100 Users
</div>

</div>

</div>

<!-- DASHBOARD METERS -->

<div class="dashboard-meters no-print">

<div class="meter-card">
<div class="meter-icon">📦</div>
<div class="meter-title">Total Bookings</div>
<div class="meter-value">
<asp:Label ID="lblBookingCount" runat="server"></asp:Label>
</div>
</div>

<div class="meter-card">
<div class="meter-icon">👤</div>
<div class="meter-title">Total Users</div>
<div class="meter-value">
<asp:Label ID="lblUserCount" runat="server"></asp:Label>
</div>
</div>

<div class="meter-card">
<div class="meter-icon">🔁</div>
<div class="meter-title">Rescheduled Parcels</div>
<div class="meter-value">
<asp:Label ID="lblRescheduleCount" runat="server"></asp:Label>
</div>
</div>

<div class="meter-card">
<div class="meter-icon">❌</div>
<div class="meter-title">Cancelled Bookings</div>
<div class="meter-value">
<asp:Label ID="lblCancelCount" runat="server"></asp:Label>
</div>
</div>

</div>


<!-- REPORT AREA -->

<div id="printReport" class="report-box">

<div class="company-header">

<div>
<div class="company-name">Online Courier Shipping</div>
<div>Mumbai, Maharashtra</div>
</div>

<div class="company-info">
Phone: +91 XXXXXXXX <br />
Email: support@courier.com
</div>

</div>

<div class="report-title">
Parcel Booking Report
</div>

<div class="filter-box no-print">

<label>From:</label>
<asp:TextBox ID="txtFrom" runat="server" TextMode="Date"></asp:TextBox>

&nbsp;&nbsp;

<label>To:</label>
<asp:TextBox ID="txtTo" runat="server" TextMode="Date"></asp:TextBox>

&nbsp;&nbsp;

<label>Status:</label>

<asp:DropDownList ID="ddlStatus" runat="server">
<asp:ListItem Value="">All</asp:ListItem>
<asp:ListItem>Pending</asp:ListItem>
<asp:ListItem>Shipped</asp:ListItem>
<asp:ListItem>Delivered</asp:ListItem>
</asp:DropDownList>

&nbsp;&nbsp;

<asp:Button ID="btnFilter" runat="server" Text="Search" CssClass="btn-search" OnClick="btnFilter_Click"/>

</div>


<asp:GridView ID="GridView1" runat="server"
CssClass="report-table"
AutoGenerateColumns="False">

<Columns>

<asp:BoundField DataField="BookingID" HeaderText="Booking ID" />
<asp:BoundField DataField="SenderName" HeaderText="Sender" />
<asp:BoundField DataField="ReceiverName" HeaderText="Receiver" />
<asp:BoundField DataField="Weight" HeaderText="Weight (kg)" />
<asp:BoundField DataField="Distance" HeaderText="Distance (km)" />
<asp:BoundField DataField="ParcelValue" HeaderText="Parcel Value" />
<asp:BoundField DataField="OrderStatus" HeaderText="Status" />
<asp:BoundField DataField="BookingDate" HeaderText="Booking Date" DataFormatString="{0:dd-MM-yyyy}" />

</Columns>

</asp:GridView>


<div class="summary-box">
Total Bookings :
<asp:Label ID="lblTotal" runat="server"></asp:Label>
</div>


<div class="report-footer">

Generated On :
<asp:Label ID="lblDate" runat="server"></asp:Label>

<br/>

Online Courier Shipping Management System

</div>

</div>


<div style="text-align:center" class="no-print">
<button class="print-btn" onclick="window.print()">Print Report</button>
</div>

</div>
 <script>

     function setGauge(id, value, target) {

         var percent = value / target;

         if (percent > 1) {
             percent = 1;
         }

         var degree = percent * 180;

         document.getElementById(id).style.background =
             "conic-gradient(#27ae60 " + degree + "deg, #e6e6e6 0deg)";
     }

     window.addEventListener("load", function () {

         var booking = <%= lblBookingCount.Text == "" ? "0" : lblBookingCount.Text %>;
    var users = <%= lblUserCount.Text == "" ? "0" : lblUserCount.Text %>;

    setGauge("bookingGauge", booking, 150);
    setGauge("userGauge", users, 100);

});

 </script>

</asp:Content>