<%@ Page Title="Admin Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="AdminLogin.aspx.cs" Inherits="InstituteRegistrationSystem.AdminLogin" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="login-container">
        <div class="admin-login-wrapper">
            <div class="card admin-card">
                <div class="card-header admin-header text-center">
                    <div class="login-heading d-flex justify-content-center align-items-center mt-2 mb-0">
                        <i class="fas fa-user-shield login-icon"></i>
                        <h4 class="ml-2 mb-0">Admin Login</h4>
                    </div>
                </div>

                <div class="card-body">
                    <div class="form-group">
                        <label class="form-label">Institute ID</label>
                        <div class="input-group">
                            <div class="input-group-prepend">
                                <span class="input-group-text"><i class="fas fa-id-card"></i></span>
                            </div>
                            <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" placeholder="Enter institute ID" required="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-group">
                        <label class="form-label">Password</label>
                        <div class="input-group">
                            <div class="input-group-prepend">
                                <span class="input-group-text"><i class="fas fa-lock"></i></span>
                            </div>
                            <asp:TextBox ID="txtPassword" runat="server" CssClass="form-control" TextMode="Password" placeholder="Enter password" required="true"></asp:TextBox>
                        </div>
                    </div>

                    <div class="form-group text-center">
                        <asp:Button ID="btnLogin" runat="server" Text="Login" CssClass="btn btn-admin" OnClick="btnLogin_Click" />
                    </div>

                    <div class="form-group text-center mb-3">
                        <asp:HyperLink ID="lnkForgotPassword" runat="server" NavigateUrl="~/ForgotPassword.aspx" CssClass="text-muted small">
                            Forgot Password?
                        </asp:HyperLink>
                    </div>

                    <div class="text-center">
                        <asp:HyperLink ID="lnkGoHome" runat="server" NavigateUrl="~/Default.aspx" CssClass="go-home-link">
                            <i class="fas fa-home mr-2"></i>Go to Home Page
                        </asp:HyperLink>
                    </div>

                    <asp:Label ID="lblMessage" runat="server" CssClass="alert mt-3 d-block text-center" style="display:none;"></asp:Label>
                </div>

                <div class="card-footer text-center text-muted small">
                    &copy; 2016 Twinkle IT Solutions Pvt Ltd. All rights reserved.
                </div>
            </div>
        </div>
    </div>

    <style type="text/css">
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
        }

        .login-container {
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            background: linear-gradient(to right, #dfe9f3, #ffffff);
        }

        .admin-login-wrapper {
            width: 100%;
            max-width: 450px;
            padding: 1rem;
        }

        .admin-card {
            border-radius: 12px;
            overflow: hidden;
            box-shadow: 0 6px 25px rgba(0, 0, 0, 0.15);
            background: #ffffff;
            transition: transform 0.3s ease;
        }

        .admin-card:hover {
            transform: scale(1.01);
        }

        .admin-header {
            background-color: #004085;
            color: #fff;
            padding: 1.5rem 1.5rem;
        }

        .login-icon {
            font-size: 1.6rem;
            color: #ffffff;
        }

        .login-heading h4 {
            font-weight: 600;
            color: #ffffff;
            margin-left: 10px;
        }

        .card-body {
            padding: 2rem;
            background: #fff;
        }

        .form-label {
            font-weight: 600;
            margin-bottom: 0.3rem;
            color: #444;
            display: block;
        }

        .input-group {
            display: flex;
            align-items: center;
            margin-bottom: 1rem;
        }

        .input-group-text {
            background-color: #e9ecef;
            border: 1px solid #ced4da;
            border-right: none;
            padding: 0.5rem 0.75rem;
        }

        .form-control {
            flex: 1;
            border-left: none;
            border: 1px solid #ced4da;
            padding: 0.5rem 0.75rem;
            font-size: 0.95rem;
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .form-control:focus {
            border-color: #007bff;
            box-shadow: 0 0 0 2px rgba(0, 123, 255, 0.25);
            outline: none;
        }

        .btn-admin {
            background-color: #007bff;
            border: none;
            color: white;
            font-weight: 600;
            padding: 0.5rem 1.5rem;
            border-radius: 5px;
            transition: background-color 0.3s;
        }

        .btn-admin:hover {
            background-color: #0056b3;
        }

        .go-home-link {
            border: none !important;
            background: none !important;
            color: #007bff;
            font-weight: 500;
            text-decoration: underline;
            cursor: pointer;
            padding: 0;
            font-size: 1rem;
            display: inline-flex;
            align-items: center;
            justify-content: center;
        }

        .go-home-link i {
            margin-right: 0.5rem;
        }

        .go-home-link:hover {
            color: #0056b3;
            text-decoration: none;
        }

        .alert {
            background-color: #f1f1f1;
            color: #333;
            border: 1px solid #ddd;
            border-radius: 4px;
            padding: 0.75rem;
            font-size: 0.9rem;
            display: none;
        }

        .card-footer {
            background-color: #f8f9fa;
            font-size: 0.75rem;
            color: #666;
            padding: 1rem;
            border-top: none;
        }

        @media (max-width: 576px) {
            .admin-header {
                padding: 1.5rem 1rem;
            }

            .card-body {
                padding: 1.5rem 1rem;
            }

            .admin-login-wrapper {
                max-width: 100%;
                padding: 0.5rem;
            }
        }
    </style>
</asp:Content>
