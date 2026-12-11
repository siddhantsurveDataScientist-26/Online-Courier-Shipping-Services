<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="MTermsAndConditions.aspx.cs" Inherits="Online_Courier_Shipping.MTermsAndConditions" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>
/* ===== CONTAINER ===== */
.tc-container {
    max-width: 900px;
    margin: 60px auto;
    background: #f8f9fa;
    border-radius: 16px;
    padding: 40px 50px;
    box-shadow: 0 12px 30px rgba(0,0,0,0.12);
    font-family: "Segoe UI", Arial, sans-serif;
    color: #333;
    line-height: 1.8;
    transition: all 0.3s ease;
}

.tc-container:hover {
    transform: translateY(-4px);
}

/* ===== TITLE ===== */
.tc-title {
    text-align: center;
    font-size: 36px;
    font-weight: 800;
    color: #1565c0;
    margin-bottom: 30px;
    letter-spacing: 1px;
    position: relative;
}

.tc-title::after {
    content: "";
    display: block;
    width: 80px;
    height: 4px;
    background: linear-gradient(90deg,#ff512f,#dd2476);
    margin: 12px auto 0;
    border-radius: 4px;
}

/* ===== INTRO ===== */
.tc-intro {
    font-size: 17px;
    margin-bottom: 30px;
    text-align: justify;
}

/* ===== COLLAPSIBLE SECTIONS ===== */
.tc-section {
    background: #fff;
    border-radius: 12px;
    margin-bottom: 20px;
    overflow: hidden;
    box-shadow: 0 6px 20px rgba(0,0,0,0.08);
    transition: 0.3s;
}

.tc-section-header {
    padding: 18px 22px;
    font-size: 18px;
    font-weight: 600;
    color: #1565c0;
    cursor: pointer;
    display: flex;
    justify-content: space-between;
    align-items: center;
    background: #e3f2fd;
    transition: 0.3s;
}

.tc-section-header:hover {
    background: #d0e3fb;
}

.tc-section-header span {
    font-size: 22px;
    font-weight: 700;
    transition: transform 0.3s;
}

.tc-section-content {
    padding: 15px 25px;
    display: none;
    background: #fff;
}

.tc-section-content ul {
    margin-left: 20px;
}

.tc-section-content li {
    padding: 6px 0;
    font-size: 15px;
}

.tc-section-content p {
    font-size: 16px;
    margin-bottom: 10px;
}

/* ===== RESPONSIVE ===== */
@media(max-width: 768px) {
    .tc-container { padding: 30px 20px; }
    .tc-section-header { font-size: 16px; }
}
</style>

<div class="tc-container">

    <div class="tc-title">Terms & Conditions</div>

    <p class="tc-intro">
        These Terms & Conditions apply to all courier bookings made through our online platform.
        By booking a shipment with us, you agree to abide by all the terms listed below.
    </p>

    <div class="tc-section">
        <div class="tc-section-header">
            1. Booking & Verification
            <span>+</span>
        </div>
        <div class="tc-section-content">
            <ul>
                <li>All courier orders are subject to verification of sender and receiver details.</li>
                <li>Incomplete or incorrect information may cause delays or cancellation.</li>
                <li>The service is available only within India.</li>
            </ul>
        </div>
    </div>

    <div class="tc-section">
        <div class="tc-section-header">
            2. Parcel Restrictions
            <span>+</span>
        </div>
        <div class="tc-section-content">
            <ul>
                <li>Parcels must not contain illegal, hazardous, or prohibited items.</li>
                <li>Oversized or overweight shipments may be subject to extra charges.</li>
                <li>Extra distance may incur additional delivery cost.</li>
            </ul>
        </div>
    </div>

    <div class="tc-section">
        <div class="tc-section-header">
            3. Packaging Responsibility
            <span>+</span>
        </div>
        <div class="tc-section-content">
            <ul>
                <li>Customers are responsible for securely packaging their items.</li>
                <li>We are not liable for damage caused due to improper packaging.</li>
            </ul>
        </div>
    </div>

    <div class="tc-section">
        <div class="tc-section-header">
            4. Delivery Timeline
            <span>+</span>
        </div>
        <div class="tc-section-content">
            <ul>
                <li>Delivery times may vary depending on destination and logistics conditions.</li>
                <li>Unforeseen delays such as weather or transport disruptions are not guaranteed.</li>
            </ul>
        </div>
    </div>

    <div class="tc-section">
        <div class="tc-section-header">
            5. Cancellation & Refunds
            <span>+</span>
        </div>
        <div class="tc-section-content">
            <ul>
                <li>Bookings can be cancelled before parcel processing begins.</li>
                <li>Refunds will be issued only for valid cancellation requests.</li>
            </ul>
        </div>
    </div>

    <div class="tc-section">
        <div class="tc-section-header">
            6. Address Accuracy
            <span>+</span>
        </div>
        <div class="tc-section-content">
            <ul>
                <li>The sender must provide accurate delivery address and contact number.</li>
                <li>We are not responsible for parcels delivered to incorrect addresses provided by customers.</li>
            </ul>
        </div>
    </div>

    <div class="tc-section">
        <div class="tc-section-header">
            7. Tracking
            <span>+</span>
        </div>
        <div class="tc-section-content">
            <ul>
                <li>Tracking is available via customer support, SMS, and email.</li>
                <li>Tracking services are accessible 24/7.*</li>
            </ul>
        </div>
    </div>

    <div class="tc-section">
        <div class="tc-section-header">
            8. Acceptance of Terms
            <span>+</span>
        </div>
        <div class="tc-section-content">
            <ul>
                <li>By using our service, you confirm that you have read and agreed to all the terms listed above.</li>
            </ul>
        </div>
    </div>

</div>

<script>
// ===== COLLAPSIBLE SECTIONS =====
document.querySelectorAll('.tc-section-header').forEach(header => {
    header.addEventListener('click', () => {
        const content = header.nextElementSibling;
        const icon = header.querySelector('span');

        if (content.style.display === "block") {
            content.style.display = "none";
            icon.textContent = "+";
        } else {
            content.style.display = "block";
            icon.textContent = "-";
        }
    });
});
</script>

</asp:Content>

