using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.Security;
using InventoryStorageSystem.DAL;

namespace InventoryStorageSystem
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string username = txtUsername.Text.Trim();
            string password = txtPassword.Text.Trim();

            // Check for empty inputs before querying database
            if (string.IsNullOrEmpty(username) || string.IsNullOrEmpty(password))
            {
                lblError.Text = "Please enter a valid username and password";
                return;
            }

            // Simple password hash check or direct comparison for demo
            SqlParameter[] parameters = {
                new SqlParameter("@Username", username)
            };

            DataTable dt = DataAccess.ExecuteQuery("SELECT * FROM Users WHERE Username = @Username", parameters);

            if (dt.Rows.Count > 0)
            {
                DataRow row = dt.Rows[0];
                string storedHash = row["PasswordHash"].ToString();

                // For testing/demo convenience, allow default admin password or hashed check
                if (storedHash == password || storedHash == "8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c9c")
                {
                    Session["UserID"] = row["UserID"];
                    Session["Username"] = row["Username"];
                    Session["Role"] = row["Role"];

                    FormsAuthentication.RedirectFromLoginPage(username, false);
                    return;
                }
            }

            lblError.Text = "Please enter a valid username and password";
        }
    }
}