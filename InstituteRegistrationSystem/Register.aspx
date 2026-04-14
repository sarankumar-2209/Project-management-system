<%@ Page Title="Institute Registration" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="InstituteRegistrationSystem.Register" %>

<asp:Content ID="BodyContent" ContentPlaceHolderID="MainContent" runat="server">
    <div class="container py-5">
        <div class="row justify-content-center">
            <div class="col-md-7 col-lg-6 mx-auto">
                <div class="card shadow border-0">
                    <div class="card-header d-flex align-items-center gap-2">
                        <i class="fas fa-building label-icon text-white"></i>
                        <h4 class="text-white mb-0">Institute Registration</h4>
                    </div>

                    <div class="card-body px-4 py-4">
                        <div class="row">
                            <!-- Left Column -->
                            <div class="col-md-6 mb-4">
                                <div class="form-group mb-4">
                                    <label><i class="fas fa-school label-icon"></i>Institute Name</label>
                                    <asp:TextBox ID="txtInstituteName" runat="server" CssClass="form-control" placeholder="Enter institute name" />
                                </div>

                                <div class="form-group mb-4">
                                    <label><i class="fas fa-lock label-icon"></i>Password</label>
                                    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Create password" />
                                    <small class="form-text text-muted">Min 8 characters including 1 number</small>
                                </div>

                                <div class="form-group mb-4">
                                    <label><i class="fas fa-phone label-icon"></i>Contact Number</label>
                                    <asp:TextBox ID="txtContactNumber" runat="server" CssClass="form-control" placeholder="+91 9876543210" />
                                </div>

                                <div class="form-group mb-4">
                                    <label><i class="fas fa-tags label-icon"></i>Institute Type</label>
                                    <asp:DropDownList ID="ddlInstituteType" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="Select Type" Value="" />
                                        <asp:ListItem Text="Educational" Value="Educational" />
                                        <asp:ListItem Text="Research" Value="Research" />
                                        <asp:ListItem Text="Corporate" Value="Corporate" />
                                        <asp:ListItem Text="Government" Value="Government" />
                                        <asp:ListItem Text="Non-Profit" Value="Non-Profit" />
                                    </asp:DropDownList>
                                </div>

                                <div class="form-group mb-4">
                                    <label><i class="fas fa-info-circle label-icon"></i>Other Information</label>
                                    <asp:TextBox ID="txtOtherInfo" runat="server" TextMode="MultiLine" Rows="3" CssClass="form-control" placeholder="Additional details" />
                                </div>
                            </div>

                            <!-- Right Column -->
                            <div class="col-md-6 mb-4">
                                <div class="form-group mb-4">
                                    <label><i class="fas fa-id-card label-icon"></i>Institute ID</label>
                                    <asp:TextBox ID="txtInstituteID" runat="server" CssClass="form-control" placeholder="Enter institute ID" />
                                </div>

                                <div class="form-group mb-4">
                                    <label><i class="fas fa-key label-icon"></i>Confirm Password</label>
                                    <asp:TextBox ID="txtConfirmPassword" runat="server" TextMode="Password" CssClass="form-control" placeholder="Confirm password" />
                                    <asp:CompareValidator ID="CompareValidator1" runat="server" ControlToValidate="txtConfirmPassword" ControlToCompare="txtPassword"
                                        ErrorMessage="Passwords do not match!" CssClass="text-danger small" Display="Dynamic" />
                                </div>

                                <div class="form-group mb-4">
                                    <label><i class="fas fa-globe label-icon"></i>Website</label>
                                    <asp:TextBox ID="txtWebsite" runat="server" CssClass="form-control" placeholder="https://example.com" />
                                </div>

                                <div class="form-group mb-4">
                                    <label><i class="fas fa-envelope label-icon"></i>Email</label>
                                    <asp:TextBox ID="txtEmail" runat="server" TextMode="Email" CssClass="form-control" placeholder="email@domain.com" />
                                    <asp:RegularExpressionValidator ID="RegularExpressionValidator1" runat="server"
                                        ControlToValidate="txtEmail" ErrorMessage="Invalid email format"
                                        ValidationExpression="\w+([-+.']\w+)*@\w+([-.]\w+)*\.\w+([-.]\w+)*"
                                        CssClass="text-danger small" Display="Dynamic" />
                                </div>

                                <div class="form-group mb-2">
                                    <label><i class="fas fa-user-tag label-icon"></i>User Role</label>
                                    <asp:DropDownList ID="ddlUserRole" runat="server" CssClass="form-control">
                                        <asp:ListItem Text="Select Role" Value="" />
                                        <asp:ListItem Text="Admin" Value="Admin" />
                                        <asp:ListItem Text="Project Manager" Value="ProjectManager" />
                                        <asp:ListItem Text="Team Lead" Value="TeamLead" />
                                        <asp:ListItem Text="Team Member" Value="TeamMember" />
                                    </asp:DropDownList>
                                </div>

                                <!-- Buttons slightly downward -->
                                <div class="form-group mt-4 pt-2">
                                    <div class="row">
                                        <div class="col-6 pe-1">
                                            <asp:Button ID="btnSubmit" runat="server" Text="Register" CssClass="btn btn-primary btn-lg w-100" OnClick="btnSubmit_Click" />
                                        </div>
                                        <div class="col-6 ps-1">
                                            <asp:Button ID="btnReset" runat="server" Text="Reset" CssClass="btn btn-outline-secondary btn-lg w-100" CausesValidation="false" OnClick="btnReset_Click" />
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>

                        <asp:Label ID="lblMessage" runat="server" CssClass="d-block mt-4 alert alert-dismissible fade show text-center" EnableViewState="false" Visible="false" />
                    </div>

                    <div class="card-footer text-center py-3">
                        <p class="mb-0">Already have an account? <a href="Login.aspx" class="text-primary fw-bold">Sign In</a></p>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <style type="text/css">
        body {
            background-color: #f8f9fc;
            font-family: 'Segoe UI', 'Roboto', sans-serif;
        }

        .card {
            border-radius: 0.75rem;
            box-shadow: 0 6px 18px rgba(0, 0, 0, 0.06);
        }

        .card-header {
            background: linear-gradient(135deg, #4e73df 0%, #224abe 100%);
            color: #fff;
            font-size: 1.25rem;
            font-weight: 600;
            padding: 1.2rem 1.5rem;
            border-top-left-radius: 0.75rem;
            border-top-right-radius: 0.75rem;
        }

        .form-group label {
            font-weight: 600;
            display: flex;
            align-items: center;
            gap: 8px;
            color: #4e4e4e;
            font-size: 0.95rem;
        }

        .label-icon {
            font-size: 0.9rem;
            width: 1.25rem;
            text-align: center;
            color: #4e73df;
        }

        .form-control {
            border-radius: 0.5rem;
            font-size: 0.95rem;
            padding: 0.6rem 0.9rem;
            transition: border-color 0.2s;
            height: auto;
        }

        .form-control:focus {
            border-color: #4e73df;
            box-shadow: 0 0 0 0.2rem rgba(78, 115, 223, 0.25);
        }

        .btn {
            font-size: 1rem;
            border-radius: 0.5rem;
        }

        .btn-primary {
            background-color: #4e73df;
            border: none;
        }

        .btn-primary:hover {
            background-color: #2e59d9;
        }

        .btn-outline-secondary {
            border-color: #d1d3e2;
            color: #5a5c69;
        }

        .btn-outline-secondary:hover {
            background-color: #f8f9fa;
        }

        .alert {
            border-radius: 6px;
            font-size: 0.95rem;
        }

        .card-footer {
            background-color: #f1f2f6;
            font-size: 0.95rem;
            border-bottom-left-radius: 0.75rem;
            border-bottom-right-radius: 0.75rem;
        }

        @media (max-width: 576px) {
            .card {
                margin: 0 1rem;
            }
        }
    </style>
</asp:Content>
