using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class AdminReport : System.Web.UI.Page
    {

        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadReport();
                LoadDashboardCounts();
                lblDate.Text = DateTime.Now.ToString("dd MMM yyyy");
            }
        }

        void LoadReport()
        {

            using (SqlConnection con = new SqlConnection(connStr))
            {

                string query = @"SELECT BookingID,SenderName,ReceiverName,Weight,Distance,
                                ParcelValue,OrderStatus,BookingDate
                                FROM Booking ORDER BY BookingDate DESC";

                SqlDataAdapter da = new SqlDataAdapter(query, con);

                DataTable dt = new DataTable();

                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();

                lblTotal.Text = dt.Rows.Count.ToString();

            }

        }


        void LoadDashboardCounts()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                con.Open();

                SqlCommand cmd1 = new SqlCommand("SELECT COUNT(*) FROM Booking", con);
                lblBookingCount.Text = cmd1.ExecuteScalar().ToString();

                SqlCommand cmd2 = new SqlCommand("SELECT COUNT(*) FROM Users", con);
                lblUserCount.Text = cmd2.ExecuteScalar().ToString();

                SqlCommand cmd3 = new SqlCommand("SELECT COUNT(*) FROM RescheduleParcel", con);
                lblRescheduleCount.Text = cmd3.ExecuteScalar().ToString();

                SqlCommand cmd4 = new SqlCommand("SELECT COUNT(*) FROM CancelBooking", con);
                lblCancelCount.Text = cmd4.ExecuteScalar().ToString();

                lblBookingCount2.Text = lblBookingCount.Text;
                lblUserCount2.Text = lblUserCount.Text;

                con.Close();
            }
        }


        protected void btnFilter_Click(object sender, EventArgs e)
        {

            using (SqlConnection con = new SqlConnection(connStr))
            {

                string query = @"SELECT BookingID,SenderName,ReceiverName,Weight,Distance,
                                ParcelValue,OrderStatus,BookingDate
                                FROM Booking WHERE 1=1";

                if (!string.IsNullOrEmpty(txtFrom.Text))
                    query += " AND BookingDate >= @From";

                if (!string.IsNullOrEmpty(txtTo.Text))
                    query += " AND BookingDate <= @To";

                if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
                    query += " AND OrderStatus=@Status";

                SqlCommand cmd = new SqlCommand(query, con);

                if (!string.IsNullOrEmpty(txtFrom.Text))
                    cmd.Parameters.AddWithValue("@From", txtFrom.Text);

                if (!string.IsNullOrEmpty(txtTo.Text))
                    cmd.Parameters.AddWithValue("@To", txtTo.Text);

                if (!string.IsNullOrEmpty(ddlStatus.SelectedValue))
                    cmd.Parameters.AddWithValue("@Status", ddlStatus.SelectedValue);

                SqlDataAdapter da = new SqlDataAdapter(cmd);

                DataTable dt = new DataTable();

                da.Fill(dt);

                GridView1.DataSource = dt;
                GridView1.DataBind();

                lblTotal.Text = dt.Rows.Count.ToString();

            }

        }

    }
}