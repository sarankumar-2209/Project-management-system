<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="Login.aspx.cs" Inherits="InstituteRegistrationSystem.Login" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container d-flex align-items-center justify-content-center" style="min-height: 90vh;">
        <div class="w-100" style="max-width: 450px;">
            <div class="card shadow-sm" id="loginCard" runat="server">
                <div class="card-header text-white py-3" id="loginHeader" runat="server" style="background-color: #3a7bd5;">
                    <div class="d-flex align-items-center justify-content-center">
                        <i class="fas fa-sign-in-alt fa-lg me-3"></i>
                        <h4 class="mb-0 fw-bold">Institute Portal Login</h4>
                    </div>
                </div>
                <div class="card-body px-4 py-4">
                    <!-- Role Selection -->
                    <div class="mb-4">
                        <label class="form-label text-secondary small fw-bold text-uppercase mb-1">
                            <i class="fas fa-user-tag me-1"></i>Select Role
                        </label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-end-0">
                                <i class="fas fa-user-tag text-muted"></i>
                            </span>
                            <asp:DropDownList ID="ddlRole" runat="server" CssClass="form-select role-dropdown" AutoPostBack="true" 
                                OnSelectedIndexChanged="ddlRole_SelectedIndexChanged">
                                <asp:ListItem Value="">-- Select Role --</asp:ListItem>
                                <asp:ListItem Value="Admin">Administrator</asp:ListItem>
                                <asp:ListItem Value="ProjectManager">Project Manager</asp:ListItem>
                                <asp:ListItem Value="TeamLead">Team Lead</asp:ListItem>
                                <asp:ListItem Value="TeamMember">Team Member</asp:ListItem>
                            </asp:DropDownList>
                        </div>
                    </div>
                    
                    <!-- Dynamic Content Area -->
                    <div id="dynamicContent" runat="server">
                        <!-- Email Field -->
                        <div class="mb-4">
                            <label for="txtEmail" class="form-label text-secondary small fw-bold text-uppercase mb-1">
                                <i class="fas fa-envelope me-1"></i>Email Address
                            </label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0">
                                    <i class="fas fa-envelope text-muted"></i>
                                </span>
                                <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                                    TextMode="Email" required="true" placeholder="your@email.com"></asp:TextBox>
                            </div>
                        </div>
                        
                        <!-- Password Field -->
                        <div class="mb-4">
                            <label for="txtPassword" class="form-label text-secondary small fw-bold text-uppercase mb-1">
                                <i class="fas fa-lock me-1"></i>Password
                            </label>
                            <div class="input-group">
                                <span class="input-group-text bg-light border-end-0">
                                    <i class="fas fa-lock text-muted"></i>
                                </span>
                                <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control password-field" 
                                    TextMode="Password" required="true" placeholder="••••••••"></asp:TextBox>
                                <button class="btn btn-outline-secondary border-start-0 toggle-password" type="button">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                        
                        <!-- Login Button -->
                        <div class="d-flex justify-content-center mb-3">
                            <asp:Button ID="btnLogin" runat="server" Text="Login" 
                                CssClass="btn btn-primary btn-lg fw-semibold py-2 px-5" 
                                OnClick="btnLogin_Click" style="min-width: 200px;" />
                        </div>

                        <!-- Forgot Password -->
                        <div class="text-center mb-3">
                            <a href="ForgotPassword.aspx" class="text-decoration-none">
                                <small class="text-primary fw-medium">Forgot password?</small>
                            </a>
                        </div>
                    </div>

                    <!-- Register Now -->
                    <div class="text-center mt-3 pt-2 border-top">
                        <span class="text-muted small">Don't have an account?</span>
                        <asp:HyperLink ID="lnkRegisterNow" runat="server" NavigateUrl="Register.aspx" 
                            CssClass="text-decoration-none ms-1">
                            <span class="text-primary fw-medium">Create account</span>
                        </asp:HyperLink>
                    </div>

                    <!-- Message Display -->
                    <div class="mt-3 text-center">
                        <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible fade show mb-0" 
                            EnableViewState="false" Visible="false"></asp:Label>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style type="text/css">
        :root {
            --admin-color: #4a6bdf;
            --pm-color: #2c9a7a;
            --tl-color: #e67e22;
            --tm-color: #7e57c2;
            --primary-color: #3a7bd5;
            --primary-hover: #2c6ec7;
        }
        
        body {
            background-color: #f8fafc;
            font-family: 'Segoe UI', system-ui, -apple-system, sans-serif;
        }
        
        body.preload * {
            transition: none !important;
        }
        
        .card {
            border-radius: 0.75rem;
            border: none;
            box-shadow: 0 0.5rem 1rem rgba(0, 0, 0, 0.05);
            transition: all 0.3s ease;
            will-change: transform, box-shadow, border-color;
        }
        
        .card-header {
            border-bottom: none;
            transition: background-color 0.3s ease;
            background: linear-gradient(135deg, #3a7bd5, #00d2ff);
        }
        
        /* Role-specific card styling */
        .admin-card {
            border: 1px solid var(--admin-color);
            box-shadow: 0 0.5rem 1rem rgba(74, 107, 223, 0.1);
        }
        
        .pm-card {
            border: 1px solid var(--pm-color);
            box-shadow: 0 0.5rem 1rem rgba(44, 154, 122, 0.1);
        }
        
        .tl-card {
            border: 1px solid var(--tl-color);
            box-shadow: 0 0.5rem 1rem rgba(230, 126, 34, 0.1);
        }
        
        .tm-card {
            border: 1px solid var(--tm-color);
            box-shadow: 0 0.5rem 1rem rgba(126, 87, 194, 0.1);
        }
        
        .form-control, .form-select {
            height: 3rem;
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            border-left: 0;
            transition: all 0.3s ease;
            border-color: #e2e8f0;
        }
        
        .form-control:focus, .form-select:focus {
            border-color: var(--primary-color);
            box-shadow: 0 0 0 0.25rem rgba(58, 123, 213, 0.1);
        }
        
        .input-group-text {
            border-right: 0;
            background-color: #f8fafc;
            min-width: 3rem;
            transition: all 0.3s ease;
            border-color: #e2e8f0;
        }
        
        /* Button styling */
        .btn-primary {
            background-color: var(--primary-color);
            border-color: var(--primary-color);
        }
        
        .btn-primary:hover {
            background-color: var(--primary-hover);
            border-color: var(--primary-hover);
        }
        
        /* Role-specific button styling */
        .admin-btn {
            background-color: var(--admin-color);
            border-color: var(--admin-color);
        }
        
        .pm-btn {
            background-color: var(--pm-color);
            border-color: var(--pm-color);
        }
        
        .tl-btn {
            background-color: var(--tl-color);
            border-color: var(--tl-color);
        }
        
        .tm-btn {
            background-color: var(--tm-color);
            border-color: var(--tm-color);
        }
        
        /* Role-specific dropdown options */
        .role-dropdown option[value="Admin"] {
            color: var(--admin-color);
            font-weight: 500;
        }
        
        .role-dropdown option[value="ProjectManager"] {
            color: var(--pm-color);
            font-weight: 500;
        }
        
        .role-dropdown option[value="TeamLead"] {
            color: var(--tl-color);
            font-weight: 500;
        }
        
        .role-dropdown option[value="TeamMember"] {
            color: var(--tm-color);
            font-weight: 500;
        }
        
        /* Text link styling */
        .text-primary {
            color: var(--primary-color) !important;
        }
    </style>

    <script type="text/javascript">
        // Immediately apply preload class
        document.body.className += ' preload';

        function applyRoleStyling() {
            try {
                const roleDropdown = document.getElementById('<%= ddlRole.ClientID %>');
                if (!roleDropdown) return;

                const card = document.getElementById('<%= loginCard.ClientID %>');
                const header = document.getElementById('<%= loginHeader.ClientID %>');
                const loginBtn = document.getElementById('<%= btnLogin.ClientID %>');
                
                // Reset all classes first
                if (card) {
                    card.className = 'card shadow-sm';
                    card.style.border = 'none';
                }
                
                if (loginBtn) {
                    loginBtn.className = 'btn btn-primary btn-lg fw-semibold py-2 px-5';
                    loginBtn.style.minWidth = '200px';
                }

                // Apply role-specific styling
                switch (roleDropdown.value) {
                    case 'Admin':
                        if (card) card.classList.add('admin-card');
                        if (header) header.style.background = 'linear-gradient(135deg, #4a6bdf, #6a8bef)';
                        if (loginBtn) {
                            loginBtn.classList.remove('btn-primary');
                            loginBtn.classList.add('admin-btn');
                        }
                        break;
                    case 'ProjectManager':
                        if (card) card.classList.add('pm-card');
                        if (header) header.style.background = 'linear-gradient(135deg, #2c9a7a, #4cba9a)';
                        if (loginBtn) {
                            loginBtn.classList.remove('btn-primary');
                            loginBtn.classList.add('pm-btn');
                        }
                        break;
                    case 'TeamLead':
                        if (card) card.classList.add('tl-card');
                        if (header) header.style.background = 'linear-gradient(135deg, #e67e22, #ff9e42)';
                        if (loginBtn) {
                            loginBtn.classList.remove('btn-primary');
                            loginBtn.classList.add('tl-btn');
                        }
                        break;
                    case 'TeamMember':
                        if (card) card.classList.add('tm-card');
                        if (header) header.style.background = 'linear-gradient(135deg, #7e57c2, #9e77e2)';
                        if (loginBtn) {
                            loginBtn.classList.remove('btn-primary');
                            loginBtn.classList.add('tm-btn');
                        }
                        break;
                    default:
                        if (header) header.style.background = 'linear-gradient(135deg, #3a7bd5, #00d2ff)';
                        if (loginBtn) {
                            loginBtn.classList.remove('admin-btn', 'pm-btn', 'tl-btn', 'tm-btn');
                            loginBtn.classList.add('btn-primary');
                        }
                }
            } catch (e) {
                console.error('Error applying role styling:', e);
            }
        }

        function initializePage() {
            try {
                // Password toggle
                const togglePassword = document.querySelector('.toggle-password');
                const passwordField = document.querySelector('.password-field');

                if (togglePassword && passwordField) {
                    togglePassword.addEventListener('click', function() {
                        const type = passwordField.getAttribute('type') === 'password' ? 'text' : 'password';
                        passwordField.setAttribute('type', type);
                        const icon = this.querySelector('i');
                        if (icon) {
                            icon.classList.toggle('fa-eye');
                            icon.classList.toggle('fa-eye-slash');
                        }
                    });
                }

                // Role dropdown change handler
                const roleDropdown = document.getElementById('<%= ddlRole.ClientID %>');
                if (roleDropdown) {
                    // Apply initial styling
                    applyRoleStyling();

                    // Add change event listener
                    roleDropdown.addEventListener('change', applyRoleStyling);
                }

                // Remove preload class after short delay
                setTimeout(function () {
                    document.body.classList.remove('preload');
                }, 100);
            } catch (e) {
                console.error('Page initialization error:', e);
            }
        }

        // Use both DOMContentLoaded and load events for maximum compatibility
        document.addEventListener('DOMContentLoaded', initializePage);
        window.addEventListener('load', initializePage);
    </script>
</asp:Content>