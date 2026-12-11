<%@ Page Title="" Language="C#" MasterPageFile="~/AdminMaster.Master" AutoEventWireup="true" CodeBehind="ConfirmOrders.aspx.cs" Inherits="Online_Courier_Shipping.ConfirmOrders" %>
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
    width:230px;
}
.btn{
    padding:8px 18px;
    border:none;
    border-radius:20px;
    font-weight:600;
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
.new{
    background:#fff8e1 !important;
}
.badge{
    padding:5px 12px;
    border-radius:20px;
    font-size:12px;
    font-weight:600;
}
.pending{background:#ffc107;color:#000;}
.delivered{background:#198754;color:#fff;}

.action-btn{
    padding:6px 14px;
    border-radius:20px;
    font-size:13px;
    color:#fff;
    border:none;
    cursor:pointer;
}
.confirm{background:#0d6efd;}
.done{background:#198754;}
</style>

<div class="card">

    <div class="header">
        <h2>📦 Confirm Orders</h2>

        <div class="search-box">
            <asp:TextBox ID="txtSearch" runat="server"
                Placeholder="Booking ID / Sender / Phone" />
            <asp:Button ID="btnSearch" runat="server"
                Text="Search" CssClass="btn search"
                OnClick="btnSearch_Click" />
            <asp:Button ID="btnReset" runat="server"
                Text="Reset" CssClass="btn reset"
                OnClick="btnReset_Click" />
        </div>
    </div>

    <asp:GridView ID="gvOrders" runat="server"
        AutoGenerateColumns="False"
        CssClass="grid"
        DataKeyNames="BookingID"
        OnRowCommand="gvOrders_RowCommand"
        OnRowDataBound="gvOrders_RowDataBound">

        <Columns>

    <asp:BoundField DataField="BookingID" HeaderText="ID" />
    <asp:BoundField DataField="BookingDate" HeaderText="Date"
        DataFormatString="{0:dd-MMM-yyyy}" />

    <asp:BoundField DataField="SenderName" HeaderText="Sender" />
    <asp:BoundField DataField="SenderPhone" HeaderText="Sender Phone" />
    <asp:BoundField DataField="SenderAddress" HeaderText="Sender Address" />

    <asp:BoundField DataField="ReceiverName" HeaderText="Receiver" />
    <asp:BoundField DataField="ReceiverPhone" HeaderText="Receiver Phone" />
    <asp:BoundField DataField="ReceiverAddress" HeaderText="Receiver Address" />

    <asp:BoundField DataField="Weight" HeaderText="Weight (Kg)" />
    <asp:BoundField DataField="Height" HeaderText="H (cm)" />
    <asp:BoundField DataField="Length" HeaderText="L (cm)" />
    <asp:BoundField DataField="Breadth" HeaderText="B (cm)" />

    <asp:BoundField DataField="Distance" HeaderText="Distance (Km)" />
    <asp:BoundField DataField="ParcelValue" HeaderText="Value (₹)" />
    <asp:BoundField DataField="Content" HeaderText="Content" />

    <asp:TemplateField HeaderText="Checked">
    <ItemTemplate>
        <asp:Label ID="lblChecked" runat="server"
            Text='<%# (Convert.ToBoolean(Eval("IsViewed")) ? "✔" : "○") %>'
            Font-Size="18px"
            Font-Bold="true"
            ForeColor='<%# (Convert.ToBoolean(Eval("IsViewed")) 
                ? System.Drawing.Color.Green 
                : System.Drawing.Color.Gray) %>' />
    </ItemTemplate>
</asp:TemplateField>



    <asp:TemplateField HeaderText="Status">
        <ItemTemplate>
            <span class="badge <%# Eval("OrderStatus").ToString()=="Delivered" ? "delivered" : "pending" %>">
                <%# Eval("OrderStatus") %>
            </span>
        </ItemTemplate>
    </asp:TemplateField>

  
    <asp:TemplateField HeaderText="Action">
        <ItemTemplate>
            <asp:Button ID="btnDeliver" runat="server"
                Text="Delivery Done"
                CssClass="action-btn done"
                CommandName="Deliver"
                CommandArgument='<%# Eval("BookingID") %>'
                Visible='<%# Eval("OrderStatus").ToString()!="Delivered" %>' />
        </ItemTemplate>
    </asp:TemplateField>

</Columns>


    </asp:GridView>

</div>

</asp:Content>

