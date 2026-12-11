<%@ Page Title="" Language="C#" MasterPageFile="~/UserDashboard.Master" AutoEventWireup="true" CodeBehind="MyOrders.aspx.cs" Inherits="Online_Courier_Shipping.MyOrders" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
<style>
    .card {
        background: #fff;
        border-radius: 14px;
        padding: 28px;
        box-shadow: 0 10px 30px rgba(0,0,0,.08);
    }

    .card-header {
        display: flex;
        justify-content: space-between;
        align-items: center;
        margin-bottom: 20px;
    }

    .search-area {
        display: flex;
        gap: 10px;
    }

    .search-area input {
        width: 240px;
        padding: 10px 16px;
        border-radius: 25px;
        border: 1px solid #ccc;
    }

    .btn-search { background: #1565c0; color: #fff; }
    .btn-clear { background: #777; color: #fff; }

    .grid {
        width: 100%;
        border-collapse: collapse;
        margin-top: 15px;
    }

    .grid th {
        background: #f1f5fb;
        padding: 14px;
        color: #0b3c5d;
    }

    .grid td {
        padding: 14px;
        border-bottom: 1px solid #eee;
    }

    .status {
        padding: 6px 14px;
        border-radius: 20px;
        font-size: 12px;
        font-weight: 700;
    }

    .process { background: #fff4d6; color: #b58900; }
    .completed { background: #e6f7ec; color: #1e8e3e; }
    .cancelled { background: #fdecea; color: #c62828; }

    .btn {
        padding: 6px 14px;
        border-radius: 20px;
        border: none;
        font-size: 12px;
        font-weight: 700;
        cursor: pointer;
    }

    .btn-reschedule { background: #1565c0; color: #fff; }
    .btn-cancel { background: #c62828; color: #fff; }

    .error {
        color: #c62828;
        font-weight: 600;
        margin-top: 8px;
    }
</style>

<div class="card">

    <div class="card-header">
        <h2>📦 My Orders</h2>

        <div class="search-area">
            <asp:TextBox ID="txtSearch" runat="server"
                placeholder="Search Order ID or Content" />

            <asp:Button ID="btnSearch" runat="server"
                Text="Search"
                CssClass="btn-search"
                OnClick="btnSearch_Click" />

            <asp:Button ID="btnClear" runat="server"
                Text="Clear"
                CssClass="btn-clear"
                OnClick="btnClear_Click" />
        </div>
    </div>

    <asp:Label ID="lblError" runat="server" CssClass="error" />

    <asp:GridView ID="gvOrders" runat="server"
        AutoGenerateColumns="False"
        CssClass="grid"
        DataKeyNames="BookingID">

        <Columns>
            <asp:BoundField DataField="BookingID" HeaderText="Order ID" />
            <asp:BoundField DataField="Content" HeaderText="Content" />
            <asp:BoundField DataField="ParcelValue" HeaderText="Parcel Value (₹)" />
            <asp:BoundField DataField="BookingDate"
                HeaderText="Booking Date"
                DataFormatString="{0:dd-MMM-yyyy}" />

            <asp:TemplateField HeaderText="Status">
    <ItemTemplate>
        <span class="status 
            <%# Eval("OrderStatus").ToString()=="Delivered" ? "completed" :
                Eval("OrderStatus").ToString()=="Cancelled" ? "cancelled" : "process" %>">
            <%# Eval("OrderStatus") %>
        </span>
    </ItemTemplate>
</asp:TemplateField>


           <asp:TemplateField HeaderText="Action">
    <ItemTemplate>

        <!-- Reschedule -->
        <asp:LinkButton
            runat="server"
            Text="Reschedule"
            CssClass="btn btn-reschedule"
            Visible='<%# Eval("OrderStatus").ToString()=="Pending" %>'
            PostBackUrl='<%# "RescheduleParcel.aspx?BookingID=" + Eval("BookingID") %>' />

        <!-- Cancel -->
        <asp:LinkButton
            runat="server"
            Text="Cancel"
            CssClass="btn btn-cancel"
            Visible='<%# Eval("OrderStatus").ToString()=="Pending" %>'
            PostBackUrl='<%# "CancelBooking.aspx?BookingID=" + Eval("BookingID") %>' />

        <!-- Delivered message -->
        <span class="status completed"
            style="margin-left:8px;"
            runat="server"
            visible='<%# Eval("OrderStatus").ToString()=="Delivered" %>'>
            ✔ Delivered
        </span>

    </ItemTemplate>
</asp:TemplateField>

        </Columns>

    </asp:GridView>

</div>

</asp:Content>

