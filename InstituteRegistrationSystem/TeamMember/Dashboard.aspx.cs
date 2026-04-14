using System;
using System.Web.Security;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace InstituteRegistrationSystem.TeamMember
{
    public partial class TeamMemberDashboard : System.Web.UI.Page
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

                // Verify Team Member role
                var identity = User.Identity as FormsIdentity;
                if (identity == null || identity.Ticket.UserData != "TeamMember")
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
            lblAssignedTasks.Text = "7";
            lblCompletedTasks.Text = "12";
            lblPendingTasks.Text = "5";
            lblOverdueTasks.Text = "1";

            // Bind tasks grid
            gvMyTasks.DataSource = GetSampleTasks();
            gvMyTasks.DataBind();
        }

        private System.Data.DataTable GetSampleTasks()
        {
            var dt = new System.Data.DataTable();
            dt.Columns.Add("TaskID");
            dt.Columns.Add("TaskName");
            dt.Columns.Add("ProjectName");
            dt.Columns.Add("DueDate", typeof(DateTime));
            dt.Columns.Add("Status");
            dt.Columns.Add("Priority");

            // Add sample data
            dt.Rows.Add(1, "Design Database Schema", "Student Portal", DateTime.Now.AddDays(7), "In Progress", "High");
            dt.Rows.Add(2, "Create UI Mockups", "Faculty Management", DateTime.Now.AddDays(3), "Pending", "Medium");
            dt.Rows.Add(3, "Implement Authentication", "Library Automation", DateTime.Now.AddDays(-2), "Overdue", "Critical");
            dt.Rows.Add(4, "Write Unit Tests", "Attendance Tracking", DateTime.Now.AddDays(5), "In Progress", "Medium");
            dt.Rows.Add(5, "Deploy to Test Server", "Online Examination", DateTime.Now.AddDays(10), "Pending", "Low");
            dt.Rows.Add(6, "Fix Login Bug", "Student Portal", DateTime.Now.AddDays(2), "Completed", "High");
            dt.Rows.Add(7, "Update Documentation", "Faculty Management", DateTime.Now.AddDays(14), "Pending", "Low");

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
                case "On Hold": return "badge-info";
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

        protected void btnShowAll_Click(object sender, EventArgs e)
        {
            // Show all tasks
            gvMyTasks.DataSource = GetSampleTasks();
            gvMyTasks.DataBind();
        }

        protected void btnShowPending_Click(object sender, EventArgs e)
        {
            // Filter to show only pending tasks
            var allTasks = GetSampleTasks();
            var pendingTasks = allTasks.Select("Status = 'Pending' OR Status = 'Overdue'");
            gvMyTasks.DataSource = pendingTasks;
            gvMyTasks.DataBind();
        }

        protected void btnShowCompleted_Click(object sender, EventArgs e)
        {
            // Filter to show only completed tasks
            var allTasks = GetSampleTasks();
            var completedTasks = allTasks.Select("Status = 'Completed'");
            gvMyTasks.DataSource = completedTasks;
            gvMyTasks.DataBind();
        }

        protected void btnUpdateStatus_Click(object sender, EventArgs e)
        {
            // Show the update status modal with task details
            var btn = (LinkButton)sender;
            string taskId = btn.CommandArgument;

            // Load task details (in a real app, this would come from database)
            var task = GetTaskById(taskId);

            txtTaskName.Text = task["TaskName"].ToString();
            txtCurrentStatus.Text = task["Status"].ToString();

            ScriptManager.RegisterStartupScript(this, GetType(), "ShowUpdateStatusModal",
                "showUpdateStatusModal();", true);
        }

        protected void btnSaveStatus_Click(object sender, EventArgs e)
        {
            // Save status update logic here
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

        private System.Data.DataRow GetTaskById(string taskId)
        {
            var dt = GetSampleTasks();
            var rows = dt.Select($"TaskID = {taskId}");
            return rows.Length > 0 ? rows[0] : null;
        }
    }
}