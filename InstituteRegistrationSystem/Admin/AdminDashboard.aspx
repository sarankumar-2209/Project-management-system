<%@ Page Title="Admin Dashboard" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="AdminDashboard.aspx.cs" Inherits="InstituteRegistrationSystem.Admin.AdminDashboard" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container-fluid admin-dashboard">
        <div class="row justify-content-center">
            <div class="col-lg-10 col-xl-8">
                <!-- Dashboard Header -->
                <div class="dashboard-header mb-5">
                    <h2 class="display-5 text-center mb-4">
                        <i class="fas fa-tachometer-alt me-2"></i>Admin Dashboard
                    </h2>
                    <p class="text-center text-muted">Welcome back! Manage your institute settings and employees</p>
                </div>
                
                <!-- Main Dashboard Card -->
                <div class="card shadow-lg border-0">
                    <div class="card-header bg-gradient-primary text-white py-4">
                        <div class="d-flex justify-content-between align-items-center">
                            <h4 class="mb-0">
                                <i class="fas fa-university me-2"></i>Institute Management
                            </h4>
                            <asp:LinkButton ID="btnLogout" runat="server" CssClass="btn btn-outline-light btn-sm" OnClick="btnLogout_Click" CausesValidation="false">
                                <i class="fas fa-sign-out-alt me-1"></i>Logout
                            </asp:LinkButton>
                        </div>
                    </div>
                    
                    <div class="card-body p-4 p-md-5">
                        <div class="row justify-content-center">
                            <!-- Manage Profile Card -->
                            <div class="col-md-6 mb-4">
                                <div class="feature-card h-100 p-4 text-center">
                                    <div class="icon-circle bg-primary mb-4 mx-auto">
                                        <i class="fas fa-building text-white fa-2x"></i>
                                    </div>
                                    <h5 class="mb-3">Institute Profile</h5>
                                    <p class="text-muted mb-4">Update your institute information, contact details, and settings</p>
                                    <asp:Button ID="btnManageProfile" runat="server" Text="Manage Profile" 
                                        CssClass="btn btn-primary px-4" OnClick="btnManageProfile_Click" 
                                        CausesValidation="false" />
                                </div>
                            </div>
                            
                            <!-- Add Employee Card -->
                            <div class="col-md-6 mb-4">
                                <div class="feature-card h-100 p-4 text-center">
                                    <div class="icon-circle bg-success mb-4 mx-auto">
                                        <i class="fas fa-user-plus text-white fa-2x"></i>
                                    </div>
                                    <h5 class="mb-3">Employee Management</h5>
                                    <p class="text-muted mb-4">Add new employees and manage existing staff members</p>
                                    <asp:Button ID="btnAddEmployee" runat="server" Text="Add Employee" 
                                        CssClass="btn btn-success px-4" OnClick="btnAddEmployee_Click" 
                                        CausesValidation="false" />
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Instruction Modal (NEW) -->
    <div class="modal fade" id="instructionModal" tabindex="-1" aria-labelledby="instructionModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered modal-dialog-scrollable">
            <div class="modal-content border-0 shadow">
                <div class="modal-header bg-gradient-info text-white py-3">
                    <h5 class="modal-title" id="instructionModalLabel">
                        <i class="fas fa-info-circle me-2"></i>Institute Profile Management Instructions
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="container-fluid">
                        <div class="alert alert-info">
                            <i class="fas fa-lightbulb me-2"></i>Please read these instructions carefully before updating your institute profile.
                        </div>
                        
                        <div class="instruction-section mb-4">
                            <h5 class="text-primary mb-3"><i class="fas fa-edit me-2"></i>Editing Guidelines</h5>
                            <ul class="list-group list-group-flush mb-3">
                                <li class="list-group-item">
                                    <i class="fas fa-check-circle text-success me-2"></i>
                                    <strong>Required Fields:</strong> All fields marked with <span class="text-danger">*</span> are mandatory
                                </li>
                                <li class="list-group-item">
                                    <i class="fas fa-check-circle text-success me-2"></i>
                                    <strong>Institute Name:</strong> Should match your official registration documents
                                </li>
                                <li class="list-group-item">
                                    <i class="fas fa-check-circle text-success me-2"></i>
                                    <strong>Contact Information:</strong> Must be current and verifiable
                                </li>
                            </ul>
                        </div>
                        
                        <div class="instruction-section mb-4">
                            <h5 class="text-primary mb-3"><i class="fas fa-shield-alt me-2"></i>Security Information</h5>
                            <div class="alert alert-warning">
                                <ul class="mb-0">
                                    <li>Password must be at least 8 characters long</li>
                                    <li>Changes to login credentials take effect immediately</li>
                                    <li>Never share your admin password with anyone</li>
                                </ul>
                            </div>
                        </div>
                        
                        <div class="instruction-section">
                            <h5 class="text-primary mb-3"><i class="fas fa-question-circle me-2"></i>Need Help?</h5>
                            <div class="card bg-light">
                                <div class="card-body">
                                    <p>Contact our support team if you need assistance:</p>
                                    <ul class="mb-0">
                                        <li>Email: support@institutesystem.com</li>
                                        <li>Phone: +1 (800) 123-4567</li>
                                        <li>Live Chat: Available 9AM-5PM (EST)</li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer bg-light">
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Close</button>
                    <button type="button" class="btn btn-primary" onclick="hideInstructionModal(); showProfileModal();">
                        <i class="fas fa-arrow-right me-1"></i>Continue to Profile
                    </button>
                </div>
            </div>
        </div>
    </div>

    <!-- Original Manage Institute Profile Modal (UNCHANGED) -->
    <div class="modal fade" id="instituteProfileModal" tabindex="-1" aria-labelledby="instituteProfileModalLabel" aria-hidden="true">
        <div class="modal-dialog modal-lg modal-dialog-centered">
            <div class="modal-content border-0 shadow">
                <div class="modal-header bg-gradient-primary text-white py-3">
                    <h5 class="modal-title" id="instituteProfileModalLabel">
                        <i class="fas fa-building me-2"></i>Manage Institute Profile
                    </h5>
                    <button type="button" class="btn-close btn-close-white" data-bs-dismiss="modal" aria-label="Close"></button>
                </div>
                <div class="modal-body p-4">
                    <div class="container-fluid">
                        <div class="row mb-3">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Institute Name <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-university"></i></span>
                                    <asp:TextBox ID="txtInstituteName" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvInstituteName" runat="server" 
                                    ControlToValidate="txtInstituteName" ErrorMessage="Required" 
                                    Display="Dynamic" CssClass="text-danger small"></asp:RequiredFieldValidator>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Institute ID</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-id-card"></i></span>
                                    <asp:TextBox ID="txtInstituteId" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Password <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-lock"></i></span>
                                    <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvPassword" runat="server" 
                                    ControlToValidate="txtPassword" ErrorMessage="Required" 
                                    Display="Dynamic" CssClass="text-danger small"></asp:RequiredFieldValidator>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Confirm Password <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-check-circle"></i></span>
                                    <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control" TextMode="Password"></asp:TextBox>
                                </div>
                                <asp:CompareValidator ID="cvConfirmPassword" runat="server" 
                                    ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword"
                                    ErrorMessage="Passwords don't match" Display="Dynamic" CssClass="text-danger small"></asp:CompareValidator>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Contact Number <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-phone"></i></span>
                                    <asp:TextBox ID="txtContactNumber" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvContactNumber" runat="server" 
                                    ControlToValidate="txtContactNumber" ErrorMessage="Required" 
                                    Display="Dynamic" CssClass="text-danger small"></asp:RequiredFieldValidator>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Email <span class="text-danger">*</span></label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-envelope"></i></span>
                                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email"></asp:TextBox>
                                </div>
                                <asp:RequiredFieldValidator ID="rfvEmail" runat="server" 
                                    ControlToValidate="txtEmail" ErrorMessage="Required" 
                                    Display="Dynamic" CssClass="text-danger small"></asp:RequiredFieldValidator>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Website</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-globe"></i></span>
                                    <asp:TextBox ID="txtWebsite" runat="server" CssClass="form-control" TextMode="Url"></asp:TextBox>
                                </div>
                            </div>
                            <div class="col-md-6 mb-3">
                                <label class="form-label fw-bold">Address</label>
                                <div class="input-group">
                                    <span class="input-group-text"><i class="fas fa-map-marker-alt"></i></span>
                                    <asp:TextBox ID="txtAddress" runat="server" CssClass="form-control"></asp:TextBox>
                                </div>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-12 mb-3">
                                <label class="form-label fw-bold">Other Information</label>
                                <asp:TextBox ID="txtOtherInfo" runat="server" CssClass="form-control" TextMode="MultiLine" Rows="3"></asp:TextBox>
                            </div>
                        </div>
                        
                        <div class="row mb-3">
                            <div class="col-12">
                                <div class="form-check form-switch">
                                    <asp:CheckBox ID="chkAccountStatus" runat="server" CssClass="form-check-input" />
                                    <label class="form-check-label fw-bold">Account Status</label>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="modal-footer bg-light">
                    <asp:Button ID="btnDeleteInstitute" runat="server" Text="Delete Institute" 
                        CssClass="btn btn-danger me-auto" OnClick="btnDeleteInstitute_Click" 
                        CausesValidation="false" />
                    <button type="button" class="btn btn-secondary" data-bs-dismiss="modal">Cancel</button>
                    <asp:Button ID="btnReset" runat="server" Text="Reset" 
                        CssClass="btn btn-outline-secondary" OnClick="btnReset_Click" 
                        CausesValidation="false" />
                    <asp:Button ID="btnUpdate" runat="server" Text="Save Changes" 
                        CssClass="btn btn-primary" OnClick="btnUpdate_Click" />
                </div>
            </div>
        </div>
    </div>

    <style type="text/css">
        /* Base Styles */
        .admin-dashboard {
            padding: 2rem 0;
            min-height: calc(100vh - 56px);
            background-color: #f8f9fa;
        }
        
        .dashboard-header {
            padding: 1.5rem 0;
        }
        
        /* Card Styles */
        .card {
            border-radius: 0.75rem;
            overflow: hidden;
            border: none;
        }
        
        .feature-card {
            background: white;
            border-radius: 0.5rem;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
            transition: all 0.3s ease;
            border: 1px solid rgba(0, 0, 0, 0.05);
        }
        
        .feature-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.1);
        }
        
        .icon-circle {
            width: 80px;
            height: 80px;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        /* Modal Styles */
        .modal-content {
            border-radius: 0.75rem;
        }
        
        .modal-header {
            border-bottom: none;
        }
        
        .modal-footer {
            border-top: none;
        }
        
        .bg-gradient-primary {
            background: linear-gradient(135deg, #4e73df 0%, #224abe 100%);
        }
        
        .bg-gradient-info {
            background: linear-gradient(135deg, #36b9cc 0%, #1c7cd6 100%);
        }
        
        /* Instruction Styles (NEW) */
        .instruction-section {
            background-color: #fff;
            border-radius: 0.5rem;
            padding: 1.5rem;
            margin-bottom: 1.5rem;
            box-shadow: 0 0.125rem 0.25rem rgba(0, 0, 0, 0.075);
        }
        
        /* Form Elements */
        .form-control, .form-select {
            padding: 0.5rem 0.75rem;
            border-radius: 0.5rem;
        }
        
        .input-group-text {
            background-color: #f8f9fa;
        }
        
        .form-check-input {
            width: 2.5em;
            height: 1.5em;
        }
        
        /* Buttons */
        .btn {
            border-radius: 0.5rem;
            padding: 0.5rem 1.25rem;
            font-weight: 500;
            transition: all 0.2s;
        }
        
        .btn-primary {
            background-color: #4e73df;
            border-color: #4e73df;
        }
        
        .btn-primary:hover {
            background-color: #2e59d9;
            border-color: #2653d4;
            transform: translateY(-1px);
        }
        
        .btn-outline-light:hover {
            color: #4e73df;
        }
        
        /* Responsive Adjustments */
        @media (max-width: 767.98px) {
            .dashboard-header h2 {
                font-size: 1.8rem;
            }
            
            .feature-card {
                margin-bottom: 1.5rem;
            }
            
            .modal-dialog {
                margin: 1rem auto;
            }
        }
    </style>
    
    <script type="text/javascript">
        // New functions for instruction modal
        function showInstructionModal() {
            var modal = new bootstrap.Modal(document.getElementById('instructionModal'));
            modal.show();
        }

        function hideInstructionModal() {
            var modal = bootstrap.Modal.getInstance(document.getElementById('instructionModal'));
            if (modal) {
                modal.hide();
            }
        }

        // Existing functions for profile modal
        function showProfileModal() {
            var modal = new bootstrap.Modal(document.getElementById('instituteProfileModal'));
            modal.show();
        }

        function hideProfileModal() {
            var modal = bootstrap.Modal.getInstance(document.getElementById('instituteProfileModal'));
            if (modal) {
                modal.hide();
            }
        }

        // Initialize modal show on button click
        $(document).ready(function () {
            $('#<%= btnManageProfile.ClientID %>').click(function(e) {
                e.preventDefault();
                showInstructionModal();
            });
        });

        // Handle postbacks properly
        var prm = Sys.WebForms.PageRequestManager.getInstance();
        prm.add_endRequest(function() {
            // Re-bind modal show event after async postback
            $('#<%= btnManageProfile.ClientID %>').click(function (e) {
                e.preventDefault();
                showInstructionModal();
            });
        });
    </script>
</asp:Content>