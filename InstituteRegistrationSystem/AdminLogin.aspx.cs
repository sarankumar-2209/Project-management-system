using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Security;
using System.Web.UI;

namespace InstituteRegistrationSystem
{
    public partial class AdminLogin : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack && User.Identity.IsAuthenticated)
            {
                var ticket = FormsAuthentication.Decrypt(Context.User.Identity.Name);
                if (ticket != null && ticket.UserData == "Admin")
                {
                    Response.Redirect("~/Admin/Dashboard.aspx");
                }
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string email = txtEmail.Text.Trim();
            string passwordHash = GetSha1Hash(txtPassword.Text.Trim());

            string query = @"SELECT UserID, Email, IsActive 
                             FROM Users 
                             WHERE Email = @Email AND PasswordHash = @Password AND Role = 'Admin'";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", passwordHash);

                try
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        if (!Convert.ToBoolean(reader["IsActive"]))
                        {
                            ShowMessage("Account is inactive. Please contact the super administrator.", "danger");
                            return;
                        }

                        FormsAuthenticationTicket ticket = new FormsAuthenticationTicket(
                            1,
                            email,
                            DateTime.Now,
                            DateTime.Now.AddMinutes(30),
                            false, // No Remember Me
                            "Admin"
                        );

                        string encryptedTicket = FormsAuthentication.Encrypt(ticket);
                        HttpCookie authCookie = new HttpCookie(FormsAuthentication.FormsCookieName, encryptedTicket);
                        Response.Cookies.Add(authCookie);

                        Response.Redirect("~/Admin/Dashboard.aspx");
                    }
                    else
                    {
                        ShowMessage("Invalid admin credentials", "danger");
                    }
                }
                catch (Exception ex)
                {
                    ShowMessage("Error during login: " + ex.Message, "danger");
                }
            }
        }

        private void ShowMessage(string message, string type)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = $"alert alert-{type}";
            lblMessage.Style["display"] = "block";
        }

        private string GetSha1Hash(string input)
        {
            using (SHA1 sha1 = SHA1.Create())
            {
                byte[] data = sha1.ComputeHash(Encoding.UTF8.GetBytes(input));
                StringBuilder sb = new StringBuilder();
                foreach (byte b in data)
                {
                    sb.Append(b.ToString("x2"));
                }
                return sb.ToString();
            }
        }
    }
}
