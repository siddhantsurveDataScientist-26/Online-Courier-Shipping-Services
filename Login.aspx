<%@ Page Title="Login" Language="C#" MasterPageFile="~/Index.Master"
    AutoEventWireup="true" CodeBehind="Login.aspx.cs"
    Inherits="Online_Courier_Shipping.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
/* BACKGROUND AND CARD STYLES */
.login-bg { min-height: 90vh; display: flex; align-items: center; justify-content: center; background: radial-gradient(circle at top, #1e3c72, #0b132b); padding: 40px 15px; }
.login-card { width: 100%; max-width: 500px; background: rgba(255,255,255,0.12); backdrop-filter: blur(18px); border-radius: 22px; padding: 35px; box-shadow: 0 30px 80px rgba(0,0,0,0.4); color: #fff; animation: fadeIn 0.8s ease; }
@keyframes fadeIn { from { opacity: 0; transform: translateY(30px); } to { opacity: 1; transform: translateY(0); } }
.login-title { text-align: center; margin-bottom: 25px; }
.login-title h1 { font-size: 30px; font-weight: 800; margin-bottom: 6px; }
.login-title p { font-size: 14px; opacity: 0.85; }

/* TABS */
.tabs { display: flex; background: rgba(255,255,255,0.15); border-radius: 14px; margin-bottom: 25px; overflow: hidden; }
.tab-btn { flex: 1; padding: 12px; text-align: center; cursor: pointer; font-weight: 700; transition: 0.3s; }
.tab-btn.active { background: #ffffff; color: #1e3c72; }

/* FORMS */
.form-section { display: none; }
.form-section.active { display: block; }
.form-group { margin-bottom: 15px; }
.form-group label { font-weight: 600; font-size: 14px; margin-bottom: 4px; display: block; }
.form-group input { width: 100%; padding: 12px 14px; border-radius: 12px; border: none; font-size: 15px; outline: none; }

/* BUTTON */
.submit-btn { width: 100%; padding: 14px; border-radius: 14px; border: none; font-size: 17px; font-weight: 800; cursor: pointer; color: #fff; background: linear-gradient(135deg, #ff512f, #dd2476); transition: 0.3s; }
.submit-btn:hover { transform: translateY(-3px); box-shadow: 0 15px 30px rgba(221,36,118,0.6); }

/* VALIDATION */
.val { color: #ffb3b3; font-size: 12px; margin-top: 4px; display: block; }
.msg { text-align: center; margin-bottom: 12px; font-weight: 700; }

/* LINKS */
.switch-link { text-align: center; margin-top: 18px; font-size: 14px; cursor: pointer; opacity: 0.85; }
.switch-link:hover { text-decoration: underline; }
</style>

<div class="login-bg">
    <div class="login-card">

        <div class="login-title">
            <h1>Welcome</h1>
            <p>Secure access to your dashboard</p>
        </div>

        <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>

        <!-- TABS -->
        <div class="tabs">
            <div class="tab-btn active" onclick="showTab('userLogin',this)">User</div>
            <div class="tab-btn" onclick="showTab('adminLogin',this)">Admin</div>
            <div class="tab-btn" onclick="showTab('registerUser',this)">Register</div>
        </div>

        <!-- USER LOGIN -->
        <div id="userLogin" class="form-section active">
            <div class="form-group">
                <label>Email</label>
                <asp:TextBox ID="txtUserEmail" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="txtUserEmail" ErrorMessage="Email required"
                    CssClass="val" ValidationGroup="UserLogin" runat="server" />
                <asp:RegularExpressionValidator ControlToValidate="txtUserEmail"
                    ErrorMessage="Invalid email format" CssClass="val"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" ValidationGroup="UserLogin" runat="server" />
            </div>
            <div class="form-group">
                <label>Password</label>
                <asp:TextBox ID="txtUserPassword" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="txtUserPassword" ErrorMessage="Password required"
                    CssClass="val" ValidationGroup="UserLogin" runat="server" />
            </div>
            <asp:Button ID="btnUserLogin" runat="server" Text="Login" CssClass="submit-btn"
                ValidationGroup="UserLogin" OnClick="btnUserLogin_Click" />
        </div>

        <!-- ADMIN LOGIN -->
        <div id="adminLogin" class="form-section">
            <div class="form-group">
                <label>Admin ID</label>
                <asp:TextBox ID="txtAdminID" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="txtAdminID" ErrorMessage="Admin ID required"
                    CssClass="val" ValidationGroup="AdminLogin" runat="server" />
            </div>
            <div class="form-group">
                <label>Password</label>
                <asp:TextBox ID="txtAdminPassword" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="txtAdminPassword" ErrorMessage="Password required"
                    CssClass="val" ValidationGroup="AdminLogin" runat="server" />
            </div>
            <asp:Button ID="btnAdminLogin" runat="server" Text="Admin Login" CssClass="submit-btn"
                ValidationGroup="AdminLogin" OnClick="btnAdminLogin_Click" />
        </div>

        <!-- USER REGISTRATION -->
        <div id="registerUser" class="form-section">

            <div class="form-group">
                <label>Name</label>
                <asp:TextBox ID="regName" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="regName" ErrorMessage="Name required"
                    CssClass="val" ValidationGroup="Register" runat="server" />
            </div>

            <div class="form-group">
                <label>Address</label>
                <asp:TextBox ID="regAddress" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="regAddress" ErrorMessage="Address required"
                    CssClass="val" ValidationGroup="Register" runat="server" />
            </div>

            <div class="form-group">
                <label>Email</label>
                <asp:TextBox ID="regEmail" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="regEmail" ErrorMessage="Email required"
                    CssClass="val" ValidationGroup="Register" runat="server" />
                <asp:RegularExpressionValidator ControlToValidate="regEmail"
                    ErrorMessage="Invalid email format" CssClass="val"
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    ValidationGroup="Register" runat="server" />
            </div>

            <div class="form-group">
                <label>Date of Birth</label>
                <asp:TextBox ID="regDOB" runat="server" TextMode="Date"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="regDOB" ErrorMessage="DOB required"
                    CssClass="val" ValidationGroup="Register" runat="server" />
                <asp:RangeValidator ID="rvDOB" runat="server" ControlToValidate="regDOB"
                    MinimumValue="1900-01-01" Type="Date"
                    ErrorMessage="Invalid Date" CssClass="val" ValidationGroup="Register">
                </asp:RangeValidator>
            </div>

            <div class="form-group">
                <label>Phone No</label>
                <asp:TextBox ID="regPhone" runat="server" MaxLength="10"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="regPhone" ErrorMessage="Phone required"
                    CssClass="val" ValidationGroup="Register" runat="server" />
                <asp:RegularExpressionValidator ControlToValidate="regPhone"
                    ErrorMessage="Invalid phone number" CssClass="val" ValidationExpression="^\d{10}$"
                    ValidationGroup="Register" runat="server" />
            </div>

            <div class="form-group">
                <label>Aadhaar Card Number</label>
                <asp:TextBox ID="regAadhaar" runat="server" MaxLength="12"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="regAadhaar" ErrorMessage="Aadhaar required"
                    CssClass="val" ValidationGroup="Register" runat="server" />
                <asp:RegularExpressionValidator ControlToValidate="regAadhaar"
                    ErrorMessage="Invalid Aadhaar number" CssClass="val" ValidationExpression="^\d{12}$"
                    ValidationGroup="Register" runat="server" />
            </div>

            <div class="form-group">
                <label>Password</label>
                <asp:TextBox ID="regPassword" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="regPassword" ErrorMessage="Password required"
                    CssClass="val" ValidationGroup="Register" runat="server" />
            </div>

            <div class="form-group">
                <label>Confirm Password</label>
                <asp:TextBox ID="regConfirmPassword" runat="server" TextMode="Password"></asp:TextBox>
                <asp:RequiredFieldValidator ControlToValidate="regConfirmPassword" ErrorMessage="Confirm password required"
                    CssClass="val" ValidationGroup="Register" runat="server" />
                <asp:CompareValidator ControlToValidate="regConfirmPassword" ControlToCompare="regPassword"
                    ErrorMessage="Passwords do not match" CssClass="val" ValidationGroup="Register" runat="server" />
            </div>

            <asp:Button ID="btnRegister" runat="server" Text="Create Account" CssClass="submit-btn"
                ValidationGroup="Register" OnClick="btnRegister_Click" />
        </div>

    </div>
</div>

<script>
    function showTab(id, el) {
        document.querySelectorAll('.form-section').forEach(s => s.classList.remove('active'));
        document.querySelectorAll('.tab-btn').forEach(b => b.classList.remove('active'));
        document.getElementById(id).classList.add('active');
        el.classList.add('active');
    }
</script>

</asp:Content>
