using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace Online_Courier_Shipping
{
    public partial class BookShipping : System.Web.UI.Page
    {

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Session["hfStep"] != null)
                {
                    hfStep.Value = Session["hfStep"].ToString();
                }
                else
                {
                    hfStep.Value = "1";
                    Session["hfStep"] = "1";
                }
                // Auto-fill sender details if user is logged in
                FillSenderDetailsFromProfile();
            }
        }
        private void FillSenderDetailsFromProfile()
        {
            // Only proceed if user is logged in
            if (Session["UserID"] != null)
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT Name, Address, PhoneNumber, Email FROM Users WHERE UserID=@UserID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                    con.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.Read())
                    {
                        txtSenderName.Text = dr["Name"].ToString();
                        txtSenderAddress.Text = dr["Address"].ToString();
                        txtSenderPhone.Text = dr["PhoneNumber"].ToString();
                        txtSenderEmail.Text = dr["Email"].ToString();
                    }
                    dr.Close();
                }
            }
        }
        private void ClearSenderDetails()
        {
            txtSenderName.Text = "";
            txtSenderAddress.Text = "";
            txtSenderPhone.Text = "";
            txtSenderEmail.Text = "";
        }


        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void btnConfirmBooking_Click(object sender, EventArgs e)
        {
           
            int bookingID;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                INSERT INTO Booking
                (SenderName, SenderAddress, SenderPhone, SenderEmail,
                 ReceiverName, ReceiverAddress, ReceiverPhone, ReceiverEmail,
                 Weight, Height, Length, Breadth, ParcelValue, Content, Distance, BookingDate)
                VALUES
                (@sName,@sAddr,@sPhone,@sEmail,
                 @rName,@rAddr,@rPhone,@rEmail,
                 @weight,@height,@length,@breadth,@pValue,@content,@distance,GETDATE());
                SELECT SCOPE_IDENTITY();";

                SqlCommand cmd = new SqlCommand(query, con);

                cmd.Parameters.AddWithValue("@sName", txtSenderName.Text);
                cmd.Parameters.AddWithValue("@sAddr", txtSenderAddress.Text);
                cmd.Parameters.AddWithValue("@sPhone", txtSenderPhone.Text);
                cmd.Parameters.AddWithValue("@sEmail", txtSenderEmail.Text);

                cmd.Parameters.AddWithValue("@rName", txtReceiverName.Text);
                cmd.Parameters.AddWithValue("@rAddr", txtReceiverAddress.Text);
                cmd.Parameters.AddWithValue("@rPhone", txtReceiverPhone.Text);
                cmd.Parameters.AddWithValue("@rEmail", txtReceiverEmail.Text);

                cmd.Parameters.AddWithValue("@weight", txtWeight.Text);
                cmd.Parameters.AddWithValue("@height", txtHeight.Text);
                cmd.Parameters.AddWithValue("@length", txtLength.Text);
                cmd.Parameters.AddWithValue("@breadth", txtBreadth.Text);
                cmd.Parameters.AddWithValue("@pValue", txtValue.Text);
                cmd.Parameters.AddWithValue("@content", txtContent.Text);
                cmd.Parameters.AddWithValue("@distance", txtDistance.Text);

                con.Open();
                bookingID = Convert.ToInt32(cmd.ExecuteScalar());
                Session["BookingID"] = bookingID;




            }

            // --- CALCULATE AMOUNT ---
            double length = Convert.ToDouble(txtLength.Text);
            double breadth = Convert.ToDouble(txtBreadth.Text);
            double height = Convert.ToDouble(txtHeight.Text);
            double actualWeight = Convert.ToDouble(txtWeight.Text);

            double volumetricWeight = (length * breadth * height) / 5000.0;
            double chargeableWeight = Math.Max(actualWeight, volumetricWeight);

            double ratePerKg = 50;
            double shippingCost = chargeableWeight * ratePerKg;

            txtAmount.Text = shippingCost.ToString("F2");

            hfStep.Value = "5";   // move to payment step

            
        }

        protected void btnPayNow_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            if (Session["BookingID"] == null)
                return;

            int bookingId = Convert.ToInt32(Session["BookingID"]);
            decimal amount = Convert.ToDecimal(txtAmount.Text);

            using (SqlConnection con = new SqlConnection(
                ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString))
            {
                string query = @"
        INSERT INTO Payment
        (BookingID, UPIID, Amount, PaymentMethod, PaymentDate)
        VALUES
        (@bid, @upi, @amt, @method, GETDATE())";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@bid", bookingId);
                cmd.Parameters.AddWithValue("@upi", txtUpiId.Text.Trim());
                cmd.Parameters.AddWithValue("@amt", amount);
                cmd.Parameters.AddWithValue("@method", ddlPaymentMethod.SelectedValue);

                con.Open();
                cmd.ExecuteNonQuery();
            }


            // ---------- SAVE INVOICE DATA ----------
            Session["SenderName"] = txtSenderName.Text;
            Session["SenderPhone"] = txtSenderPhone.Text;
            Session["SenderAddress"] = txtSenderAddress.Text;

            Session["ReceiverName"] = txtReceiverName.Text;
            Session["ReceiverPhone"] = txtReceiverPhone.Text;
            Session["ReceiverAddress"] = txtReceiverAddress.Text;

            Session["Weight"] = txtWeight.Text;
            Session["Dimensions"] = txtLength.Text + " x " + txtBreadth.Text + " x " + txtHeight.Text;
            Session["Content"] = txtContent.Text;
            Session["Distance"] = txtDistance.Text;

            Session["Method"] = ddlPaymentMethod.SelectedItem.Text;
            Session["UPI"] = txtUpiId.Text;
            Session["Amount"] = txtAmount.Text;

            // ---------- JS REDIRECT (CRITICAL) ----------
            ScriptManager.RegisterStartupScript(
                this,
                this.GetType(),
                "paySuccess",
                "alert('Payment Successful'); window.location='Invoice.aspx';",
                true
            );
        }





    }
}
