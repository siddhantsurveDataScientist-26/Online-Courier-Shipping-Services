using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI.WebControls;

namespace Online_Courier_Shipping
{
    public partial class AdminFeedback : System.Web.UI.Page
    {
        string connStr = ConfigurationManager
            .ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadFeedbacks();
            }
        }

        private void LoadFeedbacks(string keyword = "")
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = @"
                    SELECT 
                        Id, FullName, Email, Phone, Category,
                        Rating, Message, CreatedDate,
                        ISNULL(IsChecked, 0) AS IsChecked
                    FROM Feedbacks
                    WHERE (@key = '' OR
                           FullName LIKE '%' + @key + '%' OR
                           Email LIKE '%' + @key + '%')
                    ORDER BY CreatedDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@key", keyword);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvFeedbacks.DataSource = dt;
                gvFeedbacks.DataBind();
            }
        }

        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadFeedbacks(txtSearch.Text.Trim());
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadFeedbacks();
        }

        protected void gvFeedbacks_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Check")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                MarkAsChecked(id);
                LoadFeedbacks(txtSearch.Text.Trim());
            }
        }

        private void MarkAsChecked(int id)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "UPDATE Feedbacks SET IsChecked = 1 WHERE Id = @Id";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Id", id);
                con.Open();
                cmd.ExecuteNonQuery();
            }
        }
    }
}
