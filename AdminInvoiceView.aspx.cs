using System;
using System.Data.SqlClient;
using System.Configuration;

namespace Online_Courier_Shipping
{
    public partial class AdminInvoiceView : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["BookingID"] != null)
                {
                    LoadInvoice(Convert.ToInt32(Request.QueryString["BookingID"]));
                }
            }
        }

        void LoadInvoice(int bookingId)
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
                SELECT 
                    i.InvoiceID, i.InvoiceDate,
                    b.*, 
                    p.PaymentMethod, p.UPIID, p.Amount
                FROM InvoiceData i
                INNER JOIN Booking b ON i.BookingID = b.BookingID
                INNER JOIN Payment p ON b.BookingID = p.BookingID
                WHERE b.BookingID = @BookingID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@BookingID", bookingId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblInvoiceID.Text = dr["InvoiceID"].ToString();
                    lblInvoiceDate.Text = Convert.ToDateTime(dr["InvoiceDate"]).ToString("dd-MM-yyyy");
                    lblBookingID.Text = bookingId.ToString();

                    // Sender
                    lblSenderName.Text = dr["SenderName"].ToString();
                    lblSenderPhone.Text = dr["SenderPhone"].ToString();
                    lblSenderAddress.Text = dr["SenderAddress"].ToString();

                    // Receiver
                    lblReceiverName.Text = dr["ReceiverName"].ToString();
                    lblReceiverPhone.Text = dr["ReceiverPhone"].ToString();
                    lblReceiverAddress.Text = dr["ReceiverAddress"].ToString();

                    // Parcel
                    lblWeight.Text = dr["Weight"] + " Kg";
                    lblDimensions.Text = dr["Length"] + " x " + dr["Breadth"] + " x " + dr["Height"] + " cm";
                    lblContent.Text = dr["Content"].ToString();
                    lblDistance.Text = dr["Distance"] + " Km";

                    // Payment
                    lblMethod.Text = dr["PaymentMethod"].ToString();
                    lblUpi.Text = dr["UPIID"].ToString();
                    lblAmount.Text = dr["Amount"].ToString();
                }
            }
        }
    }
}
