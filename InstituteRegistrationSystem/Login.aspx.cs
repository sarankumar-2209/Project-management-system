using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Security;
using System.Web.UI;
using System.Diagnostics;

namespace InstituteRegistrationSystem
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (User.Identity.IsAuthenticated)
                {
                    Response.Redirect(GetRedirectUrlBasedOnRole());
                }
                else
                {
                    loginHeader.Attributes["class"] = "card-header text-white py-3";
                    loginHeader.Style["background"] = "linear-gradient(135deg, #3a7bd5, #00d2ff)";
                }
            }
        }

        protected void ddlRole_SelectedIndexChanged(object sender, EventArgs e)
        {
            ApplyRoleTheme(ddlRole.SelectedValue);
        }

        private void ApplyRoleTheme(string role)
        {
            loginHeader.Style["background"] = "";
            loginCard.Attributes["class"] = "card shadow-sm";
            btnLogin.CssClass = "btn btn-primary btn-lg fw-semibold py-2 px-5";

            switch (role)
            {
                case "Admin":
                    loginCard.Attributes["class"] += " admin-card";
                    loginHeader.Style["background"] = "linear-gradient(135deg, #4a6bdf, #6a8bef)";
                    btnLogin.CssClass = "btn admin-btn btn-lg fw-semibold py-2 px-5";
                    break;
                case "ProjectManager":
                    loginCard.Attributes["class"] += " pm-card";
                    loginHeader.Style["background"] = "linear-gradient(135deg, #2c9a7a, #4cba9a)";
                    btnLogin.CssClass = "btn pm-btn btn-lg fw-semibold py-2 px-5";
                    break;
                case "TeamLead":
                    loginCard.Attributes["class"] += " tl-card";
                    loginHeader.Style["background"] = "linear-gradient(135deg, #e67e22, #ff9e42)";
                    btnLogin.CssClass = "btn tl-btn btn-lg fw-semibold py-2 px-5";
                    break;
                case "TeamMember":
                    loginCard.Attributes["class"] += " tm-card";
                    loginHeader.Style["background"] = "linear-gradient(135deg, #7e57c2, #9e77e2)";
                    btnLogin.CssClass = "btn tm-btn btn-lg fw-semibold py-2 px-5";
                    break;
                default:
                    loginHeader.Style["background"] = "linear-gradient(135deg, #3a7bd5, #00d2ff)";
                    break;
            }
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string email = txtEmail.Text;
            string password = FormsAuthentication.HashPasswordForStoringInConfigFile(txtPassword.Text, "SHA256");
            string selectedRole = ddlRole.SelectedValue;

            if (string.IsNullOrEmpty(selectedRole))
            {
                ShowErrorMessage("Please select your role");
                return;
            }

            string query = @"SELECT u.UserID, u.Email, u.Role, u.IsActive 
                           FROM Users u 
                           INNER JOIN Institutes i ON u.InstituteID = i.InstituteID
                           WHERE u.Email = @Email AND u.PasswordHash = @Password AND u.Role = @Role";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Password", password);
                cmd.Parameters.AddWithValue("@Role", selectedRole);

                try
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        if (!Convert.ToBoolean(reader["IsActive"]))
                        {
                            ShowErrorMessage("Account not activated. Please check your email for activation link.");
                            return;
                        }

                        // Create authentication ticket
                        FormsAuthenticationTicket ticket = new FormsAuthenticationTicket(
                            version: 1,
                            name: email,
                            issueDate: DateTime.Now,
                            expiration: DateTime.Now.AddMinutes(30),
                            isPersistent: false, // Removed remember me functionality
                            userData: reader["Role"].ToString(),
                            cookiePath: FormsAuthentication.FormsCookiePath);

                        string encryptedTicket = FormsAuthentication.Encrypt(ticket);

                        // Create cookie
                        HttpCookie authCookie = new HttpCookie(
                            FormsAuthentication.FormsCookieName,
                            encryptedTicket)
                        {
                            HttpOnly = true,
                            Secure = FormsAuthentication.RequireSSL,
                            Path = FormsAuthentication.FormsCookiePath
                        };

                        Response.Cookies.Add(authCookie);

                        // Redirect to appropriate page
                        string redirectUrl = GetRedirectUrlBasedOnRole(reader["Role"].ToString());
                        Response.Redirect(redirectUrl, false);
                        Context.ApplicationInstance.CompleteRequest();
                        return;
                    }
                    else
                    {
                        ShowErrorMessage("Invalid credentials for selected role.");
                    }
                }
                catch (Exception ex)
                {
                    ShowErrorMessage("An error occurred during login. Please try again.");
                    Debug.WriteLine($"Login error: {ex.Message}");
                }
            }
        }

        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "alert alert-danger";
            lblMessage.Visible = true;
        }

        private string GetRedirectUrlBasedOnRole(string role = null)
        {
            if (role == null && User.Identity.IsAuthenticated)
            {
                FormsIdentity identity = (FormsIdentity)User.Identity;
                role = identity.Ticket.UserData;
            }

            switch (role)
            {
                case "Admin":
                    return "~/Admin/AdminDashboard.aspx";
                case "ProjectManager":
                    return "~/ProjectManager/Dashboard.aspx";
                case "TeamLead":
                    return "~/TeamLead/Dashboard.aspx";
                case "TeamMember":
                    return "~/TeamMember/Dashboard.aspx";
                default:
                    return "~/Default.aspx";
            }
        }
    }
}