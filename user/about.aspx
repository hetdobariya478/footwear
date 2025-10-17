<%@ Page Title="" Language="C#" MasterPageFile="~/user/userdashboard.Master" AutoEventWireup="true" CodeBehind="about.aspx.cs" Inherits="Footwear.user.about" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <section class="about-header">
        <div class="container">
            <h1>About FootWear</h1>
            <p>Your trusted partner for premium footwear since 2020</p>
        </div>
    </section>

    <!-- About Content -->
    <section class="about-content">
        <div class="container">
            <div class="about-grid">
                <div class="about-text">
                    <h2>Our Story</h2>
                    <p>Founded in 2020, FootWear has been dedicated to providing high-quality, stylish footwear for every occasion. We believe that great shoes are the foundation of a great outfit and can boost your confidence in every step you take.</p>

                    <p>Our journey began with a simple mission: to make premium footwear accessible to everyone. We carefully curate our collection from the finest manufacturers around the world, ensuring that every pair meets our high standards for quality, comfort, and style.</p>

                    <h3>Our Values</h3>
                    <ul>
                        <li><strong>Quality First:</strong> We never compromise on the quality of our products</li>
                        <li><strong>Customer Satisfaction:</strong> Your happiness is our top priority</li>
                        <li><strong>Sustainability:</strong> We're committed to environmentally responsible practices</li>
                        <li><strong>Innovation:</strong> We continuously improve our products and services</li>
                    </ul>
                </div>
                <div class="about-image">
                    <img src="https://images.unsplash.com/photo-1441986300917-64674bd600d8?w=600&h=400&fit=crop" alt="FootWear store interior">
                </div>
            </div>
        </div>
    </section>

    <!-- Team Section -->
    <section class="team-section">
        <div class="container">
            <h2>Meet Our Team</h2>
            <div class="team-grid">
                <div class="team-member">
                    <img src="https://images.unsplash.com/photo-1507003211169-0a1dd7228f2d?w=300&h=300&fit=crop&crop=face" alt="John Smith">
                    <h3>John Smith</h3>
                    <p>Founder & CEO</p>
                </div>
                <div class="team-member">
                    <img src="https://images.unsplash.com/photo-1494790108755-2616b612b786?w=300&h=300&fit=crop&crop=face" alt="Sarah Johnson">
                    <h3>Sarah Johnson</h3>
                    <p>Head of Design</p>
                </div>
                <div class="team-member">
                    <img src="https://images.unsplash.com/photo-1472099645785-5658abf4ff4e?w=300&h=300&fit=crop&crop=face" alt="Mike Davis">
                    <h3>Mike Davis</h3>
                    <p>Customer Experience Manager</p>
                </div>
            </div>
        </div>
    </section>

    <!-- Stats Section -->
    <section class="stats-section">
        <div class="container">
            <div class="stats-grid">
                <div class="stat-item">
                    <h3>10,000+</h3>
                    <p>Happy Customers</p>
                </div>
                <div class="stat-item">
                    <h3>500+</h3>
                    <p>Product Varieties</p>
                </div>
                <div class="stat-item">
                    <h3>50+</h3>
                    <p>Brands</p>
                </div>
                <div class="stat-item">
                    <h3>99%</h3>
                    <p>Customer Satisfaction</p>
                </div>
            </div>
        </div>
    </section>

</asp:Content>

