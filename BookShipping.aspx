<%@ Page Title="Book Your Shipping" Language="C#"MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="BookShipping.aspx.cs" Inherits="Online_Courier_Shipping.BookShipping"  %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
    body {
        background: linear-gradient(135deg, #141e30, #243b55);
        font-family: 'Segoe UI', sans-serif;
    }
    .wizard-container {
        background: #fff;
        max-width: 1150px;
        margin: 40px auto;
        padding: 30px;
        border-radius: 16px;
        box-shadow: 0 20px 50px rgba(0,0,0,.3);
    }
    .step-bar {
        display: flex;
        justify-content: space-between;
        margin-bottom: 40px;
        position: relative;
    }
    .step-bar::before {
        content: "";
        position: absolute;
        top: 50%;
        width: 100%;
        height: 4px;
        background: #dcdcdc;
    }
    .step-circle {
        width: 46px;
        height: 46px;
        border-radius: 50%;
        background: #dcdcdc;
        display: flex;
        align-items: center;
        justify-content: center;
        font-weight: bold;
        z-index: 1;
    }
    .step-circle.active {
        background: linear-gradient(135deg,#ff416c,#ff4b2b);
        color: #fff;
    }
    .form-step { display:none; }
    .form-step.active { display:block; }
    .row { display:flex; gap:20px; margin-bottom:20px; }
    .col { flex:1; }
    label { font-weight:600; margin-top:12px; display:block; }
    input, textarea {
        width:100%;
        padding:10px;
        border-radius:8px;
        border:1px solid #ccc;
    }
    textarea { height:70px; resize:none; }
    .btn-area { text-align:right; margin-top:25px; }
    .btn {
        background: linear-gradient(135deg,#ff416c,#ff4b2b);
        color:#fff;
        border:none;
        padding:12px 26px;
        border-radius:25px;
        cursor:pointer;
        margin-left:10px;
    }
    .summary-box {
        background:#f6f8fc;
        padding:20px;
        border-radius:10px;
        margin-bottom:15px;
    }
    .error { color:red; font-size:12px; display:block; }
    /* ================= PAYMENT DROPDOWN ================= */

.payment-select {
    width: 100%;
    padding: 12px 42px 12px 14px;
    border-radius: 12px;
    border: 2px solid #ddd;
    font-size: 15px;
    background-color: #fff;
    cursor: pointer;

    appearance: none;
    -webkit-appearance: none;
    -moz-appearance: none;

    background-image:
        linear-gradient(45deg, transparent 50%, #ff416c 50%),
        linear-gradient(135deg, #ff416c 50%, transparent 50%),
        linear-gradient(to right, #ddd, #ddd);
    background-position:
        calc(100% - 22px) calc(1em + 2px),
        calc(100% - 17px) calc(1em + 2px),
        calc(100% - 2.8em) 0.5em;
    background-size:
        6px 6px,
        6px 6px,
        1px 1.6em;
    background-repeat: no-repeat;

    transition: all 0.3s ease;
}

.payment-select:focus {
    border-color: #ff416c;
    box-shadow: 0 0 0 3px rgba(255, 65, 108, 0.25);
    outline: none;
}

.payment-note {
    background: #f6f8fc;
    padding: 12px 16px;
    border-radius: 10px;
    margin-bottom: 20px;
    font-size: 14px;
}

</style>

<script>
    let step = 1;

    function showStep(s) {
        document.querySelectorAll('.form-step').forEach(x => x.classList.remove('active'));
        document.getElementById('step' + s).classList.add('active');
        document.querySelectorAll('.step-circle').forEach((c, i) =>
            c.classList.toggle('active', i < s));
        step = s;
        if (s === 4) fillSummary();
    }
    window.onload = function () {
        var s = document.getElementById('<%= hfStep.ClientID %>').value;
        showStep(parseInt(s));
    };

    function nextStep(group) {
        if (Page_ClientValidate(group)) showStep(step + 1);
    }
    function prevStep() {
        showStep(step - 1);
    }

    function fillSummary()
    {
            document.getElementById("sName").innerText =
            document.getElementById("<%= txtSenderName.ClientID %>").value;
            document.getElementById("sAddr").innerText =
            document.getElementById("<%= txtSenderAddress.ClientID %>").value;
            document.getElementById("sPhone").innerText =
            document.getElementById("<%= txtSenderPhone.ClientID %>").value;
            document.getElementById("sEmail").innerText =
            document.getElementById("<%= txtSenderEmail.ClientID %>").value;
            document.getElementById("rName").innerText =
            document.getElementById("<%= txtReceiverName.ClientID %>").value;
            document.getElementById("rAddr").innerText =
            document.getElementById("<%= txtReceiverAddress.ClientID %>").value;
            document.getElementById("rPhone").innerText =
            document.getElementById("<%= txtReceiverPhone.ClientID %>").value;
            document.getElementById("rEmail").innerText =
            document.getElementById("<%= txtReceiverEmail.ClientID %>").value;
            document.getElementById("pWeight").innerText =
            document.getElementById("<%= txtWeight.ClientID %>").value + " Kg";
        document.getElementById("pHeight").innerText =
            document.getElementById("<%= txtHeight.ClientID %>").value + " cm";

        document.getElementById("pLength").innerText =
            document.getElementById("<%= txtLength.ClientID %>").value + " cm";

        document.getElementById("pBreadth").innerText =
            document.getElementById("<%= txtBreadth.ClientID %>").value + " cm";

    // Parcel Information
    document.getElementById("pParcelValue").innerText =
        "₹ " + document.getElementById("<%= txtValue.ClientID %>").value;

    document.getElementById("pContent").innerText =
        document.getElementById("<%= txtContent.ClientID %>").value;

    document.getElementById("pDistance").innerText =
        document.getElementById("<%= txtDistance.ClientID %>").value + " Km";
    };

</script>

<div class="wizard-container">

<div class="step-bar">
    <div class="step-circle">1</div>
    <div class="step-circle">2</div>
    <div class="step-circle">3</div>
    <div class="step-circle">4</div>
    <div class="step-circle">5</div>
</div>

<!-- STEP 1 -->
<div class="form-step" id="step1">
<h2>1. Sender & Receiver Details</h2>

<div class="row">
<div class="col">
<label>Sender Name</label>
<asp:TextBox ID="txtSenderName" runat="server" ReadOnly="true" />
<asp:RequiredFieldValidator ControlToValidate="txtSenderName" ValidationGroup="s1" CssClass="error" ErrorMessage="Required" runat="server"/>

<label>Address</label>
<asp:TextBox ID="txtSenderAddress" TextMode="MultiLine" runat="server" ReadOnly="true" />
<asp:RequiredFieldValidator ControlToValidate="txtSenderAddress" ValidationGroup="s1" CssClass="error" ErrorMessage="Required" runat="server"/>

<label>Phone</label>
<asp:TextBox ID="txtSenderPhone" runat="server" ReadOnly="true" />
<asp:RegularExpressionValidator ControlToValidate="txtSenderPhone"
 ValidationExpression="^[6-9]\d{9}$" ValidationGroup="s1"
 CssClass="error" ErrorMessage="Invalid phone" runat="server"/>

<label>Email</label>
<asp:TextBox ID="txtSenderEmail" runat="server" ReadOnly="true" />
<asp:RegularExpressionValidator ControlToValidate="txtSenderEmail"
 ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
 ValidationGroup="s1" CssClass="error" ErrorMessage="Invalid email" runat="server"/>
</div>

<div class="col">
<label>Receiver Name</label>
<asp:TextBox ID="txtReceiverName" runat="server" />
<asp:RequiredFieldValidator ControlToValidate="txtReceiverName" ValidationGroup="s1" CssClass="error" ErrorMessage="Required" runat="server"/>

<label>Address</label>
<asp:TextBox ID="txtReceiverAddress" TextMode="MultiLine" runat="server" />
<asp:RequiredFieldValidator ControlToValidate="txtReceiverAddress" ValidationGroup="s1" CssClass="error" ErrorMessage="Required" runat="server"/>

<label>Phone</label>
<asp:TextBox ID="txtReceiverPhone" runat="server" />
<asp:RegularExpressionValidator ControlToValidate="txtReceiverPhone"
 ValidationExpression="^[6-9]\d{9}$" ValidationGroup="s1"
 CssClass="error" ErrorMessage="Invalid phone" runat="server"/>


<label>Email</label>
<asp:TextBox ID="txtReceiverEmail" runat="server" />
<asp:RegularExpressionValidator ControlToValidate="txtReceiverEmail"
 ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
 ValidationGroup="s1" CssClass="error" ErrorMessage="Invalid email" runat="server"/>
</div>
</div>

<div class="btn-area">
<button type="button" class="btn" onclick="nextStep('s1')">Next</button>
</div>
</div>

<!-- STEP 2 -->
<div class="form-step" id="step2">
<h2>2. Parcel Size</h2>

<div class="row">
<div class="col">
<label>Weight (kg)</label>
<asp:TextBox ID="txtWeight" runat="server" />
<asp:RangeValidator ControlToValidate="txtWeight" MinimumValue="0.1" MaximumValue="500"
 Type="Double" ValidationGroup="s2" CssClass="error" ErrorMessage="Invalid weight" runat="server"/>
</div>

<div class="col">
<label>Height (cm)</label>
<asp:TextBox ID="txtHeight" runat="server" />
<asp:RequiredFieldValidator ControlToValidate="txtHeight" ValidationGroup="s2" CssClass="error" ErrorMessage="Required" runat="server"/>
</div>

<div class="col">
<label>Length (cm)</label>
<asp:TextBox ID="txtLength" runat="server" />
<asp:RequiredFieldValidator ControlToValidate="txtLength" ValidationGroup="s2" CssClass="error" ErrorMessage="Required" runat="server"/>
</div>

<div class="col">
<label>Breadth (cm)</label>
<asp:TextBox ID="txtBreadth" runat="server" />
<asp:RequiredFieldValidator ControlToValidate="txtBreadth" ValidationGroup="s2" CssClass="error" ErrorMessage="Required" runat="server"/>
</div>
</div>

<div class="btn-area">
<button type="button" class="btn" onclick="prevStep()">Back</button>
<button type="button" class="btn" onclick="nextStep('s2')">Next</button>
</div>
</div>

<!-- STEP 3 -->
<div class="form-step" id="step3">
<h2>3. Parcel Information</h2>

<div class="row">
<div class="col">
<label>Parcel Value (₹)</label>
<asp:TextBox ID="txtValue" runat="server" />
<asp:RangeValidator ControlToValidate="txtValue" MinimumValue="1" MaximumValue="1000000"
 Type="Integer" ValidationGroup="s3" CssClass="error" ErrorMessage="Invalid amount" runat="server"/>
</div>

<div class="col">
<label>Content</label>
<asp:TextBox ID="txtContent" runat="server" />
<asp:RequiredFieldValidator ControlToValidate="txtContent" ValidationGroup="s3" CssClass="error" ErrorMessage="Required" runat="server"/>
</div>

<div class="col">
<label>Distance (km)</label>
<asp:TextBox ID="txtDistance" runat="server" />
<asp:RequiredFieldValidator ControlToValidate="txtDistance" ValidationGroup="s3" CssClass="error" ErrorMessage="Required" runat="server"/>
</div>
</div>

<div class="btn-area">
<button type="button" class="btn" onclick="prevStep()">Back</button>
<button type="button" class="btn" onclick="nextStep('s3')">Next</button>
</div>
</div>

<!-- STEP 4 -->
<div class="form-step" id="step4">
<h2>4. Confirm Booking</h2>

<div class="summary-box">
<h4>Sender (From)</h4>
<p><b>Name:</b> <span id="sName"></span></p>
<p><b>Address:</b> <span id="sAddr"></span></p>
<p><b>Phone:</b> <span id="sPhone"></span></p>
<p><b>Email:</b> <span id="sEmail"></span></p>
</div>

<div class="summary-box">
<h4>Receiver (To)</h4>
<p><b>Name:</b> <span id="rName"></span></p>
<p><b>Address:</b> <span id="rAddr"></span></p>
<p><b>Phone:</b> <span id="rPhone"></span></p>
<p><b>Email:</b> <span id="rEmail"></span></p>
</div>

<div class="summary-box">
<h4>Parcel Details</h4>
<p><b>Weight (Kg):</b> <span id="pWeight"></span></p>
<p><b>Height (cm):</b> <span id="pHeight"></span></p>
<p><b>Length (cm):</b> <span id="pLength"></span></p>
<p><b>Breadth (cm):</b> <span id="pBreadth"></span></p>
</div>

<div class="summary-box">
<h4>Parcel Information</h4>
<p><b>Parcel Value (₹):</b> <span id="pParcelValue"></span></p>
<p><b>Content:</b> <span id="pContent"></span></p>
<p><b>Distance (km):</b> <span id="pDistance"></span></p>
</div>


<div class="btn-area">
<button type="button" class="btn" onclick="prevStep()">Back</button>
<asp:Button
    ID="btnProceedPayment"
    runat="server"
    Text="Proceed to Payment"
    CssClass="btn"
    ValidationGroup="s3"
    OnClick="btnConfirmBooking_Click"
    UseSubmitBehavior="false" />

</div>
</div>

<!-- STEP 5 -->
<div class="form-step" id="step5">
<h2>5. Payment</h2>

<div class="payment-note">
✔ Only UPI Payment is available<br />
✔ Google Pay, PhonePe, Paytm Supported
</div>

<div class="row">
<div class="col">
<label>Amount (₹)</label>
<asp:TextBox ID="txtAmount" runat="server" ReadOnly="true" />
</div>

<div class="col">
<label>Payment Method</label>
<asp:DropDownList 
    ID="ddlPaymentMethod" 
    runat="server"
    CssClass="payment-select">
    <asp:ListItem>UPI Payment</asp:ListItem>
</asp:DropDownList>

</div>
</div>

<div class="row">
<div class="col">
<label>UPI ID</label>
<asp:TextBox ID="txtUpiId" runat="server" />
<asp:RequiredFieldValidator ControlToValidate="txtUpiId" ValidationGroup="s5"
 CssClass="error" ErrorMessage="UPI ID required" runat="server"/>
</div>
</div>

<div class="btn-area">
<<asp:Button 
    ID="btnPayNow"
    runat="server"
    Text="Confirm Booking"
    CssClass="btn"
    ValidationGroup="s5"
    OnClick="btnPayNow_Click" />

</div>
</div>

</div>
    <asp:HiddenField ID="hfStep" runat="server" Value="1" />
</asp:Content>
