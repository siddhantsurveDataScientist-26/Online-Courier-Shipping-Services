<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminCancelOrders.aspx.cs" Inherits="Online_Courier_Shipping.AdminCancelOrders" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">

<style>
.card{
    background:#fff;
    padding:25px;
    border-radius:14px;
    box-shadow:0 10px 30px rgba(0,0,0,.12);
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
    width:260px;
}
.btn{
    padding:8px 18px;
    border-radius:20px;
    border:none;
    font-weight:700;
    cursor:pointer;
    color:#fff;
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
.new{background:#fff3cd;}
.check{
    font-size:22px;
    text-decoration:none;
}
</style>

<div class="card">

    <div class="header">
        <h2>❌ Cancel Orders</h2>

        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server"
                Placeholder="Booking ID / Sender" />
            <asp:Button ID="btnSearch" runat="server"
                Text="Search" CssClass="btn search"
                OnClick="btnSearch_Click" />
            <asp:Button ID="btnReset" runat="server"
                Text="Reset" CssClass="btn reset"
                OnClick="btnReset_Click" />
        </div>
    </div>

    <asp:GridView ID="gvCancel" runat="server"
        AutoGenerateColumns="False"
        CssClass="grid"
        DataKeyNames="CancelID"
        OnRowCommand="gvCancel_RowCommand"
        OnRowDataBound="gvCancel_RowDataBound">

        <Columns>
            <asp:BoundField DataField="BookingID" HeaderText="Booking ID" />
            <asp:BoundField DataField="SenderName" HeaderText="Sender" />
            <asp:BoundField DataField="CancelReason" HeaderText="Reason" />
            <asp:BoundField DataField="CancelDate"
                HeaderText="Date" DataFormatString="{0:dd-MMM-yyyy}" />

            <asp:TemplateField HeaderText="Checked">
                <ItemTemplate>
                    <asp:LinkButton ID="lnkCheck" runat="server"
                        CommandName="Check"
                        CommandArgument='<%# Eval("CancelID") %>'
                        CssClass="check"
                        Enabled='<%# !(bool)Eval("IsViewed") %>'>
                        <%# (bool)Eval("IsViewed") ? "✔" : "○" %>
                    </asp:LinkButton>
                </ItemTemplate>
            </asp:TemplateField>
        </Columns>
    </asp:GridView>

</div>
</asp:Content>

