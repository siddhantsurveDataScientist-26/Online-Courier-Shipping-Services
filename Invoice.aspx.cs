using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class Invoice : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Always set Date (no dependency)
                lblDate.Text = DateTime.Now.ToString("dd-MM-yyyy");

                // Safe BookingID
                if (Session["BookingID"] != null)
                    lblBookingID.Text = Session["BookingID"].ToString();
                else
                    lblBookingID.Text = "N/A";

                // If sender missing, redirect
                if (Session["SenderName"] == null)
                {
                    Response.Redirect("BookShipping.aspx");
                    return;
                }

                // Bind safely
                lblSenderName.Text = Session["SenderName"]?.ToString();
                lblSenderPhone.Text = Session["SenderPhone"]?.ToString();
                lblSenderAddress.Text = Session["SenderAddress"]?.ToString();

                lblReceiverName.Text = Session["ReceiverName"]?.ToString();
                lblReceiverPhone.Text = Session["ReceiverPhone"]?.ToString();
                lblReceiverAddress.Text = Session["ReceiverAddress"]?.ToString();

                lblWeight.Text = Session["Weight"]?.ToString() + " kg";
                lblDimensions.Text = Session["Dimensions"]?.ToString();
                lblContent.Text = Session["Content"]?.ToString();
                lblDistance.Text = Session["Distance"]?.ToString() + " km";

                lblMethod.Text = Session["Method"]?.ToString();
                lblUpi.Text = Session["UPI"]?.ToString();
                lblAmount.Text = Session["Amount"]?.ToString();

                SaveInvoiceData();
            }
        }

        private void SaveInvoiceData()
        {
            // Prevent duplicate insert on refresh
            if (Session["InvoiceSaved"] != null)
                return;

            string cs = ConfigurationManager
                        .ConnectionStrings["CourierDBH"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                SqlCommand cmd = new SqlCommand(@"
                    INSERT INTO InvoiceData
                    (BookingID, PaymentID, Amount, Content)
                    VALUES
                    (@BookingID, @PaymentID, @Amount, @Content)", con);

                cmd.Parameters.AddWithValue("@BookingID", Session["BookingID"]);
                cmd.Parameters.AddWithValue("@PaymentID", Session["UPI"]);   // or Method
                cmd.Parameters.AddWithValue("@Amount",
                    Convert.ToDecimal(Session["Amount"]));
                cmd.Parameters.AddWithValue("@Content",
                    Session["Content"].ToString());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            // Mark as saved
            Session["InvoiceSaved"] = true;
        }

        private void ClearSession()
        {
            Session.Remove("SenderName");
            Session.Remove("SenderPhone");
            Session.Remove("SenderAddress");
            Session.Remove("ReceiverName");
            Session.Remove("ReceiverPhone");
            Session.Remove("ReceiverAddress");
            Session.Remove("Weight");
            Session.Remove("Dimensions");
            Session.Remove("Content");
            Session.Remove("Distance");
            Session.Remove("Method");
            Session.Remove("UPI");
            Session.Remove("Amount");
        }
    }
}
