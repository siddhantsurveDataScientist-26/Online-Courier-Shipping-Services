using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Courier_Shipping
{
    public partial class AdminReschedule : System.Web.UI.Page
    {
        string cs = ConfigurationManager
            .ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadReschedule();
            }
        }

        // ================= LOAD DATA =================
        void LoadReschedule(string key = "")
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
                SELECT RescheduleID, BookingID, SenderName,
                       SenderPhone, SenderAddress,
                       RescheduleDate, RescheduleTime,
                       ISNULL(IsViewed,0) AS IsViewed
                FROM RescheduleParcel
                WHERE (@k = ''
                       OR CAST(BookingID AS NVARCHAR) LIKE '%' + @k + '%'
                       OR SenderName LIKE '%' + @k + '%'
                       OR SenderPhone LIKE '%' + @k + '%')
                ORDER BY CreatedOn DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@k", key);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvReschedule.DataSource = dt;
                gvReschedule.DataBind();
            }
        }

        // ================= SEARCH =================
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadReschedule(txtSearch.Text.Trim());
        }

        // ================= RESET =================
        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadReschedule();
        }

        // ================= MANUAL CHECK =================
        protected void gvReschedule_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Check")
            {
                int id = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand(
                        "UPDATE RescheduleParcel SET IsViewed = 1 WHERE RescheduleID = @id",
                        con);

                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                LoadReschedule();
            }
        }

        // ================= ROW HIGHLIGHT =================
        protected void gvReschedule_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                bool isViewed = Convert.ToBoolean(
                    DataBinder.Eval(e.Row.DataItem, "IsViewed"));

                if (!isViewed)
                {
                    e.Row.BackColor =
                        System.Drawing.ColorTranslator.FromHtml("#fff3cd");
                }
            }
        }
    }
}
