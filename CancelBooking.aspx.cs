using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class CancelBooking : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && Request.QueryString["BookingID"] != null)
            {
                LoadBookingDetails();
            }
        }

        private void LoadBookingDetails()
        {
            int bookingId = Convert.ToInt32(Request.QueryString["BookingID"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT BookingID, SenderName 
                                 FROM Booking 
                                 WHERE BookingID = @BookingID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@BookingID", bookingId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtBillId.Text = dr["BookingID"].ToString();
                    txtName.Text = dr["SenderName"].ToString();

                    txtBillId.ReadOnly = true;
                    txtName.ReadOnly = true;
                }
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            int bookingId;
            if (!int.TryParse(txtBillId.Text, out bookingId))
            {
                lblMsg.Text = "Invalid Booking ID.";
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();
                SqlTransaction tran = con.BeginTransaction();

                try
                {
                    // 1️⃣ Insert into CancelBooking
                    SqlCommand insertCmd = new SqlCommand(@"
                INSERT INTO CancelBooking (BookingID, SenderName, CancelReason)
                VALUES (@BookingID, @SenderName, @Reason)", con, tran);

                    insertCmd.Parameters.AddWithValue("@BookingID", bookingId);
                    insertCmd.Parameters.AddWithValue("@SenderName", txtName.Text.Trim());
                    insertCmd.Parameters.AddWithValue("@Reason", txtReason.Text.Trim());
                    insertCmd.ExecuteNonQuery();

                    // 2️⃣ Update Booking Status (Instead of Delete)
                    SqlCommand updateCmd = new SqlCommand(@"
                UPDATE Booking 
                SET Status = 'Cancelled'
                WHERE BookingID = @BookingID", con, tran);

                    updateCmd.Parameters.AddWithValue("@BookingID", bookingId);
                    updateCmd.ExecuteNonQuery();

                    tran.Commit();

                    lblMsg.Text = "Booking cancelled successfully.";
                    lblMsg.CssClass = "msg success";
                    btnCancel.Enabled = false;
                }
                catch (Exception ex)
                {
                    tran.Rollback();
                    lblMsg.Text = "Error: " + ex.Message;
                    lblMsg.CssClass = "msg";
                }
            }
        }

    }
}

