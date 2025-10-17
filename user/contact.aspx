<%@ Page Title="" Language="C#" MasterPageFile="~/user/userdashboard.Master" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="Footwear.user.contact" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <section class="contact-header">
    <div class="container">
        <h1>Contact Us</h1>
        <p>We'd love to hear from you. Get in touch with us!</p>
    </div>
</section>

<!-- Contact Content -->
<section class="contact-content">
    <div class="container">
        <div class="contact-grid">
            <div class="contact-info">
                <h2>Get in Touch</h2>
                <div class="contact-item">
                    <h3>Address</h3>
                    <p>123 Fashion Street<br>New York, NY 10001</p>
                </div>
                <div class="contact-item">
                    <h3>Phone</h3>
                    <p>+1 (555) 123-4567</p>
                </div>
                <div class="contact-item">
                    <h3>Email</h3>
                    <p>info@footwear.com</p>
                </div>
                <div class="contact-item">
                    <h3>Business Hours</h3>
                    <p>Monday - Friday: 9:00 AM - 6:00 PM<br>Saturday: 10:00 AM - 4:00 PM<br>Sunday: Closed</p>
                </div>
            </div>
            
            <div class="contact-form-container">
                <form class="contact-form" id="contact-form">
                    <h2>Send us a Message</h2>
                    <div class="form-group">
                        <label for="name">Name *</label>
                        <input type="text" id="name" name="name" required>
                        <span class="error-message" id="name-error"></span>
                    </div>
                    <div class="form-group">
                        <label for="email">Email *</label>
                        <input type="email" id="email" name="email" required>
                        <span class="error-message" id="email-error"></span>
                    </div>
                    <div class="form-group">
                        <label for="subject">Subject *</label>
                        <input type="text" id="subject" name="subject" required>
                        <span class="error-message" id="subject-error"></span>
                    </div>
                    <div class="form-group">
                        <label for="message">Message *</label>
                        <textarea id="message" name="message" rows="5" required></textarea>
                        <span class="error-message" id="message-error"></span>
                    </div>
                    <button type="submit" class="btn btn-primary">Send Message</button>
                </form>
            </div>
        </div>
    </div>
</section>

<!-- Map Section -->
<section class="map-section">
    <div class="container">
        <h2>Find Us</h2>
        <div class="map-placeholder">
            <p>📍 Interactive map would be embedded here</p>
            <p>123 Fashion Street, New York, NY 10001</p>
        </div>
    </div>
</section>

<!-- FAQ Section -->
<section class="faq-section">
    <div class="container">
        <h2>Frequently Asked Questions</h2>
        <div class="faq-grid">
            <div class="faq-item">
                <h3>What is your return policy?</h3>
                <p>We offer a 30-day return policy for all unworn items in their original packaging.</p>
            </div>
            <div class="faq-item">
                <h3>How long does shipping take?</h3>
                <p>Standard shipping takes 3-5 business days, while express shipping takes 1-2 business days.</p>
            </div>
            <div class="faq-item">
                <h3>Do you offer international shipping?</h3>
                <p>Yes, we ship to over 50 countries worldwide with various shipping options.</p>
            </div>
            <div class="faq-item">
                <h3>How do I find my size?</h3>
                <p>Check our size guide on each product page or contact our customer service for assistance.</p>
            </div>
        </div>
    </div>
</section>
</asp:Content>

