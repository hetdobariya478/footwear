<%@ Page Title="" Language="C#" MasterPageFile="~/Site1.Master" AutoEventWireup="true" CodeBehind="login.aspx.cs" Inherits="Footwear.login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - FootWear</title>
    <link rel="stylesheet" href="css/styles.css">
</head>
<body>
    <!-- Navigation -->
   <%-- <nav class="navbar">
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
                <a href="cart.html" class="nav-link cart-link">
                    Cart <span class="cart-count" id="cart-count">0</span>
                </a>
                <div class="nav-auth" id="nav-auth">
                    <a href="login.html" class="nav-link active">Login</a>
                    <a href="register.html" class="nav-link">Register</a>
                </div>
            </div>
            <div class="nav-toggle" id="nav-toggle">
                <span class="bar"></span>
                <span class="bar"></span>
                <span class="bar"></span>
            </div>
        </div>
    </nav>--%>

    <!-- Login Section -->
    <section class="auth-section">
        <div class="container">
            <div class="auth-container">
                <div class="auth-form-container">
                    <h1>Welcome Back</h1>
                    <p>Sign in to your account to continue shopping</p>
                    
                    <form class="auth-form" id="login-form">
                        <div class="form-group">
                           <%-- <label for="login-email">Email Address *</label>
                            <input type="email" id="login-email" name="email" required>
                            <span class="error-message" id="login-email-error"></span>--%>
                             <asp:Label ID="Label1" runat="server" Text="Username:"></asp:Label>
     <asp:TextBox ID="txteml" runat="server" placeholder="Enter UserName"></asp:TextBox>
                        </div>
                        
                        <div class="form-group">
                           <%-- <label for="login-password">Password *</label>
                            <input type="password" id="login-password" name="password" required>
                            <span class="error-message" id="login-password-error"></span>--%>
                             <asp:Label ID="Label2" runat="server" Text="Password:"></asp:Label>
     <asp:TextBox ID="txtpw" runat="server"  placeholder="Enter Password" TextMode="Password"></asp:TextBox>
                        </div>
                        
                        <div class="form-options">
                            <label class="checkbox-label">
                                <input type="checkbox" id="remember-me" name="remember">
                                <span class="checkmark"></span>
                                Remember me
                            </label>
                            <a href="#" class="forgot-password">Forgot Password?</a>
                        </div>
                        
                       <%-- <button type="submit" class="btn btn-primary btn-full">Sign In</button>--%>
                        <asp:Button ID="Button1" runat="server" Text="Login" class="btn btn-primary btn-full" OnClick="Button1_Click" />
                        
                        
                        
                        
                    </form>
                    
                    <div class="auth-switch">
                        <p>Don't have an account? <a href="register.aspx">Sign up here</a></p>
                    </div>
                </div>
                
                <div class="auth-image">
                    <img src="https://images.unsplash.com/photo-1549298916-b41d501d3772?w=600&h=800&fit=crop" alt="Premium footwear">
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

