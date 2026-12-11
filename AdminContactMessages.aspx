<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminContactMessages.aspx.cs" Inherits="Online_Courier_Shipping.AdminContactMessages" %>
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
    font-size: 28px;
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
    color: #0b3c5d;
    font-weight: 800;
}

.grid td {
    padding: 14px;
    border-bottom: 1px solid #eee;
}

.msg {
    max-width: 300px;
    white-space: normal;
}

.check-btn {
    background: #2e7d32;
    color: white;
    padding: 6px 14px;
    border-radius: 20px;
    font-weight: 700;
    border: none;
    cursor: pointer;
}

.checked {
    color: #2e7d32;
    font-weight: 900;
    font-size: 18px;
}

.new-row {
    background: #fff3cd;
}

</style>

<div class="page">

    <div class="header">
        <h2>📨 Contact Messages</h2>

        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server"
                placeholder="Search Name / Email / Phone" />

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

    <asp:GridView ID="gvContact" runat="server"
        AutoGenerateColumns="False"
        CssClass="grid"
        OnRowCommand="gvContact_RowCommand"
        OnRowDataBound="gvContact_RowDataBound">

        <Columns>

            <asp:BoundField DataField="Id" HeaderText="ID" />
            <asp:BoundField DataField="Name" HeaderText="Name" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="Phone" HeaderText="Phone" />

            <asp:TemplateField HeaderText="Message">
                <ItemTemplate>
                    <div class="msg"><%# Eval("Message") %></div>
                </ItemTemplate>
            </asp:TemplateField>

            <asp:BoundField DataField="CreatedDate"
                HeaderText="Date"
                DataFormatString="{0:dd-MMM-yyyy hh:mm tt}" />

            <asp:TemplateField HeaderText="Checked">
                <ItemTemplate>
                    <asp:Button ID="btnCheck" runat="server"
                        Text="✔"
                        CssClass="check-btn"
                        Visible='<%# !(bool)Eval("IsViewed") %>'
                        CommandName="Check"
                        CommandArgument='<%# Eval("Id") %>' />

                    <asp:Label runat="server"
                        Text="✔"
                        CssClass="checked"
                        Visible='<%# (bool)Eval("IsViewed") %>' />
                </ItemTemplate>
            </asp:TemplateField>

        </Columns>
    </asp:GridView>

</div>

</asp:Content>
