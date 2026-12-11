using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class MyOrders : System.Web.UI.Page
    {
        string connStr = ConfigurationManager
            .ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Ensure user is logged in
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadOrders();
            }
        }

        private void LoadOrders(string keyword = "")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                SELECT 
                    BookingID,
                    Content,
                    ParcelValue,
                    BookingDate,
                    OrderStatus
                FROM Booking
                WHERE SenderEmail = @email
                  AND (
                        @key = '' OR
                        CAST(BookingID AS NVARCHAR) LIKE '%' + @key + '%' OR
                        Content LIKE '%' + @key + '%'
                      )
                ORDER BY BookingDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@email", Session["UserEmail"].ToString());
                cmd.Parameters.AddWithValue("@key", keyword);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            lblError.Text = "";

            if (string.IsNullOrWhiteSpace(txtSearch.Text))
            {
                lblError.Text = "Please enter Order ID or Content to search.";
                LoadOrders();
                return;
            }

            LoadOrders(txtSearch.Text.Trim());
        }

        protected void btnClear_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            lblError.Text = "";
            LoadOrders();
        }
    }
}
