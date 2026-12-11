<%@ Page Title="" Language="C#" MasterPageFile="~/UserDashboard.Master" AutoEventWireup="true" CodeBehind="MyProfile.aspx.cs" Inherits="Online_Courier_Shipping.MyProfile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
/* ===== ROOT ===== */
* {
    box-sizing: border-box;
    font-family: 'Segoe UI', sans-serif;
}

/* ===== PROFILE CARD ===== */
.profile-card {
    max-width: 900px;
    margin: 40px auto;
    background: #ffffff;
    padding: 40px;
    border-radius: 14px;
    box-shadow: 0 20px 40px rgba(0,0,0,.12);
    animation: fadeIn 0.6s ease-in-out;
}

@keyframes fadeIn {
    from { opacity: 0; transform: translateY(15px); }
    to { opacity: 1; transform: translateY(0); }
}

/* ===== TITLE ===== */
.profile-title {
    font-size: 28px;
    font-weight: 700;
    margin-bottom: 30px;
    color: #0b3c5d;
    border-bottom: 3px solid #0b3c5d;
    display: inline-block;
    padding-bottom: 6px;
}

/* ===== MESSAGE ===== */
.msg {
    margin-top: 20px;
    font-weight: 600;
    font-size: 14px;
    text-align: center;
}

/* ===== VALIDATION ===== */
.validation-summary {
    margin-bottom: 15px;
    padding: 12px;
    border-radius: 8px;
    background: #fdecea;
    color: #b00020;
    font-size: 14px;
    font-weight: 600;
}

.field-error {
    color: #b00020;
    font-size: 13px;
    display: block;
    margin-top: 4px;
}

/* ===== GRID ===== */
.profile-grid {
    display: grid;
    grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
    gap: 22px;
}

/* ===== FIELD ===== */
.field label {
    font-weight: 600;
    color: #333;
    font-size: 14px;
}

.field span {
    display: block;
    margin-top: 8px;
    padding: 12px;
    background: #f4f6f9;
    border-radius: 8px;
    font-size: 14px;
    color: #222;
    box-shadow: inset 0 0 0 1px #e2e6ea;
}

/* ===== SECTION ===== */
.section {
    margin-top: 45px;
    padding-top: 25px;
    border-top: 2px dashed #e0e0e0;
}

.section h3 {
    color: #0b3c5d;
    margin-bottom: 20px;
    font-size: 20px;
}

/* ===== PASSWORD INPUTS ===== */
.section input[type="password"] {
    width: 100%;
    padding: 12px 14px;
    background: #f4f6f9;
    border: 1px solid #d6dbe1;
    border-radius: 8px;
    font-size: 14px;
}

/* ===== BUTTON ===== */
.btn {
    margin-top: 10px;
    padding: 13px 28px;
    border: none;
    border-radius: 8px;
    background: linear-gradient(135deg, #0b3c5d, #145c8c);
    color: #fff;
    font-weight: 600;
    font-size: 15px;
    cursor: pointer;
}
</style>

<div class="profile-card">

    <div class="profile-title">My Profile</div>

    <!-- USER DETAILS -->
    <div class="profile-grid">
        <div class="field">
            <label>Name</label>
            <span><asp:Label ID="lblName" runat="server" /></span>
        </div>

        <div class="field">
            <label>Email</label>
            <span><asp:Label ID="lblEmail" runat="server" /></span>
        </div>

        <div class="field">
            <label>Date of Birth</label>
            <span><asp:Label ID="lblDOB" runat="server" /></span>
        </div>

        <div class="field">
            <label>Phone</label>
            <span><asp:Label ID="lblPhone" runat="server" /></span>
        </div>

        <div class="field">
            <label>Aadhaar</label>
            <span><asp:Label ID="lblAadhaar" runat="server" /></span>
        </div>

        <div class="field">
            <label>Address</label>
            <span><asp:Label ID="lblAddress" runat="server" /></span>
        </div>
    </div>

    <!-- CHANGE PASSWORD -->
    <div class="section">
        <h3>Change Password</h3>

        <asp:TextBox ID="txtOldPassword" runat="server"
            TextMode="Password" Placeholder="Old Password" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtOldPassword"
            ErrorMessage="Old password is required"
            CssClass="field-error"
            ValidationGroup="ChangePwd" />
        <br /><br />

        <asp:TextBox ID="txtNewPassword" runat="server"
            TextMode="Password" Placeholder="New Password" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtNewPassword"
            ErrorMessage="New password is required"
            CssClass="field-error"
            ValidationGroup="ChangePwd" />
        <br /><br />

        <asp:TextBox ID="txtConfirmPassword" runat="server"
            TextMode="Password" Placeholder="Confirm Password" />
        <asp:RequiredFieldValidator runat="server"
            ControlToValidate="txtConfirmPassword"
            ErrorMessage="Confirm password is required"
            CssClass="field-error"
            ValidationGroup="ChangePwd" />
        <asp:CompareValidator runat="server"
            ControlToValidate="txtConfirmPassword"
            ControlToCompare="txtNewPassword"
            ErrorMessage="Passwords do not match"
            CssClass="field-error"
            ValidationGroup="ChangePwd" />
        <br /><br />

        <asp:Button ID="btnChangePassword" runat="server"
            Text="Update Password"
            CssClass="btn"
            ValidationGroup="ChangePwd"
            OnClick="btnChangePassword_Click" />

        <!-- VALIDATION SUMMARY -->
        <asp:ValidationSummary ID="ValidationSummary1"
            runat="server"
            CssClass="validation-summary"
            ValidationGroup="ChangePwd"
            HeaderText="Please fix the following:" />

        <!-- SUCCESS / ERROR MESSAGE -->
        <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
    </div>

</div>

</asp:Content>

