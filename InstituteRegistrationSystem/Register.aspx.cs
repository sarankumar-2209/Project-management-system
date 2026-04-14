using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web;
using System.Web.Security;
using System.Net;
using System.Net.Mail;
using System.Web.UI;
using System.Diagnostics;

namespace InstituteRegistrationSystem
{
    public partial class Register : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Initialization logic if needed
            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;

                // Validate password match
                if (txtPassword.Text != txtConfirmPassword.Text)
                {
                    ShowMessage("Passwords do not match!", "text-danger");
                    return;
                }

                // Check if email already exists
                if (IsEmailExists(txtEmail.Text))
                {
                    ShowMessage("Email already registered!", "text-danger");
                    return;
                }

                // Check if InstituteCode already exists
                if (IsInstituteCodeExists(txtInstituteID.Text))
                {
                    ShowMessage("Institute ID already exists!", "text-danger");
                    return;
                }

                string activationKey = Guid.NewGuid().ToString();

                using (SqlConnection con = new SqlConnection(connectionString))
                {
                    con.Open();
                    using (SqlTransaction transaction = con.BeginTransaction())
                    {
                        try
                        {
                            // Insert Institute with correct column names
                            string instituteQuery = @"INSERT INTO Institutes 
                        (InstituteName, InstituteCode, Website, Email, ContactNumber, OtherInfo, InstituteType) 
                        VALUES (@InstituteName, @InstituteCode, @Website, @Email, @ContactNumber, @OtherInfo, @InstituteType);
                        SELECT SCOPE_IDENTITY();";

                            int instituteId;
                            using (SqlCommand instituteCmd = new SqlCommand(instituteQuery, con, transaction))
                            {
                                instituteCmd.Parameters.AddWithValue("@InstituteName", txtInstituteName.Text.Trim());
                                instituteCmd.Parameters.AddWithValue("@InstituteCode", txtInstituteID.Text.Trim());
                                instituteCmd.Parameters.AddWithValue("@Website", txtWebsite.Text.Trim());
                                instituteCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                                instituteCmd.Parameters.AddWithValue("@ContactNumber", txtContactNumber.Text.Trim());
                                instituteCmd.Parameters.AddWithValue("@OtherInfo", txtOtherInfo.Text.Trim());
                                instituteCmd.Parameters.AddWithValue("@InstituteType", ddlInstituteType.SelectedValue);

                                instituteId = Convert.ToInt32(instituteCmd.ExecuteScalar());
                                Debug.WriteLine($"Institute created with ID: {instituteId}");
                            }

                            // Insert User
                            string userQuery = @"INSERT INTO Users 
    (InstituteID, Email, PasswordHash, ContactNumber, Role, ActivationKey, IsActive)
    VALUES (@InstituteID, @Email, @PasswordHash, @ContactNumber, @Role, @ActivationKey, 0)";

                            using (SqlCommand userCmd = new SqlCommand(userQuery, con, transaction))
                            {
                                userCmd.Parameters.AddWithValue("@InstituteID", instituteId);
                                userCmd.Parameters.AddWithValue("@Email", txtEmail.Text.Trim());
                                userCmd.Parameters.AddWithValue("@PasswordHash", HashPassword(txtPassword.Text));
                                userCmd.Parameters.AddWithValue("@ContactNumber", txtContactNumber.Text.Trim());
                                userCmd.Parameters.AddWithValue("@Role", ddlUserRole.SelectedValue);
                                userCmd.Parameters.AddWithValue("@ActivationKey", activationKey);

                                int rowsAffected = userCmd.ExecuteNonQuery();
                                Debug.WriteLine($"User created, rows affected: {rowsAffected}");
                            }

                            transaction.Commit();
                            Debug.WriteLine("Transaction committed successfully");

                            if (SendActivationEmail(txtEmail.Text.Trim(), activationKey))
                            {
                                Response.Redirect($"Activation.aspx?email={HttpUtility.UrlEncode(txtEmail.Text)}", false);
                                Context.ApplicationInstance.CompleteRequest();
                            }
                            else
                            {
                                ShowMessage("Registered successfully, but activation email failed to send.", "text-warning");
                            }
                        }
                        catch (SqlException ex)
                        {
                            transaction.Rollback();
                            Debug.WriteLine($"SQL Error during transaction: {ex.Message}");
                            ShowMessage($"Database error: {ex.Message}", "text-danger");
                        }
                        catch (Exception ex)
                        {
                            transaction.Rollback();
                            Debug.WriteLine($"General error during transaction: {ex.Message}");
                            ShowMessage($"Registration error: {ex.Message}", "text-danger");
                        }
                    }
                }
            }
        }

        // Add this new method to check for existing InstituteCode
        private bool IsInstituteCodeExists(string instituteCode)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string query = "SELECT COUNT(1) FROM Institutes WHERE InstituteCode = @InstituteCode";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@InstituteCode", instituteCode.Trim());
                con.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }

        private bool IsEmailExists(string email)
        {
            string connectionString = ConfigurationManager.ConnectionStrings["RegistrationDB"].ConnectionString;
            string query = "SELECT COUNT(1) FROM Users WHERE Email = @Email";

            using (SqlConnection con = new SqlConnection(connectionString))
            using (SqlCommand cmd = new SqlCommand(query, con))
            {
                cmd.Parameters.AddWithValue("@Email", email.Trim());
                con.Open();
                int count = Convert.ToInt32(cmd.ExecuteScalar());
                return count > 0;
            }
        }

        private string HashPassword(string password)
        {
            return FormsAuthentication.HashPasswordForStoringInConfigFile(password, "SHA256");
        }

        private bool SendActivationEmail(string email, string activationKey)
        {
            try
            {
                using (MailMessage mail = new MailMessage())
                {
                    mail.From = new MailAddress("saran2209kumar@gmail.com");
                    mail.To.Add(email);
                    mail.Subject = "Account Activation Code";
                    mail.IsBodyHtml = true;

                    mail.Body = $@"
            <html>
                <body style='font-family: Arial, sans-serif;'>
                    <div style='max-width: 600px; margin: 0 auto; padding: 20px; border: 1px solid #e0e0e0; border-radius: 5px;'>
                        <h2 style='color: #4e73df;'>Account Activation</h2>
                        <p>Thank you for registering with us. Here is your activation code:</p>
                        
                        <div style='background-color: #f8f9fa; padding: 15px; border-radius: 5px; 
                                    text-align: center; font-size: 24px; font-weight: bold; 
                                    margin: 20px 0; letter-spacing: 2px;'>
                            {activationKey}
                        </div>
                        
                        <p>Please enter this code on the activation page to complete your registration.</p>
                        <p style='color: #6c757d; font-size: 12px;'>
                            Note: This code is valid for 30 minutes. If you didn't request this, please ignore this email.
                        </p>
                    </div>
                </body>
            </html>";

                    using (SmtpClient smtp = new SmtpClient("smtp.gmail.com", 587))
                    {
                        smtp.Credentials = new NetworkCredential("saran2209kumar@gmail.com", "xbebxwceimqrtpju");
                        smtp.EnableSsl = true;
                        smtp.Send(mail);
                        return true;
                    }
                }
            }
            catch (Exception ex)
            {
                Debug.WriteLine("Email Error: " + ex.Message);
                return false;
            }
        }

        private void ShowMessage(string message, string cssClass)
        {
            lblMessage.Text = message;
            lblMessage.CssClass = cssClass;
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            txtInstituteName.Text = string.Empty;
            txtInstituteID.Text = string.Empty;
            txtPassword.Text = string.Empty;
            txtConfirmPassword.Text = string.Empty;
            txtContactNumber.Text = string.Empty;
            txtWebsite.Text = string.Empty;
            txtEmail.Text = string.Empty;
            txtOtherInfo.Text = string.Empty;
            ddlInstituteType.SelectedIndex = 0;
            ddlUserRole.SelectedIndex = 0;
            lblMessage.Text = string.Empty;
        }
    }
}