<%@ Page Title="Team Lead Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="Dashboard.aspx.cs" Inherits="InstituteRegistrationSystem.TeamLead.TeamLeadDashboard" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid px-4">
        <div class="d-flex justify-content-between align-items-center mb-4">
            <h1 class="mt-4"><i class="fas fa-tachometer-alt me-2"></i>Team Lead Dashboard</h1>
            <asp:LinkButton ID="btnLogout" runat="server" CssClass="btn btn-outline-danger" OnClick="btnLogout_Click">
                <i class="fas fa-sign-out-alt me-1"></i>Logout
            </asp:LinkButton>
        </div>
        
        <!-- Dashboard Stats -->
        <div class="row">
            <!-- Assigned Projects -->
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-primary shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-primary text-uppercase mb-1">
                                    Assigned Projects</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblAssignedProjects" runat="server" Text="5"></asp:Label></div>
                            </div>
                            <div class="col-auto">
                                <i class="fas fa-project-diagram fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Team Members -->
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-success shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-success text-uppercase mb-1">
                                    Team Members</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblTeamMembers" runat="server" Text="8"></asp:Label></div>
                            </div>
                            <div class="col-auto">
                                <i class="fas fa-users fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Pending Tasks -->
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-warning shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-warning text-uppercase mb-1">
                                    Pending Tasks</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblPendingTasks" runat="server" Text="15"></asp:Label></div>
                            </div>
                            <div class="col-auto">
                                <i class="fas fa-tasks fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Overdue Tasks -->
            <div class="col-xl-3 col-md-6 mb-4">
                <div class="card border-left-danger shadow h-100 py-2">
                    <div class="card-body">
                        <div class="row no-gutters align-items-center">
                            <div class="col mr-2">
                                <div class="text-xs font-weight-bold text-danger text-uppercase mb-1">
                                    Overdue Tasks</div>
                                <div class="h5 mb-0 font-weight-bold text-gray-800">
                                    <asp:Label ID="lblOverdueTasks" runat="server" Text="3"></asp:Label></div>
                            </div>
                            <div class="col-auto">
                                <i class="fas fa-exclamation-triangle fa-2x text-gray-300"></i>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Charts Row -->
        <div class="row">
            <!-- Task Distribution Pie Chart -->
            <div class="col-xl-4 col-lg-5">
                <div class="card shadow mb-4">
                    <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                        <h6 class="m-0 font-weight-bold text-primary">Task Distribution</h6>
                    </div>
                    <div class="card-body">
                        <div class="chart-pie pt-4 pb-2">
                            <canvas id="taskDistributionChart"></canvas>
                        </div>
                        <div class="mt-4 text-center small">
                            <span class="mr-2">
                                <i class="fas fa-circle text-primary"></i> Completed
                            </span>
                            <span class="mr-2">
                                <i class="fas fa-circle text-success"></i> In Progress
                            </span>
                            <span class="mr-2">
                                <i class="fas fa-circle text-warning"></i> Pending
                            </span>
                            <span class="mr-2">
                                <i class="fas fa-circle text-danger"></i> Overdue
                            </span>
                        </div>
                    </div>
                </div>
            </div>

            <!-- Team Performance Chart -->
            <div class="col-xl-8 col-lg-7">
                <div class="card shadow mb-4">
                    <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                        <h6 class="m-0 font-weight-bold text-primary">Team Performance</h6>
                    </div>
                    <div class="card-body">
                        <div class="chart-bar">
                            <canvas id="teamPerformanceChart"></canvas>
                        </div>
                    </div>
                </div>
            </div>
        </div>

        <!-- Team Tasks Table -->
        <div class="card shadow mb-4">
            <div class="card-header py-3 d-flex flex-row align-items-center justify-content-between">
                <h6 class="m-0 font-weight-bold text-primary">Team Tasks</h6>
                <asp:LinkButton ID="btnCreateTask" runat="server" CssClass="btn btn-sm btn-primary">
                    <i class="fas fa-plus me-1"></i>Create Task
                </asp:LinkButton>
            </div>
            <div class="card-body">
                <div class="table-responsive">
                    <asp:GridView ID="gvTeamTasks" runat="server" AutoGenerateColumns="False" 
                        CssClass="table table-bordered table-hover" Width="100%" CellSpacing="0">
                        <Columns>
                            <asp:BoundField DataField="TaskName" HeaderText="Task Name" />
                            <asp:BoundField DataField="ProjectName" HeaderText="Project" />
                            <asp:BoundField DataField="AssignedTo" HeaderText="Assigned To" />
                            <asp:BoundField DataField="DueDate" HeaderText="Due Date" DataFormatString="{0:d}" />
                            <asp:TemplateField HeaderText="Status">
                                <ItemTemplate>
                                    <span class="badge <%# GetTaskStatusBadgeClass(Eval("Status").ToString()) %>">
                                        <%# Eval("Status") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Priority">
                                <ItemTemplate>
                                    <span class="badge <%# GetPriorityBadgeClass(Eval("Priority").ToString()) %>">
                                        <%# Eval("Priority") %>
                                    </span>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Actions">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnViewTask" runat="server" CssClass="btn btn-sm btn-info" 
                                        CommandArgument='<%# Eval("TaskID") %>' OnClick="btnViewTask_Click">
                                        <i class="fas fa-eye"></i>
                                    </asp:LinkButton>
                                    <asp:LinkButton ID="btnEditTask" runat="server" CssClass="btn btn-sm btn-primary" 
                                        CommandArgument='<%# Eval("TaskID") %>' OnClick="btnEditTask_Click">
                                        <i class="fas fa-edit"></i>
                                    </asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>
                </div>
            </div>
        </div>
    </div>

    <!-- Create Task Modal -->
    <div class="modal fade" id="createTaskModal" tabindex="-1" role="dialog" aria-labelledby="createTaskModalLabel" aria-hidden="true">
        <div class="modal-dialog" role="document">
            <div class="modal-content">
                <div class="modal-header bg-primary text-white">
                    <h5 class="modal-title" id="createTaskModalLabel">Create New Task</h5>
                    <button type="button" class="close" data-dismiss="modal" aria-label="Close">
                        <span aria-hidden="true">&times;</span>
                    </button>
                </div>
                <div class="modal-body">
                    <div class="form-group">
                        <label>Task Name</label>
                        <asp:TextBox ID="txtTaskName" runat="server" CssClass="form-control" required></asp:TextBox>
                    </div>
                    <div class="form-group">
                        <label>Project</label>
                        <asp:DropDownList ID="ddlProjects" runat="server" CssClass="form-control" required></asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Assigned To</label>
                        <asp:DropDownList ID="ddlTeamMembers" runat="server" CssClass="form-control" required></asp:DropDownList>
                    </div>
                    <div class="form-row">
                        <div class="form-group col-md-6">
                            <label>Start Date</label>
                            <asp:TextBox ID="txtTaskStartDate" runat="server" CssClass="form-control datepicker" TextMode="Date" required></asp:TextBox>
                        </div>
                        <div class="form-group col-md-6">
                            <label>Due Date</label>
                            <asp:TextBox ID="txtTaskDueDate" runat="server" CssClass="form-control datepicker" TextMode="Date" required></asp:TextBox>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Priority</label>
                        <asp:DropDownList ID="ddlPriority" runat="server" CssClass="form-control" required>
                            <asp:ListItem Value="Low">Low</asp:ListItem>
                            <asp:ListItem Value="Medium">Medium</asp:ListItem>
                            <asp:ListItem Value="High">High</asp:ListItem>
                            <asp:ListItem Value="Critical">Critical</asp:ListItem>
                        </asp:DropDownList>
                    </div>
                    <div class="form-group">
                        <label>Description</label>
                        <asp:TextBox ID="txtTaskDescription" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                    </div>
                </div>
                <div class="modal-footer">
                    <button type="button" class="btn btn-secondary" data-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnSaveTask" runat="server" Text="Save Task" CssClass="btn btn-primary" OnClick="btnSaveTask_Click" />
                </div>
            </div>
        </div>
    </div>

    <script type="text/javascript">
        // Chart.js scripts for Team Lead Dashboard
        function initializeCharts() {
            // Task Distribution Pie Chart
            var ctx = document.getElementById("taskDistributionChart");
            var taskDistributionChart = new Chart(ctx, {
                type: 'doughnut',
                data: {
                    labels: ["Completed", "In Progress", "Pending", "Overdue"],
                    datasets: [{
                        data: [25, 40, 15, 3],
                        backgroundColor: ['#4e73df', '#1cc88a', '#f6c23e', '#e74a3b'],
                        hoverBackgroundColor: ['#2e59d9', '#17a673', '#dda20a', '#be2617'],
                        hoverBorderColor: "rgba(234, 236, 244, 1)",
                    }],
                },
                options: {
                    maintainAspectRatio: false,
                    tooltips: {
                        backgroundColor: "rgb(255,255,255)",
                        bodyFontColor: "#858796",
                        borderColor: '#dddfeb',
                        borderWidth: 1,
                        xPadding: 15,
                        yPadding: 15,
                        displayColors: false,
                        caretPadding: 10,
                    },
                    legend: {
                        display: false
                    },
                    cutoutPercentage: 80,
                },
            });

            // Team Performance Bar Chart
            var ctx2 = document.getElementById("teamPerformanceChart");
            var teamPerformanceChart = new Chart(ctx2, {
                type: 'bar',
                data: {
                    labels: ["John", "Sarah", "Mike", "Emily", "David", "Lisa", "Robert", "Jessica"],
                    datasets: [{
                        label: "Completed Tasks",
                        backgroundColor: "#1cc88a",
                        hoverBackgroundColor: "#17a673",
                        borderColor: "#1cc88a",
                        data: [12, 15, 8, 14, 10, 16, 9, 13],
                    }],
                },
                options: {
                    maintainAspectRatio: false,
                    layout: {
                        padding: {
                            left: 10,
                            right: 25,
                            top: 25,
                            bottom: 0
                        }
                    },
                    scales: {
                        xAxes: [{
                            gridLines: {
                                display: false,
                                drawBorder: false
                            },
                            maxBarThickness: 25,
                        }],
                        yAxes: [{
                            ticks: {
                                min: 0,
                                max: 20,
                                maxTicksLimit: 5,
                                padding: 10,
                            },
                            gridLines: {
                                color: "rgb(234, 236, 244)",
                                zeroLineColor: "rgb(234, 236, 244)",
                                drawBorder: false,
                                borderDash: [2],
                                zeroLineBorderDash: [2]
                            }
                        }],
                    },
                    legend: {
                        display: false
                    },
                    tooltips: {
                        titleMarginBottom: 10,
                        titleFontColor: '#6e707e',
                        titleFontSize: 14,
                        backgroundColor: "rgb(255,255,255)",
                        bodyFontColor: "#858796",
                        borderColor: '#dddfeb',
                        borderWidth: 1,
                        xPadding: 15,
                        yPadding: 15,
                        displayColors: false,
                        caretPadding: 10,
                    },
                }
            });
        }

        // Initialize charts when page loads
        document.addEventListener('DOMContentLoaded', initializeCharts);

        // Handle postbacks properly
        var prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_endRequest(function() {
            initializeCharts();
        });

        // Show create task modal
        function showCreateTaskModal() {
            $('#createTaskModal').modal('show');
        }
    </script>
</asp:Content>