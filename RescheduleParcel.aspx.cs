using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class RescheduleParcel : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (Request.QueryString["BookingID"] != null)
                {
                    LoadBookingDetails();
                }
                else
                {
                    lblMsg.Text = "Invalid request.";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }

        private void LoadBookingDetails()
        {
            int bookingId = Convert.ToInt32(Request.QueryString["BookingID"]);

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        BookingID,
                        SenderName,
                        SenderPhone,
                        SenderAddress
                    FROM Booking
                    WHERE BookingID = @BookingID";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@BookingID", bookingId);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    txtParcelId.Text = dr["BookingID"].ToString();
                    txtName.Text = dr["SenderName"].ToString();
                    txtContact.Text = dr["SenderPhone"].ToString();
                    txtAddress.Text = dr["SenderAddress"].ToString();

                    // Lock fields so user can’t change identity data
                    txtParcelId.ReadOnly = true;
                    txtName.ReadOnly = true;
                    txtContact.ReadOnly = true;
                    txtAddress.ReadOnly = true;
                }
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
            INSERT INTO RescheduleParcel
            (
                BookingID,
                SenderName,
                SenderPhone,
                SenderAddress,
                RescheduleDate,
                RescheduleTime
            )
            VALUES
            (
                @BookingID,
                @SenderName,
                @SenderPhone,
                @SenderAddress,
                @RescheduleDate,
                @RescheduleTime
            )";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@BookingID", txtParcelId.Text);
                cmd.Parameters.AddWithValue("@SenderName", txtName.Text.Trim());
                cmd.Parameters.AddWithValue("@SenderPhone", txtContact.Text.Trim());
                cmd.Parameters.AddWithValue("@SenderAddress", txtAddress.Text.Trim());
                cmd.Parameters.AddWithValue("@RescheduleDate", DateTime.Parse(txtDate.Text));
                cmd.Parameters.AddWithValue("@RescheduleTime", txtTime.Text.Trim());

                con.Open();
                cmd.ExecuteNonQuery();
            }

            lblMsg.Text = "Parcel rescheduled successfully!";
            lblMsg.ForeColor = System.Drawing.Color.Green;
        }

    }
}
