using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web;
using System.Web.UI;

namespace InstituteRegistrationSystem
{
    public partial class Activation : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!string.IsNullOrEmpty(Request.QueryString["email"]))
                {
                    txtEmail.Text = HttpUtility.UrlDecode(Request.QueryString["email"]);
                }
                else
                {
                    // If no email in query string, redirect to registration
                    Response.Redirect("~/Register.aspx");
                }
            }
        }

        protected void btnActivate_Click(object sender, EventArgs e)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string email = txtEmail.Text.Trim();
            string activationKey = txtActivationKey.Text.Trim();

            // First check if the activation key matches what's in the database
            if (!IsActivationKeyValid(email, activationKey))
            {
                ShowMessage("Invalid activation key. Please check your email and try again.", "danger");
                LogActivation(email, false);
                return;
            }

            // Then check if account is already active
            if (IsAccountActive(email))
            {
                ShowMessage("Your account is already activated. Please login.", "success");
                Response.AddHeader("REFRESH", "3;URL=Login.aspx");
                return;
            }

            // If we get here, the key is valid and account isn't active yet
            string query = @"UPDATE Users SET IsActive = 1, ActivationKey = NULL 
                   WHERE Email = @Email AND ActivationKey = @ActivationKey";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@ActivationKey", activationKey);

                try
                {
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        ShowMessage("Account activated successfully! You will be redirected to login page shortly.", "success");
                        LogActivation(email, true);
                        Response.AddHeader("REFRESH", "3;URL=Login.aspx");
                    }
                    else
                    {
                        ShowMessage("Activation failed. Please try again.", "danger");
                        LogActivation(email, false);
                    }
                }
                catch (SqlException ex)
                {
                    ShowMessage("An error occurred during activation. Please try again later.", "danger");
                    LogError(ex, "Activation failed for email: " + email);
                }
            }
        }

        private bool IsActivationKeyValid(string email, string activationKey)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string query = "SELECT COUNT(1) FROM Users WHERE Email = @Email AND ActivationKey = @ActivationKey";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@ActivationKey", activationKey);
                con.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }

        private bool IsAccountActive(string email)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string query = "SELECT IsActive FROM Users WHERE Email = @Email AND ActivationKey IS NULL";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                con.Open();
                object result = cmd.ExecuteScalar();

                // If no record found or IsActive is false
                if (result == null || result == DBNull.Value)
                    return false;

                return Convert.ToBoolean(result);
            }
        }

        private void LogActivation(string email, bool success)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string query = @"INSERT INTO ActivationLogs (Email, ActivationDate, Success, IPAddress)
                           VALUES (@Email, GETDATE(), @Success, @IPAddress)";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);
                cmd.Parameters.AddWithValue("@Success", success);
                cmd.Parameters.AddWithValue("@IPAddress", Request.UserHostAddress);

                con.Open();
                cmd.ExecuteNonQuery();
            }
        }

        private void LogError(SqlException ex, string message)
        {
            // Implement your error logging here
            // Could write to a log file or database error table
        }

        private void ShowMessage(string message, string type)
        {
            pnlMessage.Visible = true;
            litMessage.Text = message;

            // Remove all alert classes first
            pnlMessage.CssClass = pnlMessage.CssClass.Replace("alert-success", "");
            pnlMessage.CssClass = pnlMessage.CssClass.Replace("alert-danger", "");
            pnlMessage.CssClass = pnlMessage.CssClass.Replace("alert-warning", "");
            pnlMessage.CssClass = pnlMessage.CssClass.Replace("alert-info", "");

            // Add the appropriate class
            pnlMessage.CssClass += $" alert alert-{type}";
        }
    }
}