using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class MyProfile : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // 🔐 Session protection
            if (Session["UserID"] == null)
            {
                Response.Redirect("Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                LoadProfile();
            }
        }

        private void LoadProfile()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "SELECT * FROM Users WHERE UserID=@UserID";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    lblName.Text = dr["Name"].ToString();
                    lblEmail.Text = dr["Email"].ToString();
                    lblDOB.Text = Convert.ToDateTime(dr["DOB"]).ToString("dd-MMM-yyyy");
                    lblPhone.Text = dr["PhoneNumber"].ToString();
                    lblAadhaar.Text = dr["AadhaarNumber"].ToString();
                    lblAddress.Text = dr["Address"].ToString();
                }
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                lblMsg.Text = "New password and confirm password do not match!";
                lblMsg.ForeColor = System.Drawing.Color.Red;
                return;
            }

            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "UPDATE Users SET Password=@NewPassword WHERE UserID=@UserID AND Password=@OldPassword";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@NewPassword", txtNewPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@OldPassword", txtOldPassword.Text.Trim());
                cmd.Parameters.AddWithValue("@UserID", Session["UserID"]);

                con.Open();
                int updated = cmd.ExecuteNonQuery();

                if (updated > 0)
                {
                    lblMsg.Text = "Password updated successfully!";
                    lblMsg.ForeColor = System.Drawing.Color.Green;

                    txtOldPassword.Text = txtNewPassword.Text = txtConfirmPassword.Text = "";
                }
                else
                {
                    lblMsg.Text = "Old password is incorrect!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                }
            }
        }
    }
}
