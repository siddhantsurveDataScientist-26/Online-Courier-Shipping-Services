<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="AdminFeedback.aspx.cs" Inherits="Online_Courier_Shipping.AdminFeedback" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
   
<style>
    .container {
        background: #fff;
        padding: 25px;
        border-radius: 12px;
        box-shadow: 0 6px 18px rgba(0,0,0,.08);
    }
    h2 { color: #0b3c5d; margin-bottom: 20px; }
    .search-box {
        display: flex;
        justify-content: flex-end;
        gap: 10px;
        margin-bottom: 15px;
    }
    .btn { padding: 8px 18px; border-radius: 20px; border: none; font-weight: 700; }
    .btn-search { background: #1e88e5; color: #fff; }
    .btn-reset  { background: #757575; color: #fff; }
    .grid { width: 100%; border-collapse: collapse; }
    .grid th { background: #f1f5fb; padding: 12px; font-weight: 800; }
    .grid td { padding: 10px; border-bottom: 1px solid #eee; }
</style>

<div class="container">
    <h2>📩 Customer Feedback</h2>

    <div class="search-box">
        <asp:TextBox ID="txtSearch" runat="server" placeholder="Search name / email" />
        <asp:Button ID="btnSearch" runat="server"
            Text="Search" CssClass="btn btn-search"
            OnClick="btnSearch_Click" />
        <asp:Button ID="btnReset" runat="server"
            Text="Reset" CssClass="btn btn-reset"
            OnClick="btnReset_Click" />
    </div>

    <asp:GridView ID="gvFeedbacks" runat="server"
        AutoGenerateColumns="False"
        CssClass="grid"
        DataKeyNames="Id"
        OnRowCommand="gvFeedbacks_RowCommand">

        <Columns>
            <asp:BoundField DataField="FullName" HeaderText="Name" />
            <asp:BoundField DataField="Email" HeaderText="Email" />
            <asp:BoundField DataField="Phone" HeaderText="Phone" />
            <asp:BoundField DataField="Category" HeaderText="Category" />
            <asp:BoundField DataField="Rating" HeaderText="Rating" />
            <asp:BoundField DataField="Message" HeaderText="Message" />
            <asp:BoundField DataField="CreatedDate"
                HeaderText="Date"
                DataFormatString="{0:dd-MMM-yyyy}" />

            <asp:TemplateField HeaderText="Checked">
                <ItemTemplate>
                    <asp:LinkButton ID="lnkCheck" runat="server"
                        CommandName="Check"
                        CommandArgument='<%# Eval("Id") %>'
                        Text='<%# Convert.ToBoolean(Eval("IsChecked")) ? "✔" : "○" %>'
                        Font-Size="18px"
                        Enabled='<%# !Convert.ToBoolean(Eval("IsChecked")) %>' />
                </ItemTemplate>
            </asp:TemplateField>

        </Columns>
    </asp:GridView>
</div>

</asp:Content>
