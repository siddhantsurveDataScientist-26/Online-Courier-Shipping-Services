<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminInvoices.aspx.cs" Inherits="Online_Courier_Shipping.AdminInvoices" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
.card{
    background:#fff;
    padding:25px;
    border-radius:14px;
    box-shadow:0 10px 30px rgba(0,0,0,.1);
}
.header{
    display:flex;
    justify-content:space-between;
    align-items:center;
}
.search-box input{
    padding:10px 14px;
    border-radius:20px;
    border:1px solid #ccc;
    width:220px;
}
.btn{
    padding:8px 16px;
    border:none;
    border-radius:20px;
    color:#fff;
    font-weight:600;
    cursor:pointer;
}
.search{background:#0d6efd;}
.reset{background:#6c757d;}
.grid{
    width:100%;
    margin-top:20px;
    border-collapse:collapse;
}
.grid th{
    background:#f1f5fb;
    padding:12px;
}
.grid td{
    padding:12px;
    border-bottom:1px solid #eee;
}
.view{
    background:#198754;
    color:#fff;
    padding:6px 14px;
    border-radius:20px;
    text-decoration:none;
    font-size:13px;
}
</style>

<div class="card">

    <div class="header">
        <h2>🧾 Invoice Management</h2>

        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server" Placeholder="Invoice / Booking ID" />
            <asp:Button ID="btnSearch" runat="server" Text="Search"
                CssClass="btn search" OnClick="btnSearch_Click" />
            <asp:Button ID="btnReset" runat="server" Text="Reset"
                CssClass="btn reset" OnClick="btnReset_Click" />
        </div>
    </div>

   <asp:GridView ID="gvInvoices" runat="server"
    AutoGenerateColumns="False"
    CssClass="grid"
    OnRowCommand="gvInvoices_RowCommand">



        <Columns>
            <asp:BoundField DataField="InvoiceID" HeaderText="Invoice ID" />
            <asp:BoundField DataField="BookingID" HeaderText="Booking ID" />
            <asp:BoundField DataField="PaymentID" HeaderText="Payment ID" />
            <asp:BoundField DataField="Amount" HeaderText="Amount (₹)" />
            <asp:BoundField DataField="InvoiceDate"
                HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />
            <asp:TemplateField HeaderText="Checked">
    <ItemTemplate>
        <asp:LinkButton
            ID="lnkCheck"
            runat="server"
            CommandName="MarkViewed"
            CommandArgument='<%# Eval("InvoiceID") %>'
            Font-Size="18px"
            Text='<%# Convert.ToBoolean(Eval("IsViewed")) ? "✔" : "○" %>'
            ForeColor='<%# Convert.ToBoolean(Eval("IsViewed"))
                ? System.Drawing.Color.Green
                : System.Drawing.Color.Gray %>'
            Enabled='<%# !Convert.ToBoolean(Eval("IsViewed")) %>' />
    </ItemTemplate>
</asp:TemplateField>


            <asp:TemplateField HeaderText="Action">
                <ItemTemplate>
                    <a class="view"
                       href='<%# "AdminInvoiceView.aspx?BookingID=" + Eval("BookingID") %>'>
                        View Invoice
                    </a>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>

    </asp:GridView>

</div>

</asp:Content>
