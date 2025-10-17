<%@ Page Title="" Language="C#" MasterPageFile="~/user/userdashboard.Master" AutoEventWireup="true" CodeBehind="userdaseboard.aspx.cs" Inherits="Footwear.user.userdaseboard" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="ContentPlaceHolder2">
    <section class="hero">
        <div class="hero-content">
            <h1>Step Into Style</h1>
            <p>
                Discover our premium collection of footwear for every occasion</p>
            <a href="products.html" class="btn btn-primary">Shop Now</a>
        </div>
        <div class="hero-image">
            <img src="https://images.unsplash.com/photo-1549298916-b41d501d3772?w=800&h=600&fit=crop" alt="Premium footwear collection">
        </div>
    </section>


                <!-- Featured Products -->
                <section class="featured-products">
                    <div class="container">
                        <h2>Featured Products</h2>
                        <div class="products-grid" id="featured-products">
                            <!-- Products will be loaded by JavaScript -->
                        </div>
                        <div class="text-center">
                            <a href="products.html" class="btn btn-secondary">View All Products</a>
                        </div>
                    </div>
    </section>

                <!-- Categories -->
                <section class="categories">
                    <div class="container">
                        <h2>Shop by Category</h2>
                        <div class="categories-grid">
                            <div class="category-card">
                                <img src="https://images.unsplash.com/photo-1595950653106-6c9ebd614d3a?w=400&h=300&fit=crop" alt="Men's footwear">
                                <h3>Men's</h3>
                                <a href="products.html?category=men" class="btn btn-outline">Shop Men's</a>
                            </div>
                            <div class="category-card">
                                <img src="https://images.unsplash.com/photo-1543163521-1bf539c55dd2?w=400&h=300&fit=crop" alt="Women's footwear">
                                <h3>Women's</h3>
                                <a href="products.html?category=women" class="btn btn-outline">Shop Women's</a>
                            </div>
                            <div class="category-card">
                                <img src="https://images.unsplash.com/photo-1542291026-7eec264c27ff?w=400&h=300&fit=crop" alt="Kids' footwear">
                                <h3>Kids'</h3>
                                <a href="products.html?category=kids" class="btn btn-outline">Shop Kids'</a>
                            </div>
                            <div class="category-card">
                                <img src="https://images.unsplash.com/photo-1606107557195-0e29a4b5b4aa?w=400&h=300&fit=crop" alt="Sports footwear">
                                <h3>Sports</h3>
                                <a href="products.html?category=sports" class="btn btn-outline">Shop Sports</a>
                            </div>
                        </div>
                    </div>
    </section>

                <!-- Newsletter -->
                <section class="newsletter">
                    <div class="container">
                        <div class="newsletter-content">
                            <h2>Stay Updated</h2>
                            <p>
                                Subscribe to our newsletter for the latest trends and exclusive offers</p>
                            <form class="newsletter-form" id="newsletter-form">
                                <input type="email" placeholder="Enter your email" required>
                                <button type="submit" class="btn btn-primary">
                                    Subscribe
                                </button>
                            </form>
                        </div>
                    </div>
    </section>
</asp:Content>

