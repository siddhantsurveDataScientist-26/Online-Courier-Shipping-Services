<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminPayment.aspx.cs" Inherits="Online_Courier_Shipping.AdminPayment" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
.page {
    padding: 30px;
}

.header {
    display: flex;
    justify-content: space-between;
    align-items: center;
    margin-bottom: 25px;
}

.header h2 {
    font-size: 30px;
    font-weight: 800;
    color: #0b3c5d;
}

.search-box {
    display: flex;
    gap: 10px;
}

.search-box input {
    padding: 10px 16px;
    border-radius: 25px;
    border: 1px solid #ccc;
    width: 260px;
}

.btn {
    padding: 10px 18px;
    border-radius: 25px;
    border: none;
    font-weight: 700;
    cursor: pointer;
}

.btn-search {
    background: #1e88e5;
    color: #fff;
}

.btn-reset {
    background: #757575;
    color: #fff;
}

.grid {
    width: 100%;
    border-collapse: collapse;
    background: #fff;
    border-radius: 14px;
    overflow: hidden;
    box-shadow: 0 12px 30px rgba(0,0,0,.08);
}

.grid th {
    background: #f1f5fb;
    padding: 14px;
    text-align: left;
    color: #0b3c5d;
    font-weight: 800;
}

.grid td {
    padding: 14px;
    border-bottom: 1px solid #eee;
}

.amount {
    font-weight: 800;
    color: #2e7d32;
}

.method {
    background: #e3f2fd;
    color: #1565c0;
    padding: 4px 12px;
    border-radius: 20px;
    font-weight: 700;
    font-size: 12px;
}

.error {
    margin-top: 10px;
    color: #c62828;
    font-weight: 700;
}
</style>

<div class="page">

    <div class="header">
        <h2>💳 Payment Details</h2>

        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server"
                placeholder="Search Booking ID / UPI / Method" />

            <asp:Button ID="btnSearch" runat="server"
                Text="Search"
                CssClass="btn btn-search"
                OnClick="btnSearch_Click" />

            <asp:Button ID="btnReset" runat="server"
                Text="Reset"
                CssClass="btn btn-reset"
                OnClick="btnReset_Click" />
        </div>
    </div>

    <asp:Label ID="lblError" runat="server" CssClass="error" />

  <asp:GridView ID="gvPayment" runat="server"
    AutoGenerateColumns="False"
    CssClass="grid"
    OnRowCommand="gvPayment_RowCommand">


        <Columns>
            <asp:BoundField DataField="PaymentID" HeaderText="Payment ID" />
            <asp:BoundField DataField="BookingID" HeaderText="Booking ID" />
            <asp:BoundField DataField="UPIID" HeaderText="UPI ID" />

            <asp:TemplateField HeaderText="Amount (₹)">
                <ItemTemplate>
                    <span class="amount">₹ <%# Eval("Amount") %></span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:TemplateField HeaderText="Method">
                <ItemTemplate>
                    <span class="method"><%# Eval("PaymentMethod") %></span>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="PaymentDate"
                HeaderText="Payment Date"
                DataFormatString="{0:dd-MMM-yyyy hh:mm tt}" />
            <asp:TemplateField HeaderText="Checked">
    <ItemTemplate>
        <asp:LinkButton
            ID="lnkCheck"
            runat="server"
            CommandName="MarkChecked"
            CommandArgument='<%# Eval("PaymentID") %>'
            Font-Size="18px"
            Text='<%# (Eval("IsViewed") != DBNull.Value && Convert.ToBoolean(Eval("IsViewed"))) ? "✔" : "○" %>'
            ForeColor='<%# (Eval("IsViewed") != DBNull.Value && Convert.ToBoolean(Eval("IsViewed")))
                ? System.Drawing.Color.Green
                : System.Drawing.Color.Gray %>'
            Enabled='<%# !(Eval("IsViewed") != DBNull.Value && Convert.ToBoolean(Eval("IsViewed"))) %>' />
    </ItemTemplate>
</asp:TemplateField>


        </Columns>

    </asp:GridView>

</div>

</asp:Content>
