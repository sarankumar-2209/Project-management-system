<%@ Page Title="Account Activation" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" 
    CodeBehind="Activation.aspx.cs" Inherits="InstituteRegistrationSystem.Activation" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container d-flex align-items-center justify-content-center" style="min-height: 90vh;">
        <div class="w-100" style="max-width: 500px;">
            <div class="card shadow-lg border-0 animate__animated animate__fadeInUp">
                <div class="card-header bg-gradient-info text-white py-3">
                    <div class="d-flex align-items-center justify-content-center">
                        <i class="fas fa-user-check fa-sm me-2"></i>
                        <h4 class="mb-0 font-weight-bold">Account Activation</h4>
                    </div>
                </div>
                <div class="card-body p-4">
                    <!-- Information Alert -->
                    <div class="alert alert-info d-flex align-items-start">
                        <i class="fas fa-info-circle fa-sm me-2 mt-1"></i>
                        <div>
                            <strong>Activation Required</strong>
                            <p class="mb-0">An activation key has been sent to your email address. 
                            Please enter it below to activate your account.</p>
                        </div>
                    </div>
                    
                    <!-- Email Field (Read-only) -->
                    <div class="form-group mb-4">
                        <label class="form-label text-secondary small font-weight-bold text-uppercase mb-1">
                            <i class="fas fa-envelope fa-sm me-2"></i>Email Address
                        </label>
                        <div class="input-group">
                            <span class="input-group-text bg-light">
                                <i class="fas fa-envelope fa-sm text-muted"></i>
                            </span>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control bg-light" ReadOnly="true"></asp:TextBox>
                        </div>
                    </div>
                    
                    <!-- Activation Key Field -->
                    <div class="form-group mb-4">
                        <label class="form-label text-secondary small font-weight-bold text-uppercase mb-1">
                            <i class="fas fa-key fa-sm me-2"></i>Activation Key
                        </label>
                        <div class="input-group">
                            <span class="input-group-text bg-light">
                                <i class="fas fa-key fa-sm text-muted"></i>
                            </span>
                            <asp:TextBox ID="txtActivationKey" runat="server" CssClass="form-control" 
                                placeholder="Enter the 6-digit code" required="true"></asp:TextBox>
                        </div>
                        <small class="form-text text-muted mt-1">
                            <i class="fas fa-clock fa-sm me-2"></i>This code expires in 30 minutes
                        </small>
                    </div>
                    
                    <!-- Activate Button -->
                    <div class="form-group mt-4 text-center">
                        <asp:Button ID="btnActivate" runat="server" Text="Activate Account" 
                            CssClass="btn btn-info btn-lg px-5 py-2 font-weight-bold" 
                            OnClick="btnActivate_Click" />
                    </div>
                    
                    <!-- Resend Link -->
                    <div class="text-center mt-4 pt-3 border-top">
                        <p class="small mb-2">Didn't receive the code?</p>
                        <asp:HyperLink ID="lnkResend" runat="server" NavigateUrl="~/ResendActivation.aspx" 
                            CssClass="btn btn-outline-info">
                            <i class="fas fa-paper-plane fa-sm me-2"></i>Resend Activation Code
                        </asp:HyperLink>
                    </div>
                    
                    <!-- Message Panel -->
                    <asp:Panel ID="pnlMessage" runat="server" CssClass="mt-4" Visible="false">
                        <div class="alert alert-dismissible fade show shadow-sm">
                            <button type="button" class="close" data-dismiss="alert" aria-label="Close">
                                <span aria-hidden="true">&times;</span>
                            </button>
                            <div class="d-flex align-items-center">
                                <asp:Literal ID="litMessage" runat="server"></asp:Literal>
                            </div>
                        </div>
                    </asp:Panel>
                </div>
            </div>
        </div>
    </div>

    <style type="text/css">
        body {
            background-color: #f8f9fc;
        }

        .card {
            border-radius: 0.75rem;
            overflow: hidden;
            border: none;
        }

        .card-header {
            border-bottom: none;
        }

        .bg-gradient-info {
            background: linear-gradient(135deg, #17a2b8, #1abc9c);
        }

        .form-control {
            height: calc(2.5em + 0.75rem + 2px);
            padding: 0.5rem 1rem;
            border-radius: 0.5rem;
            transition: all 0.2s;
        }

        .form-control:focus {
            border-color: #17a2b8;
            box-shadow: 0 0 0 0.2rem rgba(23, 162, 184, 0.25);
        }

        .input-group-text {
            background-color: #f8f9fa;
            border-radius: 0.5rem 0 0 0.5rem !important;
            padding: 0.5rem 0.75rem;
        }

        .btn-info {
            background-color: #17a2b8;
            border-color: #17a2b8;
            transition: all 0.3s;
        }

        .btn-info:hover {
            background-color: #138496;
            border-color: #117a8b;
            transform: translateY(-2px);
        }

        .btn-outline-info {
            color: #17a2b8;
            border-color: #17a2b8;
        }

        .btn-outline-info:hover {
            background-color: #17a2b8;
            color: white;
        }

        .alert-info {
            background-color: #e8f4f8;
            border-color: #b8e2f0;
            color: #0c5460;
            border-radius: 0.5rem;
        }

        .bg-light {
            background-color: #f8f9fa !important;
        }

        .animate__animated {
            animation-duration: 0.5s;
        }

        /* Responsive */
        @media (max-width: 575.98px) {
            .card {
                border-radius: 0;
            }

            .card-body {
                padding: 1.5rem;
            }

            .btn {
                width: 100%;
            }
        }

        /* Spacing helpers for icons (fallback if Bootstrap 4 used) */
        .me-2 {
            margin-right: 0.5rem !important;
        }
    </style>
</asp:Content>
