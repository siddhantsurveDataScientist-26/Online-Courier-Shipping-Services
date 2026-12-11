using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Courier_Shipping
{
    public partial class AdminInvoices : System.Web.UI.Page
    {
        string connStr = ConfigurationManager
            .ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
                LoadInvoices();
        }

        private void LoadInvoices(string keyword = "")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
SELECT InvoiceID, BookingID, PaymentID, Amount, InvoiceDate,
       ISNULL(IsViewed,0) AS IsViewed
FROM InvoiceData
WHERE (@key = '' 
       OR CAST(InvoiceID AS NVARCHAR) LIKE '%' + @key + '%'
       OR CAST(BookingID AS NVARCHAR) LIKE '%' + @key + '%'
       OR CAST(PaymentID AS NVARCHAR) LIKE '%' + @key + '%')
ORDER BY InvoiceDate DESC";


                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@key", keyword);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvInvoices.DataSource = dt;
                gvInvoices.DataBind();
            }
        }
        protected void gvInvoices_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "MarkViewed")
            {
                int invoiceId = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    SqlCommand cmd = new SqlCommand(
                        "UPDATE InvoiceData SET IsViewed = 1 WHERE InvoiceID = @id", con);

                    cmd.Parameters.AddWithValue("@id", invoiceId);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                LoadInvoices(txtSearch.Text.Trim());
            }
        }



        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadInvoices(txtSearch.Text.Trim());
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadInvoices();
        }
    }
}
