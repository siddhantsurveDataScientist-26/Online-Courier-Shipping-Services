using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class ContactUs : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMsg.Text = "";

                // ✅ Auto-fetch logged-in user details
                if (Session["UserID"] != null)
                {
                    txtName.Text = Session["UserName"]?.ToString();
                    txtEmail.Text = Session["UserEmail"]?.ToString();
                    txtPhone.Text = Session["UserPhone"]?.ToString();

                    // Optional (recommended)
                    txtEmail.ReadOnly = true;
                }
            }
        }

        protected void BtnSubmit_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            try
            {
                using (SqlConnection con = new SqlConnection(connStr))
                {
                    string query = @"INSERT INTO ContactMessages
                                     (Name, Email, Phone, Message, CreatedDate)
                                     VALUES
                                     (@Name, @Email, @Phone, @Message, @CreatedDate)";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@Name", txtName.Text.Trim());
                    cmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                    cmd.Parameters.AddWithValue("@Phone", txtPhone.Text.Trim());
                    cmd.Parameters.AddWithValue("@Message", txtMessage.Text.Trim());
                    cmd.Parameters.AddWithValue("@CreatedDate", DateTime.Now);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblMsg.Text = "Thank you! Your message has been sent.";
                lblMsg.ForeColor = System.Drawing.Color.Green;

                // ✅ Clear ONLY message
                txtMessage.Text = "";

                // ✅ Refill user details again
                if (Session["UserID"] != null)
                {
                    txtName.Text = Session["UserName"]?.ToString();
                    txtEmail.Text = Session["UserEmail"]?.ToString();
                    txtPhone.Text = Session["UserPhone"]?.ToString();
                }
            }
            catch (Exception)
            {
                lblMsg.Text = "Error submitting message. Please try again later.";
                lblMsg.ForeColor = System.Drawing.Color.Red;
            }
        }
    }
}
