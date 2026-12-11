using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Courier_Shipping
{
    public partial class ConfirmOrders : System.Web.UI.Page
    {
        string cs = ConfigurationManager
            .ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadOrders();
        }

        void LoadOrders(string key = "")
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = @"
SELECT 
    BookingID,
    SenderName,
    SenderAddress,
    SenderPhone,
    SenderEmail,
    ReceiverName,
    ReceiverAddress,
    ReceiverPhone,
    ReceiverEmail,
    Weight,
    Height,
    Length,
    Breadth,
    ParcelValue,
    Content,
    Distance,
    BookingDate,
    ISNULL(IsViewed,0) AS IsViewed,
    ISNULL(OrderStatus,'Pending') AS OrderStatus
FROM Booking
WHERE (@k='' 
   OR CAST(BookingID AS NVARCHAR) LIKE '%'+@k+'%'
   OR SenderName LIKE '%'+@k+'%'
   OR SenderPhone LIKE '%'+@k+'%'
   OR ReceiverName LIKE '%'+@k+'%')
ORDER BY BookingDate DESC";


                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@k", key);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvOrders.DataSource = dt;
                gvOrders.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadOrders(txtSearch.Text.Trim());
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadOrders();
        }

        protected void gvOrders_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Deliver")
            {
                int bookingId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string q = @"
                    UPDATE Booking
                    SET OrderStatus='Delivered', IsViewed=1
                    WHERE BookingID=@id";

                    SqlCommand cmd = new SqlCommand(q, con);
                    cmd.Parameters.AddWithValue("@id", bookingId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                LoadOrders();
            }
        }

        protected void gvOrders_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                object isViewedObj = DataBinder.Eval(e.Row.DataItem, "IsViewed");

                bool isViewed = false;

                if (isViewedObj != DBNull.Value && isViewedObj != null)
                {
                    isViewed = Convert.ToBoolean(isViewedObj);
                }

                // Example: highlight new orders
                if (!isViewed)
                {
                    e.Row.BackColor = System.Drawing.ColorTranslator.FromHtml("#fff4e5");
                }
            }
        }

    }
}
