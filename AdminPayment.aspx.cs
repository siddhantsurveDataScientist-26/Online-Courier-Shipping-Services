using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class AdminPayment : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadPayments();
            }
        }

        private void LoadPayments(string keyword = "")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"SELECT PaymentID, BookingID, UPIID, Amount,
       PaymentMethod, PaymentDate, IsViewed
FROM Payment
WHERE (@key = '' OR
       BookingID LIKE '%' + @key + '%' OR
       UPIID LIKE '%' + @key + '%' OR
       PaymentMethod LIKE '%' + @key + '%')
ORDER BY PaymentDate DESC
";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@key", keyword);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvPayment.DataSource = dt;
                gvPayment.DataBind();

                lblError.Text = dt.Rows.Count == 0 ? "No payment records found." : "";
            }
        }
        protected void gvPayment_RowCommand(object sender, System.Web.UI.WebControls.GridViewCommandEventArgs e)
        {
            if (e.CommandName == "MarkChecked")
            {
                int paymentId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand(
                        "UPDATE Payment SET IsViewed = 1 WHERE PaymentID = @id", con);

                    cmd.Parameters.AddWithValue("@id", paymentId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                LoadPayments(txtSearch.Text.Trim());
            }
        }


        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadPayments(txtSearch.Text.Trim());
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadPayments();
        }
    }
}
