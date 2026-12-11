<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="MContactUs.aspx.cs" Inherits="Online_Courier_Shipping.MContactUs" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>

/* HERO */
.contact-hero {
    background: linear-gradient(135deg,#0b3c5d,#1e88e5);
    color: #fff;
    padding: 80px 40px;
    border-radius: 22px;
    text-align: center;
    margin-bottom: 50px;
}
.contact-hero h1 {
    font-size: 44px;
    font-weight: 800;
}
.contact-hero p {
    font-size: 19px;
    max-width: 720px;
    margin: 15px auto 0;
}

/* FORM CARD */
.contact-card {
    max-width: 760px;
    margin: auto;
    background: #ffffff;
    padding: 40px;
    border-radius: 22px;
    box-shadow: 0 18px 40px rgba(0,0,0,0.15);
}

.form-group {
    margin-bottom: 22px;
}

.form-group label {
    font-weight: 700;
    margin-bottom: 6px;
    display: block;
    color: #0b3c5d;
}

.form-group input,
.form-group textarea {
    width: 100%;
    padding: 12px 14px;
    border-radius: 10px;
    border: 1px solid #ccc;
    font-size: 15px;
}

.val {
    color: red;
    font-size: 13px;
    margin-top: 4px;
    display: block;
}

.submit-btn {
    width: 100%;
    padding: 14px;
    background: linear-gradient(135deg,#1e88e5,#1565c0);
    border: none;
    border-radius: 12px;
    font-size: 18px;
    font-weight: 700;
    color: #fff;
    cursor: pointer;
}

.msg {
    text-align: center;
    font-weight: 700;
    margin-top: 18px;
    color: green;
}
</style>

<!-- HERO -->
<div class="contact-hero">
    <h1>Get in Touch</h1>
    <p>
        Have a question, feedback, or need help with shipping?
        Our logistics experts are ready to assist you.
    </p>
</div>

<!-- FORM -->
<div class="contact-card">

    <!-- NAME -->
    <div class="form-group">
        <label>Your Name</label>
        <asp:TextBox ID="txtName" runat="server"></asp:TextBox>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtName"
            ErrorMessage="Name is required"
            CssClass="val"
            Display="Dynamic" />
    </div>

    <!-- EMAIL -->
    <div class="form-group">
        <label>Email Address</label>
        <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtEmail"
            ErrorMessage="Email is required"
            CssClass="val"
            Display="Dynamic" />

        <asp:RegularExpressionValidator
            runat="server"
            ControlToValidate="txtEmail"
            ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
            ErrorMessage="Invalid email format"
            CssClass="val"
            Display="Dynamic" />
    </div>

    <!-- PHONE -->
    <div class="form-group">
        <label>Phone Number</label>
        <asp:TextBox ID="txtPhone" runat="server" MaxLength="10"></asp:TextBox>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtPhone"
            ErrorMessage="Phone number is required"
            CssClass="val"
            Display="Dynamic" />

        <asp:RegularExpressionValidator
            runat="server"
            ControlToValidate="txtPhone"
            ValidationExpression="^\d{10}$"
            ErrorMessage="Enter valid 10-digit number"
            CssClass="val"
            Display="Dynamic" />
    </div>

    <!-- MESSAGE -->
    <div class="form-group">
        <label>Your Message</label>
        <asp:TextBox ID="txtMessage" runat="server"
            TextMode="MultiLine" Rows="5"></asp:TextBox>

        <asp:RequiredFieldValidator
            runat="server"
            ControlToValidate="txtMessage"
            ErrorMessage="Message cannot be empty"
            CssClass="val"
            Display="Dynamic" />
    </div>

    <!-- BUTTON -->
    <asp:Button
        ID="btnSubmit"
        runat="server"
        Text="Send Message"
        CssClass="submit-btn"
        CausesValidation="true" />

    <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>

</div>

</asp:Content>

