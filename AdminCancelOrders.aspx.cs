using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Courier_Shipping
{
    public partial class AdminCancelOrders : System.Web.UI.Page
    {
        string cs = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack) LoadData();
        }

        void LoadData(string key = "")
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string q = @"SELECT CancelID, BookingID, SenderName,
                            CancelReason, CancelDate,
                            ISNULL(IsViewed,0) IsViewed
                            FROM CancelBooking
                            WHERE (@k='' OR BookingID LIKE '%'+@k+'%'
                            OR SenderName LIKE '%'+@k+'%')
                            ORDER BY CancelDate DESC";

                SqlCommand cmd = new SqlCommand(q, con);
                cmd.Parameters.AddWithValue("@k", key);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvCancel.DataSource = dt;
                gvCancel.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadData(txtSearch.Text.Trim());
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadData();
        }

        protected void gvCancel_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Check")
            {
                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand(
                        "UPDATE CancelBooking SET IsViewed=1 WHERE CancelID=@id", con);
                    cmd.Parameters.AddWithValue("@id", e.CommandArgument);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }
                LoadData();
            }
        }

        protected void gvCancel_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow &&
                !(bool)DataBinder.Eval(e.Row.DataItem, "IsViewed"))
            {
                e.Row.CssClass = "new";
            }
        }
    }
}
