using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Net;
using System.Net.Mail;
using System.Security.Cryptography;
using System.Text;
using System.Web;
using System.Web.Security;
using System.Web.UI;

namespace InstituteRegistrationSystem
{
    public partial class ForgotPassword : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialize controls
                verificationSection.Visible = false;
                btnResetPassword.Visible = false;
            }
        }

        protected void btnSendCode_Click(object sender, EventArgs e)
        {
            string email = txtEmail.Text.Trim();
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;

            // Check if email exists in database
            string query = "SELECT UserID, Email FROM Users WHERE Email = @Email";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email);

                try
                {
                    con.Open();
                    SqlDataReader reader = cmd.ExecuteReader();

                    if (reader.Read())
                    {
                        // Generate a 6-digit verification code
                        string verificationCode = GenerateVerificationCode();

                        // Store the code in session with expiration (5 minutes from now)
                        Session["VerificationCode"] = verificationCode;
                        Session["VerificationCodeExpiry"] = DateTime.Now.AddMinutes(5);
                        Session["UserEmail"] = email;

                        // Send email with verification code
                        if (SendVerificationEmail(email, verificationCode))
                        {
                            // Show verification section
                            verificationSection.Visible = true;
                            btnSendCode.Visible = false;
                            btnResetPassword.Visible = true;


                            // Updated message with perfect spacing
                            lblMessage.Text = $@"<p>A verification code has been sent to <span class='email-address'>{email}</span>.</p>
                     <p>Please check your inbox (and spam folder).</p>";
                            lblMessage.CssClass = "alert alert-success";
                            lblMessage.Visible = true;
                        }
                        else
                        {
                            lblMessage.Text = "Failed to send verification email. Please try again later.";
                            lblMessage.CssClass = "alert alert-danger";
                            lblMessage.Visible = true;
                        }
                    }
                    else
                    {
                        lblMessage.Text = "Email address not found in our system.";
                        lblMessage.CssClass = "alert alert-danger";
                        lblMessage.Visible = true;
                    }
                }
                catch (Exception ex)
                {
                    lblMessage.Text = "An error occurred. Please try again.";
                    lblMessage.CssClass = "alert alert-danger";
                    lblMessage.Visible = true;
                    // Log the error
                    System.Diagnostics.Debug.WriteLine($"Error in btnSendCode_Click: {ex.ToString()}");
                }
            }
        }

        protected void btnResetPassword_Click(object sender, EventArgs e)
        {
            string email = Session["UserEmail"]?.ToString();
            string verificationCode = Session["VerificationCode"]?.ToString();
            DateTime? codeExpiry = Session["VerificationCodeExpiry"] as DateTime?;

            string enteredCode = txtVerificationCode.Text.Trim();
            string newPassword = txtNewPassword.Text;
            string confirmPassword = txtConfirmPassword.Text;

            // Validate inputs
            if (string.IsNullOrEmpty(email) || string.IsNullOrEmpty(verificationCode) || !codeExpiry.HasValue)
            {
                ShowErrorMessage("Invalid password reset request. Please start the process again.");
                return;
            }

            if (newPassword != confirmPassword)
            {
                ShowErrorMessage("Passwords do not match.");
                return;
            }

            if (!IsPasswordValid(newPassword))
            {
                ShowErrorMessage("Password must be at least 8 characters with 1 uppercase, 1 lowercase, and 1 number.");
                return;
            }

            if (DateTime.Now > codeExpiry.Value)
            {
                ShowErrorMessage("Verification code has expired. Please request a new one.");
                return;
            }

            if (enteredCode != verificationCode)
            {
                ShowErrorMessage("Invalid verification code.");
                return;
            }

            // All validations passed - update password
            UpdatePassword(email, newPassword);
        }

        private void UpdatePassword(string email, string newPassword)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string hashedPassword = FormsAuthentication.HashPasswordForStoringInConfigFile(newPassword, "SHA256");

            string updateQuery = "UPDATE Users SET PasswordHash = @PasswordHash WHERE Email = @Email";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(updateQuery, con))
            {
                cmd.Parameters.AddWithValue("@PasswordHash", hashedPassword);
                cmd.Parameters.AddWithValue("@Email", email);

                try
                {
                    con.Open();
                    int rowsAffected = cmd.ExecuteNonQuery();

                    if (rowsAffected > 0)
                    {
                        // Clear session variables
                        Session.Remove("VerificationCode");
                        Session.Remove("VerificationCodeExpiry");
                        Session.Remove("UserEmail");

                        ShowSuccessMessage("Password updated successfully. You can now login with your new password.");

                        // Hide verification section and show success message
                        verificationSection.Visible = false;
                        btnResetPassword.Visible = false;
                        btnSendCode.Visible = true;
                    }
                    else
                    {
                        ShowErrorMessage("Failed to update password. Please try again.");
                    }
                }
                catch (Exception ex)
                {
                    ShowErrorMessage("An error occurred while updating password. Please try again.");
                    // Log the error
                    System.Diagnostics.Debug.WriteLine($"Error in btnResetPassword_Click: {ex.ToString()}");
                }
            }
        }

        private string GenerateVerificationCode()
        {
            // Generate a random 6-digit number
            Random random = new Random();
            return random.Next(100000, 999999).ToString();
        }

        private bool IsPasswordValid(string password)
        {
            // Minimum 8 characters, at least 1 uppercase, 1 lowercase, and 1 number
            return password.Length >= 8 &&
                   System.Text.RegularExpressions.Regex.IsMatch(password, "[A-Z]") &&
                   System.Text.RegularExpressions.Regex.IsMatch(password, "[a-z]") &&
                   System.Text.RegularExpressions.Regex.IsMatch(password, "[0-9]");
        }

        private bool SendVerificationEmail(string email, string verificationCode)
        {
            try
            {
                // Get SMTP settings from web.config
                string smtpHost = ConfigurationManager.AppSettings["SMTPServer"];
                int smtpPort = int.Parse(ConfigurationManager.AppSettings["SMTPPort"]);
                string smtpUsername = ConfigurationManager.AppSettings["SMTPUsername"];
                string smtpPassword = ConfigurationManager.AppSettings["SMTPPassword"];
                bool enableSsl = bool.Parse(ConfigurationManager.AppSettings["SMTPEnableSSL"]);
                string fromEmail = ConfigurationManager.AppSettings["FromEmail"];

                // Set TLS 1.2 (required for Gmail)
                System.Net.ServicePointManager.SecurityProtocol = System.Net.SecurityProtocolType.Tls12;

                // Create email message
                MailMessage mail = new MailMessage();
                mail.From = new MailAddress(fromEmail, "Institute Portal");
                mail.To.Add(email);
                mail.Subject = "Password Reset Verification Code";
                mail.Body = $@"
                    <h3>Password Reset Request</h3>
                    <p>You have requested to reset your password for the Institute Portal.</p>
                    <p>Your verification code is: <strong>{verificationCode}</strong></p>
                    <p>This code will expire in 5 minutes.</p>
                    <p>If you didn't request this password reset, please ignore this email.</p>
                    <br>
                    <p>Best regards,<br>Institute Portal Team</p>
                ";
                mail.IsBodyHtml = true;
                mail.Priority = MailPriority.High;

                // Configure SMTP client
                SmtpClient smtpClient = new SmtpClient(smtpHost, smtpPort)
                {
                    Credentials = new NetworkCredential(smtpUsername, smtpPassword),
                    EnableSsl = enableSsl,
                    DeliveryMethod = SmtpDeliveryMethod.Network,
                    Timeout = 15000 // 15 seconds timeout
                };

                // Send email
                smtpClient.Send(mail);
                return true;
            }
            catch (Exception ex)
            {
                // Log the complete error
                System.Diagnostics.Debug.WriteLine($"Email sending error: {ex.ToString()}");

                // Show detailed error in debug mode
#if DEBUG
                lblMessage.Text = $"Email error: {ex.Message} - {ex.InnerException?.Message}";
                lblMessage.Visible = true;
#endif

                return false;
            }
        }

        private void ShowErrorMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "message-alert"; // Remove alert-danger class
            lblMessage.Visible = true;
        }

        private void ShowSuccessMessage(string message)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = "message-alert"; // Remove alert-success class
            lblMessage.Visible = true;
        }
    }
}