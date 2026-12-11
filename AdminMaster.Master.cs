using System;
using System.Configuration;
using System.Data.SqlClient;

namespace Online_Courier_Shipping
{
    public partial class AdminMaster : System.Web.UI.MasterPage
    {
        string cs = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // ✅ CHECK ADMIN SESSION (USING EXISTING LOGIN LOGIC)
            if (Session["AdminID"] == null)
            {
                Response.Redirect("AdminLogin.aspx");
            }
        }

        protected void btnChangePassword_Click(object sender, EventArgs e)
        {
            lblPwdMsg.ForeColor = System.Drawing.Color.Red;

            // ✅ BASIC VALIDATION
            if (string.IsNullOrWhiteSpace(txtOldPassword.Text) ||
                string.IsNullOrWhiteSpace(txtNewPassword.Text) ||
                string.IsNullOrWhiteSpace(txtConfirmPassword.Text))
            {
                lblPwdMsg.Text = "All fields are required.";
                return;
            }

            if (txtNewPassword.Text != txtConfirmPassword.Text)
            {
                lblPwdMsg.Text = "New password and confirm password do not match.";
                return;
            }

            // ✅ ADMIN NAME FROM SESSION (NO LOGIN PAGE CHANGE)
            string adminName = Session["AdminID"].ToString();

            using (SqlConnection con = new SqlConnection(cs))
            {
                con.Open();

                // ✅ VERIFY OLD PASSWORD
                SqlCommand checkCmd = new SqlCommand(
                    "SELECT COUNT(*) FROM Admins WHERE AdminName=@name AND Password=@oldPwd",
                    con);

                checkCmd.Parameters.AddWithValue("@name", adminName);
                checkCmd.Parameters.AddWithValue("@oldPwd", txtOldPassword.Text);

                int exists = Convert.ToInt32(checkCmd.ExecuteScalar());

                if (exists == 0)
                {
                    lblPwdMsg.Text = "Current password is incorrect.";
                    return;
                }

                // ✅ UPDATE PASSWORD
                SqlCommand updateCmd = new SqlCommand(
                    "UPDATE Admins SET Password=@newPwd WHERE AdminName=@name",
                    con);

                updateCmd.Parameters.AddWithValue("@newPwd", txtNewPassword.Text);
                updateCmd.Parameters.AddWithValue("@name", adminName);

                updateCmd.ExecuteNonQuery();

                lblPwdMsg.ForeColor = System.Drawing.Color.Green;
                lblPwdMsg.Text = "Password updated successfully.";

                // clear fields
                txtOldPassword.Text = "";
                txtNewPassword.Text = "";
                txtConfirmPassword.Text = "";
            }
        }
    }
}
