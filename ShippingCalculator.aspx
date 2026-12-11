<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="ShippingCalculator.aspx.cs" Inherits="Online_Courier_Shipping.ShippingCalculator" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

    <style>
        body { font-family: 'Segoe UI', sans-serif; background: #f4f7fb; }
        .calculator-container { max-width: 900px; margin: 50px auto; display: flex; flex-wrap: wrap; border-radius: 20px; overflow: hidden; box-shadow: 0 20px 40px rgba(0,0,0,0.1); background: #fff; }
        .form-panel { flex: 1 1 400px; padding: 40px; background: #1f2937; color: #fff; display: flex; flex-direction: column; }
        .form-panel h2 { text-align: center; font-size: 28px; font-weight: 700; margin-bottom: 30px; color: #ff9900; }
        .form-group { margin-bottom: 20px; }
        .form-group label { font-weight: 600; display: flex; align-items: center; margin-bottom: 5px; }
        .form-group input { width: 100%; padding: 12px; border-radius: 8px; border: none; outline: none; font-size: 15px; color: #333; }
        .form-group input:focus { box-shadow: 0 0 10px rgba(255,255,255,0.3); }
        .btn-calc { padding: 15px; font-size: 16px; border-radius: 10px; border: none; background: #ff9900; color: #fff; font-weight: 600; cursor: pointer; transition: 0.3s; }
        .btn-calc:hover { background: #e68a00; transform: scale(1.03); }
        .result-panel { flex: 1 1 400px; background: #f7f9fc; padding: 40px; display: flex; flex-direction: column; justify-content: center; align-items: center; }
        .result-card { background: #ffffff; width: 100%; padding: 30px; border-radius: 15px; box-shadow: 0 15px 35px rgba(0,0,0,0.1); text-align: center; opacity: 0; transform: translateY(20px); transition: all 0.5s ease; }
        .result-card.show { opacity: 1; transform: translateY(0); }
        .result-card h3 { color: #1f2937; margin-bottom: 20px; font-size: 22px; }
        .result-card p { font-size: 18px; margin: 5px 0; font-weight: 600; color: #333; }
        .error { color: #ff4d4d; font-size: 13px; margin-top: 5px; }
        @media(max-width:900px) { .calculator-container { flex-direction: column; } }
    </style>

    <div class="calculator-container">
        <!-- Form Panel -->
        <div class="form-panel">
            <h2>Industrial Shipping Calculator</h2>

            <div class="form-group">
                <label>Weight (kg)</label>
                <asp:TextBox ID="txtWeight" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvWeight" runat="server" ControlToValidate="txtWeight" ErrorMessage="Required" CssClass="error"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvWeight" runat="server" ControlToValidate="txtWeight" MinimumValue="0.1" MaximumValue="10000" Type="Double" ErrorMessage="Invalid" CssClass="error"></asp:RangeValidator>
            </div>

            <div class="form-group">
                <label>Distance (km)</label>
                <asp:TextBox ID="txtDistance" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvDistance" runat="server" ControlToValidate="txtDistance" ErrorMessage="Required" CssClass="error"></asp:RequiredFieldValidator>
                <asp:RangeValidator ID="rvDistance" runat="server" ControlToValidate="txtDistance" MinimumValue="1" MaximumValue="20000" Type="Double" ErrorMessage="Invalid" CssClass="error"></asp:RangeValidator>
            </div>

            <div class="form-group">
                <label>Height (cm)</label>
                <asp:TextBox ID="txtHeight" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvHeight" runat="server" ControlToValidate="txtHeight" ErrorMessage="Required" CssClass="error"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label>Length (cm)</label>
                <asp:TextBox ID="txtLength" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvLength" runat="server" ControlToValidate="txtLength" ErrorMessage="Required" CssClass="error"></asp:RequiredFieldValidator>
            </div>

            <div class="form-group">
                <label>Breadth (cm)</label>
                <asp:TextBox ID="txtBreadth" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvBreadth" runat="server" ControlToValidate="txtBreadth" ErrorMessage="Required" CssClass="error"></asp:RequiredFieldValidator>
            </div>

            <asp:Button ID="btnCalculate" runat="server" Text="Calculate" CssClass="btn-calc" OnClick="btnCalculate_Click" />

        </div>

        <!-- Result Panel -->
        <div class="result-panel">
            <asp:Panel ID="pnlResult" runat="server" CssClass="result-card" Visible="false">
                <h3>Estimated Shipping Cost</h3>
                <asp:Label ID="lblResult" runat="server"></asp:Label>
            </asp:Panel>
        </div>
    </div>

    <script type="text/javascript">
        function showResult() {
            var panel = document.getElementById('<%= pnlResult.ClientID %>');
            panel.classList.add('show');
        }
    </script>

</asp:Content>
