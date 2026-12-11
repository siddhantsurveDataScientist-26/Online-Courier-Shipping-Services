<%@ Page Title="" Language="C#" MasterPageFile="~/Index.Master" AutoEventWireup="true" CodeBehind="Feedback.aspx.cs" Inherits="Online_Courier_Shipping.Feedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">


<style>
    body {
        background: #f4f7fb;
    }

    .feedback-wrapper {
        max-width: 850px;
        margin: 50px auto;
        background: white;
        border-radius: 18px;
        box-shadow: 0 20px 50px rgba(0,0,0,0.15);
        overflow: hidden;
        animation: slideUp 0.7s ease;
        font-family: 'Segoe UI', sans-serif;
    }

    @keyframes slideUp {
        from { opacity: 0; transform: translateY(30px); }
        to { opacity: 1; transform: translateY(0); }
    }

    .feedback-header {
        background: linear-gradient(135deg, #1e3c72, #2a5298);
        padding: 40px;
        color: white;
        text-align: center;
    }

    .feedback-header h1 {
        margin: 0;
        font-size: 34px;
        font-weight: 800;
    }

    .feedback-header p {
        margin-top: 10px;
        font-size: 16px;
        opacity: 0.9;
    }

    .feedback-body {
        padding: 40px;
    }

    .form-group {
        margin-bottom: 22px;
    }

    .form-group label {
        font-weight: 700;
        color: #1e3c72;
        display: block;
        margin-bottom: 6px;
    }

    .form-group input,
    .form-group textarea,
    .form-group select {
        width: 100%;
        padding: 12px 14px;
        font-size: 15px;
        border-radius: 10px;
        border: 1px solid #ccc;
        transition: 0.3s;
    }

    .form-group input:focus,
    .form-group textarea:focus,
    .form-group select:focus {
        border-color: #2a5298;
        box-shadow: 0 0 8px rgba(42,82,152,0.4);
        outline: none;
    }

    .rating-list {
        display: flex;
        justify-content: space-between;
        margin-top: 8px;
    }

    .rating-list label {
        font-weight: 600;
        color: #444;
    }

    .submit-btn {
        width: 100%;
        padding: 15px;
        font-size: 18px;
        font-weight: 700;
        border-radius: 14px;
        border: none;
        cursor: pointer;
        color: white;
        background: linear-gradient(135deg, #ff512f, #dd2476);
        transition: 0.3s;
    }

    .submit-btn:hover {
        transform: translateY(-3px);
        box-shadow: 0 15px 30px rgba(221,36,118,0.5);
    }

    .val {
        color: red;
        font-size: 13px;
        margin-top: 4px;
        display: block;
    }

    .success-msg {
        text-align: center;
        font-weight: 700;
        color: green;
        margin-top: 20px;
    }
</style>

<div class="feedback-wrapper">

    <!-- HEADER -->
    <div class="feedback-header">
        <h1>We Value Your Feedback</h1>
        <p>Your opinion helps us improve our courier & delivery services</p>
    </div>

    <!-- BODY -->
    <div class="feedback-body">

        <!-- NAME -->
        <div class="form-group">
            <label>Full Name</label>
            <asp:TextBox ID="txtName" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtName"
                ErrorMessage="Name is required"
                CssClass="val" />
        </div>

        <!-- EMAIL -->
        <div class="form-group">
            <label>Email Address</label>
            <asp:TextBox ID="txtEmail" runat="server"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Email is required"
                CssClass="val" />
            <asp:RegularExpressionValidator runat="server"
                ControlToValidate="txtEmail"
                ErrorMessage="Invalid email format"
                CssClass="val"
                ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" />
        </div>

        <!-- PHONE -->
        <div class="form-group">
            <label>Phone Number</label>
            <asp:TextBox ID="txtPhone" runat="server" MaxLength="10"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtPhone"
                ErrorMessage="Phone number required"
                CssClass="val" />
            <asp:RegularExpressionValidator runat="server"
                ControlToValidate="txtPhone"
                ErrorMessage="Enter 10 digit number"
                CssClass="val"
                ValidationExpression="^\d{10}$" />
        </div>

        <!-- CATEGORY -->
        <div class="form-group">
            <label>Feedback Category</label>
            <asp:DropDownList ID="ddlCategory" runat="server">
                <asp:ListItem Value="">-- Select --</asp:ListItem>
                <asp:ListItem>Delivery Speed</asp:ListItem>
                <asp:ListItem>Courier Behavior</asp:ListItem>
                <asp:ListItem>Customer Support</asp:ListItem>
                <asp:ListItem>Website Experience</asp:ListItem>
            </asp:DropDownList>
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="ddlCategory"
                InitialValue=""
                ErrorMessage="Select feedback category"
                CssClass="val" />
        </div>

        <!-- RATING -->
        <div class="form-group">
            <label>Overall Rating</label>
            <asp:RadioButtonList ID="rblRating" runat="server" CssClass="rating-list" RepeatDirection="Horizontal">
                <asp:ListItem Value="1">★</asp:ListItem>
                <asp:ListItem Value="2">★★</asp:ListItem>
                <asp:ListItem Value="3">★★★</asp:ListItem>
                <asp:ListItem Value="4">★★★★</asp:ListItem>
                <asp:ListItem Value="5">★★★★★</asp:ListItem>
            </asp:RadioButtonList>
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="rblRating"
                ErrorMessage="Please select rating"
                CssClass="val" />
        </div>

        <!-- MESSAGE -->
        <div class="form-group">
            <label>Your Feedback</label>
            <asp:TextBox ID="txtMessage" runat="server"
                TextMode="MultiLine" Rows="4"></asp:TextBox>
            <asp:RequiredFieldValidator runat="server"
                ControlToValidate="txtMessage"
                ErrorMessage="Feedback message required"
                CssClass="val" />
        </div>

        <!-- SUBMIT -->
        <asp:Button ID="btnSubmit" runat="server"
            Text="Submit Feedback"
            CssClass="submit-btn"
            OnClick="btnSubmit_Click" />

        <asp:Label ID="lblMsg" runat="server" CssClass="success-msg"></asp:Label>

    </div>
</div>

</asp:Content>
