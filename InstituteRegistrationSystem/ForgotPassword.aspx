<%@ Page Title="Forgot Password" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="ForgotPassword.aspx.cs" Inherits="InstituteRegistrationSystem.ForgotPassword" %>


<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container forgot-password-container">
        <div class="forgot-password-card-wrapper">
            <div class="card shadow-sm">
                <div class="card-header text-white bg-primary">
                    <div class="card-header-content">
                        <i class="fas fa-key card-header-icon"></i>
                        <h4 class="card-title">Password Recovery</h4>
                    </div>
                </div>
                <div class="card-body">
                    <!-- Email Input -->
                    <div class="form-group">
                        <label for="txtEmail" class="form-label">
                            <i class="fas fa-envelope input-icon"></i>Email Address
                        </label>
                        <div class="input-group">
                            <span class="input-group-text">
                                <i class="fas fa-envelope text-muted"></i>
                            </span>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" 
                                TextMode="Email" required="true" placeholder="your@email.com"></asp:TextBox>
                        </div>
                    </div>
                    
                    <!-- Verification Code (Initially Hidden) -->
                    <div id="verificationSection" runat="server" visible="false" class="verification-section">
                        <div class="form-group">
                            <label for="txtVerificationCode" class="form-label">
                                <i class="fas fa-shield-alt input-icon"></i>Verification Code
                            </label>
                            <div class="input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-shield-alt text-muted"></i>
                                </span>
                                <asp:TextBox ID="txtVerificationCode" runat="server" CssClass="form-control" 
                                    required="true" placeholder="Enter 6-digit code"></asp:TextBox>
                            </div>
                        </div>
                        
                        <!-- New Password -->
                        <div class="form-group">
                            <label for="txtNewPassword" class="form-label">
                                <i class="fas fa-lock input-icon"></i>New Password
                            </label>
                            <div class="input-group password-input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-lock text-muted"></i>
                                </span>
                                <asp:TextBox ID="txtNewPassword" runat="server" CssClass="form-control password-field" 
                                    TextMode="Password" required="true" placeholder="••••••••"></asp:TextBox>
                                <button class="btn btn-outline-secondary toggle-password" type="button">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                            <small class="form-text password-hint">Minimum 8 characters with at least 1 uppercase, 1 lowercase, and 1 number</small>
                        </div>
                        
                        <!-- Confirm Password -->
                        <div class="form-group">
                            <label for="txtConfirmPassword" class="form-label">
                                <i class="fas fa-lock input-icon"></i>Confirm Password
                            </label>
                            <div class="input-group password-input-group">
                                <span class="input-group-text">
                                    <i class="fas fa-lock text-muted"></i>
                                </span>
                                <asp:TextBox ID="txtConfirmPassword" runat="server" CssClass="form-control password-field" 
                                    TextMode="Password" required="true" placeholder="••••••••"></asp:TextBox>
                                <button class="btn btn-outline-secondary toggle-password" type="button">
                                    <i class="fas fa-eye"></i>
                                </button>
                            </div>
                        </div>
                    </div>
                    
                    <!-- Buttons -->
                    <div class="form-group button-group">
                        <asp:Button ID="btnSendCode" runat="server" Text="Send Verification Code" 
                            CssClass="btn btn-primary btn-action" OnClick="btnSendCode_Click" />
                        <asp:Button ID="btnResetPassword" runat="server" Text="Reset Password" 
                            CssClass="btn btn-success btn-action" Visible="false" OnClick="btnResetPassword_Click" />
                    </div>
                    
                    <!-- Back to Login Link -->
                    <div class="back-to-login">
                        <asp:HyperLink ID="lnkLogin" runat="server" NavigateUrl="~/Login.aspx" 
                            CssClass="btn btn-outline-secondary">
                            <i class="fas fa-arrow-left"></i> Back to Login
                        </asp:HyperLink>
                    </div>
                    
                    <!-- Message Display -->
                    <asp:Label ID="lblMessage" runat="server" CssClass="alert alert-dismissible fade show message-alert" 
                        EnableViewState="false" Visible="false"></asp:Label>
                </div>
            </div>
        </div>
    </div>

    <style type="text/css">
        /* Main container styling */
        .forgot-password-container {
            min-height: 90vh;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 20px;
        }
        
        /* Card wrapper */
        .forgot-password-card-wrapper {
            width: 100%;
            max-width: 450px;
        }
        
        /* Card styling */
        .card {
            border-radius: 8px;
            overflow: hidden;
            border: none;
        }
        
        /* Card header */
        .card-header {
            padding: 1.25rem;
            border-bottom: none;
        }
        
        .card-header-content {
            display: flex;
            align-items: center;
            justify-content: center;
        }
        
        .card-header-icon {
            margin-right: 12px;
            font-size: 1.5rem;
        }
        
        .card-title {
            margin: 0;
            font-size: 1.5rem;
            font-weight: 600;
        }
        
        /* Card body */
        .card-body {
            padding: 2rem;
        }
        
        /* Form elements */
        .form-group {
            margin-bottom: 1.5rem;
        }
        
        .form-label {
            display: block;
            margin-bottom: 0.5rem;
            font-weight: 600;
            color: #495057;
            font-size: 0.8rem;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        .input-icon {
            margin-right: 8px;
            color: #6c757d;
        }
        
        .input-group {
            margin-bottom: 0.25rem;
        }
        
        .input-group-text {
            background-color: #f8f9fa;
            border-right: none;
            color: #6c757d;
        }
        
        .form-control {
            padding: 0.75rem 1rem;
            border-left: none;
            transition: border-color 0.15s ease-in-out, box-shadow 0.15s ease-in-out;
        }
        
        .form-control:focus {
            box-shadow: 0 0 0 0.2rem rgba(0, 123, 255, 0.1);
            border-color: #80bdff;
        }
        
        /* Password fields */
        .password-input-group .form-control {
            border-right: none;
        }
        
        .password-input-group .toggle-password {
            border-left: none;
            background-color: #f8f9fa;
        }
        
        .password-hint {
            color: #6c757d;
            font-size: 0.75rem;
            margin-top: 0.25rem;
        }
        
        /* Buttons */
        .button-group {
            margin-top: 2rem;
        }
        
        .btn-action {
            width: 100%;
            padding: 0.75rem;
            font-weight: 600;
            border-radius: 4px;
            margin-bottom: 1rem;
            transition: all 0.2s ease;
        }
        
        .btn-action:hover {
            transform: translateY(-1px);
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.1);
        }
        
        /* Back to login */
        .back-to-login {
            text-align: center;
            margin-top: 1.5rem;
            padding-top: 1.5rem;
            border-top: 1px solid #e9ecef;
        }
        
        .back-to-login .btn {
            padding: 0.5rem 1rem;
            font-size: 0.9rem;
        }
        
        
         /* Message alert - FINAL FIX */
        .message-alert {
            margin-top: 1.5rem;
            padding: 0.75rem 1.25rem;
            border-radius: 4px;
            display: block;
            white-space: normal;
            line-height: 1.6;
            text-align: left;
            border: none !important;
            background-color: transparent !important;
            color: inherit;
        }

        /* Error message styling */
        .message-alert.alert-danger {
            color: #721c24;
        }

        /* Remove any box shadow or extra spacing */
        .message-alert.alert-dismissible {
            padding-right: 1.25rem;
        }

        /* Remove close button if not needed */
        .message-alert .close {
            display: none;
        }

        /* Email address styling */
        .message-alert .email-address {
            word-break: break-word;
            color: #0066cc;
            font-weight: 500;
            display: inline;
        }

        /* Natural paragraph spacing */
        .message-alert p {
            margin: 0 0 0.5rem 0;
        }

        .message-alert p:last-child {
            margin-bottom: 0;
        }
        
        /* Responsive adjustments */
        @media (max-width: 576px) {
            .card-body {
                padding: 1.5rem;
            }
            
            .card-title {
                font-size: 1.25rem;
            }
        }
    </style>

    <script type="text/javascript">
        // Password visibility toggle
        document.addEventListener('DOMContentLoaded', function () {
            const toggleButtons = document.querySelectorAll('.toggle-password');

            toggleButtons.forEach(button => {
                button.addEventListener('click', function () {
                    const passwordField = this.closest('.password-input-group').querySelector('.password-field');
                    const icon = this.querySelector('i');

                    // Toggle the type attribute
                    const type = passwordField.getAttribute('type') === 'password' ? 'text' : 'password';
                    passwordField.setAttribute('type', type);

                    // Toggle the eye icon
                    icon.classList.toggle('fa-eye');
                    icon.classList.toggle('fa-eye-slash');

                    // Toggle button color for better visual feedback
                    this.classList.toggle('btn-secondary');
                    this.classList.toggle('btn-outline-secondary');
                });
            });
        });
    </script>
</asp:Content>