using System;
using System.Web.Security;
using System.Web.UI;

namespace InstituteRegistrationSystem.Admin
{
    public partial class AdminDashboard : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                if (!User.Identity.IsAuthenticated)
                {
                    Response.Redirect("~/Login.aspx");
                    return;
                }

                // Verify admin role
                var identity = User.Identity as FormsIdentity;
                if (identity == null || identity.Ticket.UserData != "Admin")
                {
                    FormsAuthentication.SignOut();
                    Response.Redirect("~/Login.aspx?reason=accessdenied");
                    return;
                }

                LoadSampleData();
            }
        }

        private void LoadSampleData()
        {
            // Sample data - replace with your actual data loading logic
            txtInstituteName.Text = "Smart School MIS Institute";
            txtInstituteId.Text = "demoinstitute";
            txtPassword.Text = "7654321";
            txtConfirmPassword.Text = "7654321";
            txtContactNumber.Text = "7721899399";
            txtEmail.Text = "smartschoolmis@gmail.com";
            txtWebsite.Text = "https://www.smartschoolmis.com";
            txtAddress.Text = "California";
            txtOtherInfo.Text = "No information";
            chkAccountStatus.Checked = true;
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }

        protected void btnManageProfile_Click(object sender, EventArgs e)
        {
            // Show instruction modal via JavaScript
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowInstructionModal",
                "showInstructionModal();", true);
        }

        protected void btnAddEmployee_Click(object sender, EventArgs e)
        {
            // Implement your Add Employee logic here
            ScriptManager.RegisterStartupScript(this, GetType(), "AddEmployee",
                "alert('Add Employee functionality will be implemented here');", true);
        }

        protected void btnUpdate_Click(object sender, EventArgs e)
        {
            if (Page.IsValid)
            {
                try
                {
                    // Implement your update logic here
                    ScriptManager.RegisterStartupScript(this, GetType(), "UpdateSuccess",
                        "alert('Institute profile updated successfully!'); hideProfileModal();", true);
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "UpdateError",
                        $"alert('Error: {ex.Message}');", true);
                }
            }
        }

        protected void btnReset_Click(object sender, EventArgs e)
        {
            LoadSampleData();
        }

        protected void btnDeleteInstitute_Click(object sender, EventArgs e)
        {
            ScriptManager.RegisterStartupScript(this, GetType(), "ConfirmDelete",
                "if(confirm('Are you sure you want to delete this institute? All data will be lost.')) {" +
                "   __doPostBack('" + btnDeleteInstitute.UniqueID + "', 'Confirmed');" +
                "}", true);
        }

        protected void btnDeleteInstitute_Command(object sender, System.Web.UI.WebControls.CommandEventArgs e)
        {
            if (e.CommandArgument.ToString() == "Confirmed")
            {
                try
                {
                    // Implement delete logic here
                    FormsAuthentication.SignOut();
                    Session.Abandon();
                    Response.Redirect("~/Login.aspx?reason=institutedeleted");
                }
                catch (Exception ex)
                {
                    ScriptManager.RegisterStartupScript(this, GetType(), "DeleteError",
                        $"alert('Error: {ex.Message}');", true);
                }
            }
        }
    }
}