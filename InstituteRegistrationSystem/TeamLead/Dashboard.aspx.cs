using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace InstituteRegistrationSystem.TeamLead
{
    public partial class TeamLeadDashboard : System.Web.UI.Page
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

                // Verify Team Lead role
                var identity = User.Identity as FormsIdentity;
                if (identity == null || identity.Ticket.UserData != "TeamLead")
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
            lblAssignedProjects.Text = "5";
            lblTeamMembers.Text = "8";
            lblPendingTasks.Text = "15";
            lblOverdueTasks.Text = "3";

            // Bind tasks grid
            gvTeamTasks.DataSource = GetSampleTasks();
            gvTeamTasks.DataBind();
        }

        private System.Data.DataTable GetSampleTasks()
        {
            var dt = new System.Data.DataTable();
            dt.Columns.Add("TaskID");
            dt.Columns.Add("TaskName");
            dt.Columns.Add("ProjectName");
            dt.Columns.Add("AssignedTo");
            dt.Columns.Add("DueDate", typeof(DateTime));
            dt.Columns.Add("Status");
            dt.Columns.Add("Priority");

            // Add sample data
            dt.Rows.Add(1, "Design Database Schema", "Student Portal", "John", DateTime.Now.AddDays(7), "In Progress", "High");
            dt.Rows.Add(2, "Create UI Mockups", "Faculty Management", "Sarah", DateTime.Now.AddDays(3), "Pending", "Medium");
            dt.Rows.Add(3, "Implement Authentication", "Library Automation", "Mike", DateTime.Now.AddDays(-2), "Overdue", "Critical");
            dt.Rows.Add(4, "Write Unit Tests", "Attendance Tracking", "Emily", DateTime.Now.AddDays(5), "In Progress", "Medium");
            dt.Rows.Add(5, "Deploy to Test Server", "Online Examination", "David", DateTime.Now.AddDays(10), "Pending", "Low");

            return dt;
        }

        protected string GetTaskStatusBadgeClass(string status)
        {
            switch (status)
            {
                case "Completed": return "badge-success";
                case "In Progress": return "badge-primary";
                case "Pending": return "badge-warning";
                case "Overdue": return "badge-danger";
                default: return "badge-secondary";
            }
        }

        protected string GetPriorityBadgeClass(string priority)
        {
            switch (priority)
            {
                case "High": return "badge-danger";
                case "Medium": return "badge-warning";
                case "Low": return "badge-info";
                case "Critical": return "badge-dark";
                default: return "badge-secondary";
            }
        }

        protected void btnLogout_Click(object sender, EventArgs e)
        {
            FormsAuthentication.SignOut();
            Session.Abandon();
            Response.Redirect("~/Login.aspx");
        }

        protected void btnCreateTask_Click(object sender, EventArgs e)
        {
            // Show the create task modal via JavaScript
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowCreateTaskModal",
                "showCreateTaskModal();", true);
        }

        protected void btnSaveTask_Click(object sender, EventArgs e)
        {
            // Save task logic here
            // After saving, refresh the grid
            LoadDashboardData();
        }

        protected void btnViewTask_Click(object sender, EventArgs e)
        {
            // Get task ID and redirect to task details page
            var btn = (LinkButton)sender;
            string taskId = btn.CommandArgument;
            Response.Redirect($"TaskDetails.aspx?id={taskId}");
        }

        protected void btnEditTask_Click(object sender, EventArgs e)
        {
            // Get task ID and load in modal for editing
            var btn = (LinkButton)sender;
            string taskId = btn.CommandArgument;
            // Load task data and show edit modal
        }
    }
}