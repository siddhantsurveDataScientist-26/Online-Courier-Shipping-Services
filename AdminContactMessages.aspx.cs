using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Online_Courier_Shipping
{
    public partial class AdminContactMessages : System.Web.UI.Page
    {
        string cs = ConfigurationManager
            .ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadMessages();
            }
        }

        // ================= LOAD =================
        void LoadMessages(string key = "")
        {
            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = @"
                SELECT Id, Name, Email, Phone, Message,
                       CreatedDate,
                       ISNULL(IsViewed,0) AS IsViewed
                FROM ContactMessages
                WHERE (@k = ''
                       OR Name LIKE '%' + @k + '%'
                       OR Email LIKE '%' + @k + '%'
                       OR Phone LIKE '%' + @k + '%')
                ORDER BY CreatedDate DESC";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@k", key);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                gvContact.DataSource = dt;
                gvContact.DataBind();
            }
        }

        // ================= SEARCH =================
        protected void btnSearch_Click(object sender, EventArgs e)
        {
            LoadMessages(txtSearch.Text.Trim());
        }

        // ================= RESET =================
        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtSearch.Text = "";
            LoadMessages();
        }

        // ================= CHECK CLICK =================
        protected void gvContact_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "Check")
            {
                int id = Convert.ToInt32(e.CommandArgument);

                using (SqlConnection con = new SqlConnection(cs))
                {
                    SqlCommand cmd = new SqlCommand(
                        "UPDATE ContactMessages SET IsViewed = 1 WHERE Id = @id",
                        con);

                    cmd.Parameters.AddWithValue("@id", id);
                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                LoadMessages();
            }
        }

        // ================= HIGHLIGHT NEW =================
        protected void gvContact_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                bool viewed = Convert.ToBoolean(
                    DataBinder.Eval(e.Row.DataItem, "IsViewed"));

                if (!viewed)
                {
                    e.Row.CssClass = "new-row";
                }
            }
        }
    }
}
