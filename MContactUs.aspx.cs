using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Online_Courier_Shipping
{
    public partial class MContactUs : System.Web.UI.Page
    {
        // Connection string from web.config
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMsg.Text = "";

                // Check if user logged in
                if (Session["UserID"] != null)
                {
                    txtName.Text = Session["UserName"].ToString();
                    txtEmail.Text = Session["UserEmail"].ToString();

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
        }

        protected void BtnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string name = txtName.Text.Trim();
            string email = txtEmail.Text.Trim();
            string phone = txtPhone.Text.Trim();
            string message = txtMessage.Text.Trim();

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = "INSERT INTO ContactMessages (Name, Email, Phone, Message, CreatedDate) " +
                                   "VALUES (@Name, @Email, @Phone, @Message, @CreatedDate)";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Name", name);
                    cmd.Parameters.AddWithValue("@Email", email);
                    cmd.Parameters.AddWithValue("@Phone", phone);
                    cmd.Parameters.AddWithValue("@Message", message);
                    cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

                    con.Open();
                    cmd.ExecuteNonQuery();
                    con.Close();
                }

                lblMsg.Text = "Thank you! Your message has been sent.";
                lblMsg.ForeColor = System.Drawing.Color.Green;

                // Clear all fields after successful submission
                txtName.Text = txtEmail.Text = txtPhone.Text = txtMessage.Text = "";
            }
            catch (Exception ex)
            {
                lblMsg.Text = "Error submitting message. Please try again later.";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                // Optional: log error to file or database
                Console.WriteLine("ContactUs Error: " + ex.Message);
            }
        }
    }
}
