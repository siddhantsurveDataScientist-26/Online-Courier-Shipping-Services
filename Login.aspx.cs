using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace Online_Courier_Shipping
{
    public partial class Login : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["CourierDBH"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                lblMsg.Text = "";
                rvDOB.MaximumValue = DateTime.Now.ToString("yyyy-MM-dd");
            }
        }

        // ================= USER LOGIN =================
        protected void btnUserLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string email = txtUserEmail.Text.Trim();
            string password = txtUserPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // 🔹 CHANGED COUNT(*) → SELECT UserID, Name
                string query = "SELECT UserID, Name FROM Users WHERE Email=@Email AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    // 🔹 ONLY ADDITION (SESSION)
                    Session["UserID"] = dr["UserID"];
                    Session["UserName"] = dr["Name"];
                    Session["UserEmail"] = email;

                    lblMsg.Text = "User Login Successful!";
                    lblMsg.ForeColor = System.Drawing.Color.LightGreen;

                    txtUserEmail.Text = "";
                    txtUserPassword.Text = "";

                    Response.Redirect("MHome.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else
                {
                    lblMsg.Text = "Invalid email or password!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    txtUserPassword.Text = "";
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "showUserTab",
                    "showTab('userLogin', document.querySelectorAll('.tab-btn')[0]);", true);
            }
        }

        // ================= ADMIN LOGIN =================
        protected void btnAdminLogin_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string adminID = txtAdminID.Text.Trim();
            string password = txtAdminPassword.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                // 🔹 SAME LOGIC, JUST STORE SESSION
                string query = "SELECT AdminName FROM Admins WHERE AdminName=@AdminID AND Password=@Password";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@AdminID", adminID);
                cmd.Parameters.AddWithValue("@Password", password);

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();

                if (dr.Read())
                {
                    Session["AdminID"] = adminID;
                    Session["IsAdmin"] = true;

                    lblMsg.Text = "Admin Login Successful!";
                    lblMsg.ForeColor = System.Drawing.Color.LightGreen;

                    txtAdminID.Text = "";
                    txtAdminPassword.Text = "";

                    Response.Redirect("AdminDashboard.aspx", false);
                    Context.ApplicationInstance.CompleteRequest();
                }
                else
                {
                    lblMsg.Text = "Invalid Admin ID or password!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;
                    txtAdminPassword.Text = "";
                }

                ScriptManager.RegisterStartupScript(this, this.GetType(), "showAdminTab",
                    "showTab('adminLogin', document.querySelectorAll('.tab-btn')[1]);", true);
            }
        }

        // ================= USER REGISTRATION (UNCHANGED) =================
        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if (!Page.IsValid) return;

            string name = regName.Text.Trim();
            string address = regAddress.Text.Trim();
            string dob = regDOB.Text.Trim();
            string phone = regPhone.Text.Trim();
            string aadhaar = regAadhaar.Text.Trim();
            string password = regPassword.Text.Trim();
            string email = regEmail.Text.Trim();

            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand check = new SqlCommand(
                    "SELECT COUNT(*) FROM Users WHERE Email=@Email OR AadhaarNumber=@Aadhaar", con);
                check.Parameters.AddWithValue("@Email", email);
                check.Parameters.AddWithValue("@Aadhaar", aadhaar);

                con.Open();
                int exists = (int)check.ExecuteScalar();
                con.Close();

                if (exists > 0)
                {
                    lblMsg.Text = "Email or Aadhaar already registered!";
                    lblMsg.ForeColor = System.Drawing.Color.Red;

                    ScriptManager.RegisterStartupScript(this, this.GetType(), "stayOnRegister",
                        "showTab('registerUser', document.querySelectorAll('.tab-btn')[2]);", true);
                    return;
                }

                SqlCommand cmd = new SqlCommand(
                    "INSERT INTO Users (Name, Address, DOB, PhoneNumber, AadhaarNumber, Email, Password) " +
                    "VALUES (@Name, @Address, @DOB, @Phone, @Aadhaar, @Email, @Password)", con);

                cmd.Parameters.AddWithValue("@Name", name);
                cmd.Parameters.AddWithValue("@Address", address);
                cmd.Parameters.AddWithValue("@DOB", dob);
                cmd.Parameters.AddWithValue("@Phone", phone);
                cmd.Parameters.AddWithValue("@Aadhaar", aadhaar);
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);

                con.Open();
                cmd.ExecuteNonQuery();
                con.Close();
            }

            lblMsg.Text = "Registration Successful! You can now login.";
            lblMsg.ForeColor = System.Drawing.Color.LightGreen;

            regName.Text = regAddress.Text = regDOB.Text = regPhone.Text =
            regAadhaar.Text = regPassword.Text = regConfirmPassword.Text = regEmail.Text = "";

            txtUserEmail.Text = txtUserPassword.Text = "";
            txtAdminID.Text = txtAdminPassword.Text = "";

            ScriptManager.RegisterStartupScript(this, this.GetType(), "switchToUserLogin",
                "showTab('userLogin', document.querySelectorAll('.tab-btn')[0]);", true);
        }
    }
}
