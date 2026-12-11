using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Online_Courier_Shipping
{
    public partial class MFeedback : System.Web.UI.Page
    {
        // Connection string from web.config
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMsg.Text = "";

                // Check if user logged in
                if (Session["UserID"] == null)
                {
                    Response.Redirect("Login.aspx");
                    return;
                }

                // Get session values
                txtName.Text = Session["UserName"].ToString();
                txtEmail.Text = Session["UserEmail"].ToString();

                // Fetch phone from database
                string userId = Session["UserID"].ToString();

                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "SELECT PhoneNumber FROM Users WHERE UserID=@UserID";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@UserID", userId);

                    con.Open();
                    object phone = cmd.ExecuteScalar();
                    con.Close();

                    if (phone != null)
                    {
                        txtPhone.Text = phone.ToString();
                    }
                }

                // Make readonly
                txtName.ReadOnly = true;
                txtEmail.ReadOnly = true;
                txtPhone.ReadOnly = true;
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string category = ddlCategory.SelectedValue;
            string rating = rblRating.SelectedValue;
            string message = txtMessage.Text.Trim();

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO Feedbacks 
                                    (FullName, Email, Phone, Category, Rating, Message, CreatedDate)
                                     VALUES
                                    (@FullName, @Email, @Phone, @Category, @Rating, @Message, @CreatedDate)";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@FullName", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    cmd.Parameters.AddWithValue("@Category", category);
                    cmd.Parameters.AddWithValue("@Rating", rating);
                    cmd.Parameters.AddWithValue("@Message", message);
                    cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                lblMsg.Text = "Thank you! Your feedback has been submitted successfully.";
                lblMsg.ForeColor = System.Drawing.Color.Green;

                // Clear form fields
                txtName.Text = txtEmail.Text = txtPhone.Text = txtMessage.Text = "";
                ddlCategory.SelectedIndex = 0;
                rblRating.ClearSelection();
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error submitting feedback. Please try again later.";
                lblMsg.ForeColor = System.Drawing.Color.Red;

                // Optional: log exception to file/db
                Console.WriteLine("Feedback Error: " + ex.Message);
            }
        }
    }
}
