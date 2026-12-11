using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                lblUsers.Text = GetCount(con, "SELECT COUNT(*) FROM Users");
                lblBookings.Text = GetCount(con, "SELECT COUNT(*) FROM Booking");
                lblCancel.Text = GetCount(con, "SELECT COUNT(*) FROM CancelBooking");
                lblReschedule.Text = GetCount(con, "SELECT COUNT(*) FROM RescheduleParcel");
                lblInvoice.Text = GetCount(con, "SELECT COUNT(*) FROM InvoiceData");

                lblRevenue.Text = GetScalar(con,
                    "SELECT ISNULL(SUM(Amount),0) FROM Payment");
            }
        }

        private string GetCount(SqlConnection con, string query)
        {
            SqlCommand cmd = new SqlCommand(query, con);
            return cmd.ExecuteScalar().ToString();
        }

        private string GetScalar(SqlConnection con, string query)
        {
            SqlCommand cmd = new SqlCommand(query, con);
            decimal value = Convert.ToDecimal(cmd.ExecuteScalar());
            return value.ToString("N2");
        }
    }
}
