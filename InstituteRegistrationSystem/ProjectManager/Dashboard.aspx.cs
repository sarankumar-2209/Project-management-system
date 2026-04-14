using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace InstituteRegistrationSystem.ProjectManager
{
    public partial class ProjectManagerDashboard : System.Web.UI.Page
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

                // Verify Project Manager role
                var identity = User.Identity as FormsIdentity;
                if (identity == null || identity.Ticket.UserData != "ProjectManager")
                {
                    FormsAuthentication.SignOut();
                    Response.Redirect("~/Login.aspx?reason=accessdenied");
                    return;
                }

                LoadDashboardData();
            }
        }

        private void LoadDashboardData()
        {
            // Sample data - replace with actual data loading logic
            lblTotalProjects.Text = "12";
            lblActiveProjects.Text = "8";
            lblCompletedProjects.Text = "4";
            lblPendingTasks.Text = "23";

            // Bind projects grid
            gvProjects.DataSource = GetSampleProjects();
            gvProjects.DataBind();
        }

        private System.Data.DataTable GetSampleProjects()
        {
            var dt = new System.Data.DataTable();
            dt.Columns.Add("ProjectID");
            dt.Columns.Add("ProjectName");
            dt.Columns.Add("StartDate", typeof(DateTime));
            dt.Columns.Add("EndDate", typeof(DateTime));
            dt.Columns.Add("Status");
            dt.Columns.Add("TeamSize");

            // Add sample data
            dt.Rows.Add(1, "Student Portal Development", DateTime.Now.AddMonths(-2), DateTime.Now.AddMonths(1), "Active", 5);
            dt.Rows.Add(2, "Faculty Management System", DateTime.Now.AddMonths(-4), DateTime.Now.AddMonths(2), "Active", 8);
            dt.Rows.Add(3, "Library Automation", DateTime.Now.AddMonths(-6), DateTime.Now.AddMonths(-1), "Completed", 6);
            dt.Rows.Add(4, "Attendance Tracking", DateTime.Now.AddMonths(-1), DateTime.Now.AddMonths(3), "Active", 4);
            dt.Rows.Add(5, "Online Examination System", DateTime.Now.AddMonths(-3), DateTime.Now.AddMonths(1), "On Hold", 7);

            return dt;
        }

        protected string GetStatusBadgeClass(string status)
        {
            switch (status)
            {
                case "Active": return "badge-primary";
                case "Completed": return "badge-success";
                case "On Hold": return "badge-info";
                default: return "badge-secondary";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }

        protected void btnAddProject_Click(object sender, EventArgs e)
        {
            // Show the add project modal via JavaScript
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowAddProjectModal",
                "showAddProjectModal();", true);
        }

        protected void btnSaveProject_Click(object sender, EventArgs e)
        {
            // Save project logic here
            // After saving, refresh the grid
            LoadDashboardData();
        }

        protected void btnViewProject_Click(object sender, EventArgs e)
        {
            // Get project ID and redirect to project details page
            var btn = (LinkButton)sender;
            string projectId = btn.CommandArgument;
            Response.Redirect($"ProjectDetails.aspx?id={projectId}");
        }

        protected void btnEditProject_Click(object sender, EventArgs e)
        {
            // Get project ID and load in modal for editing
            var btn = (LinkButton)sender;
            string projectId = btn.CommandArgument;
            // Load project data and show edit modal
        }
    }
}