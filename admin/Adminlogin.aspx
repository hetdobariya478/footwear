<%@ Page Title="" Language="C#" MasterPageFile="~/admin/Site1Admin.Master" AutoEventWireup="true" CodeBehind="Adminlogin.aspx.cs" Inherits="Footwear.admin.Adminlogin" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Admin Login - FootWear</title>
        <link rel="stylesheet" href="../css/styles.css">
        <link rel="stylesheet" href="css/admin.css">
    </head>
    <body>
        <section class="auth-section">
            <div class="container">
                <div class="auth-container">
                    <div class="auth-form-container" style="max-width: 480px; margin: 0 auto;">
                        <h1>Admin Login</h1>
                        <p>Sign in to manage the store</p>

                        <form id="admin-login-form" class="auth-form">
                            <div class="form-group">
                                <%-- <label for="admin-email">Admin Email *</label>
                            <input type="email" id="admin-email" name="email" required>
                            <span class="error-message" id="admin-email-error"></span--%>
                                <asp:Label ID="Label1" runat="server" Text="UserName"></asp:Label>
                                <asp:TextBox ID="txtunm" runat="server" placeholder="Enter Your UserName" CssClass="form-control"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Plase Enter Your Name" ControlToValidate="txtunm" ForeColor="Red" Display="Dynamic" Font-Size="Small"></asp:RequiredFieldValidator>

                            </div>
                            <div class="form-group">
                                <%--  <label for="admin-password">Password *</label>
                            <input type="password" id="admin-password" name="password" required>
                            <span class="error-message" id="admin-password-error"></span>--%>
                                <asp:Label ID="Label2" runat="server" Text="Password"></asp:Label>
                                <asp:TextBox ID="txtpass" runat="server" placeholder="Enter Your Password" TextMode="Password" CssClass="form-control"></asp:TextBox>
                                <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Plase Enter Your Password" ControlToValidate="txtpass" ForeColor="Red" Display="Dynamic" Font-Size="Small"></asp:RequiredFieldValidator>
                            </div>
                            <%--<button type="submit" class="btn btn-primary btn-full">Sign In</button>--%>
                            <asp:Button ID="Button1" class="btn btn-primary btn-full" runat="server" Text="Login" OnClick="Button1_Click" />
                        </form>

                        <div class="auth-switch" style="margin-top: 16px;">
                            <p><a href="../index.html">Back to website</a></p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <div class="toast" id="toast"></div>

        <script>
            document.addEventListener('DOMContentLoaded', function () {
                const form = document.getElementById('admin-login-form');
                form.addEventListener('submit', function (e) {
                    e.preventDefault();
                    const email = document.getElementById('admin-email').value.trim();
                    const password = document.getElementById('admin-password').value.trim();

                    if (!email || !/^([^\s@]+)@([^\s@]+)\.([^\s@]+)$/.test(email)) {
                        document.getElementById('admin-email-error').textContent = 'Valid email is required';
                        return;
                    } else {
                        document.getElementById('admin-email-error').textContent = '';
                    }
                    if (!password) {
                        document.getElementById('admin-password-error').textContent = 'Password is required';
                        return;
                    } else {
                        document.getElementById('admin-password-error').textContent = '';
                    }

                    if (email === 'admin@footwear.com' && (password === 'admin123' || password === atob('YWRtaW4xMjM='))) {
                        const adminUser = { id: 1, name: 'Admin', email: 'admin@footwear.com' };
                        localStorage.setItem('currentUser', JSON.stringify(adminUser));
                        window.location.href = 'index.html';
                    } else {
                        const toast = document.getElementById('toast');
                        toast.textContent = 'Invalid admin credentials';
                        toast.className = 'toast error show';
                        setTimeout(() => toast.classList.remove('show'), 3000);
                    }
                });
            });
        </script>
    </body>
    </html>
</asp:Content>

