<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="Footwear.register" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <!DOCTYPE html>
    <html>
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Register - FootWear</title>
        <link rel="stylesheet" href="css/styles.css">
    </head>
    <body>
        <!-- Navigation -->
      <%--  <nav class="navbar">
            <div class="nav-container">
                <div class="nav-logo">
                    <a href="index.html">FootWear</a>
                </div>
                <div class="nav-menu" id="nav-menu">
                    <a href="index.html" class="nav-link">Home</a>
                    <a href="about.html" class="nav-link">About</a>
                    <div class="nav-dropdown">
                        <a href="products.html" class="nav-link">Products</a>
                        <div class="dropdown-content">
                            <a href="products.html?category=men">Men</a>
                            <a href="products.html?category=women">Women</a>
                            <a href="products.html?category=kids">Kids</a>
                            <a href="products.html?category=sports">Sports</a>
                            <a href="products.html?category=casual">Casual</a>
                        </div>
                    </div>
                    <a href="contact.html" class="nav-link">Contact</a>
                    <a href="cart.html" class="nav-link cart-link">Cart <span class="cart-count" id="cart-count">0</span>
                    </a>
                    <div class="nav-auth" id="nav-auth">
                        <a href="login.html" class="nav-link">Login</a>
                        <a href="register.html" class="nav-link active">Register</a>
                    </div>
                </div>
                <div class="nav-toggle" id="nav-toggle">
                    <span class="bar"></span>
                    <span class="bar"></span>
                    <span class="bar"></span>
                </div>
            </div>
        </nav>--%>

        <!-- Register Section -->
        <section class="auth-section">
            <div class="container">
                <div class="auth-container">
                    <div class="auth-form-container">
                        <h1>Create Account</h1>
                        <p>Join FootWear and start your shopping journey</p>

                        <form class="auth-form" id="register-form">
                            <div class="form-row">
                                <div class="form-group">
                                    <%-- <label for="first-name">First Name *</label>
                                <input type="text" id="first-name" name="firstName" required>
                                <span class="error-message" id="first-name-error"></span>--%>
                                    <asp:Label ID="Label1" runat="server" Text="UserName"></asp:Label><br />
                                    <asp:TextBox ID="txtunm" runat="server" Placeholder="Enter Your User Name"></asp:TextBox>

                                </div>
                                <div class="form-group">
                                    <%--  <label for="last-name">Last Name *</label>
                                <input type="text" id="last-name" name="lastName" required>--%>

                                    <asp:Label ID="Label2" runat="server" Text="Password"></asp:Label><br />
                                    <asp:TextBox ID="txtpass" runat="server" Placeholder="Enter Your Password"></asp:TextBox>
                                </div>
                            </div>

                            <div class="form-group">
                                <%-- <label for="register-email">Email Address *</label>
                            <input type="email" id="register-email" name="email" required>
                            <span class="error-message" id="register-email-error"></span>--%>
                                <asp:Label ID="Label6" runat="server" Text="Name"></asp:Label><br />
                                <asp:TextBox ID="txtnm" runat="server" Placeholder="Enter Your Name"></asp:TextBox>
                            </div>

                            <div class="form-group">
                                <%-- <label for="register-password">Password *</label>
                            <input type="password" id="register-password" name="password" required>
                            <span class="error-message" id="register-password-error"></span>
                            <div class="password-strength" id="password-strength">
                                <div class="strength-bar">
                                    <div class="strength-fill" id="strength-fill"></div>
                                </div>
                                <span class="strength-text" id="strength-text">Password strength</span>
                            </div>--%>
                                
                            </div>

                            <div class="form-group">
                                <%-- <label for="confirm-password">Confirm Password *</label>
                            <input type="password" id="confirm-password" name="confirmPassword" required>
                            <span class="error-message" id="confirm-password-error"></span>--%>
                                <asp:Label ID="Label4" runat="server" Text="Gender"></asp:Label><br />
                                <asp:RadioButtonList ID="rdbgrn" runat="server" RepeatDirection="Horizontal">
                                    <asp:ListItem>Male</asp:ListItem>
                                    <asp:ListItem>Female</asp:ListItem>
                                </asp:RadioButtonList>
                            </div>

                            <div class="form-group">
                                <%--  <label for="phone">Phone Number</label>
                            <input type="tel" id="phone" name="phone">
                            <span class="error-message" id="phone-error"></span>--%>
                                <asp:Label ID="Label5" runat="server" Text="Email"></asp:Label><br />
                                <asp:TextBox ID="txteml" runat="server" Placeholder="Enter Your Email"></asp:TextBox>

                            </div>



                            <%-- <button type="submit" class="btn btn-primary btn-full">Create Account</button>
                            --%>
                            <asp:Button ID="Button1" runat="server" Text="Register" class="btn btn-primary btn-full" OnClick="Button1_Click" />



                        </form>

                        <div class="auth-switch">
                            <p>Already have an account? <a href="login.html">Sign in here</a></p>
                        </div>
                    </div>

                    <div class="auth-image">
                        <img src="https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=600&h=800&fit=crop" alt="Stylish footwear">
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="footer">
            <div class="container">
                <div class="footer-content">
                    <div class="footer-section">
                        <h3>FootWear</h3>
                        <p>Your trusted partner for premium footwear since 2020.</p>
                    </div>
                    <div class="footer-section">
                        <h4>Quick Links</h4>
                        <ul>
                            <li><a href="index.html">Home</a></li>
                            <li><a href="about.html">About</a></li>
                            <li><a href="products.html">Products</a></li>
                            <li><a href="contact.html">Contact</a></li>
                        </ul>
                    </div>
                    <div class="footer-section">
                        <h4>Customer Service</h4>
                        <ul>
                            <li><a href="#">Size Guide</a></li>
                            <li><a href="#">Shipping Info</a></li>
                            <li><a href="#">Returns</a></li>
                            <li><a href="#">FAQ</a></li>
                        </ul>
                    </div>
                    <div class="footer-section">
                        <h4>Connect</h4>
                        <div class="social-links">
                            <a href="#" aria-label="Facebook">Facebook</a>
                            <a href="#" aria-label="Instagram">Instagram</a>
                            <a href="#" aria-label="Twitter">Twitter</a>
                        </div>
                    </div>
                </div>
                <div class="footer-bottom">
                    <p>&copy; 2024 FootWear. All rights reserved.</p>
                </div>
            </div>
        </footer>

        <!-- Toast Notification -->
        <div class="toast" id="toast"></div>

        <script src="js/app.js"></script>
    </body>
    </html>
</asp:Content>

