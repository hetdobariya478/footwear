<%@ Page Title="" Language="C#" MasterPageFile="~/admin/AddProduct.Master" AutoEventWireup="true" CodeBehind="index.aspx.cs" Inherits="Footwear.admin.index" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main class="admin-main">
        <div class="admin-container">
            <div class="admin-header">
                <h1>Dashboard</h1>
                <p>Welcome back, Admin! Here's what's happening with your store.</p>
            </div>

            <!-- Stats Cards -->
            <div class="stats-grid">
                <div class="stat-card">
                    <div class="stat-icon">💰</div>
                    <div class="stat-content">
                        <h3 id="total-revenue">$0.00</h3>
                        <p>Total Revenue</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">📦</div>
                    <div class="stat-content">
                        <h3 id="total-orders">0</h3>
                        <p>Total Orders</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">👟</div>
                    <div class="stat-content">
                        <h3 id="total-products">0</h3>
                        <p>Products</p>
                    </div>
                </div>
                <div class="stat-card">
                    <div class="stat-icon">👥</div>
                    <div class="stat-content">
                        <h3 id="total-users">0</h3>
                        <p>Users</p>
                    </div>
                </div>
            </div>

            <!-- Recent Orders -->
            <div class="admin-section">
                <div class="section-header">
                    <h2>Recent Orders</h2>
                    <a href="orders.html" class="btn btn-primary">View All</a>
                </div>
                <div class="table-container">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Order ID</th>
                                <th>Customer</th>
                                <th>Total</th>
                                <th>Status</th>
                                <th>Date</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="recent-orders">
                            <!-- Orders will be loaded by JavaScript -->
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Top Products -->
            <div class="admin-section">
                <div class="section-header">
                    <h2>Top Products</h2>
                    <a href="products.html" class="btn btn-primary">Manage Products</a>
                </div>
                <div class="table-container">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Category</th>
                                <th>Price</th>
                                <th>Stock</th>
                                <th>Sales</th>
                                <th>Actions</th>
                            </tr>
                        </thead>
                        <tbody id="top-products">
                            <!-- Products will be loaded by JavaScript -->
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Quick Actions -->
            <div class="admin-section">
                <h2>Quick Actions</h2>
                <div class="quick-actions">
                    <a href="products.html?action=add" class="quick-action-card">
                        <div class="action-icon">➕</div>
                        <h3>Add Product</h3>
                        <p>Add a new product to your store</p>
                    </a>
                    <a href="categories.html" class="quick-action-card">
                        <div class="action-icon">🏷️</div>
                        <h3>Manage Categories</h3>
                        <p>Add or edit product categories</p>
                    </a>
                    <a href="menu.html" class="quick-action-card">
                        <div class="action-icon">📜</div>
                        <h3>Edit Menu</h3>
                        <p>Customize site navigation</p>
                    </a>
                    <a href="analytics.html" class="quick-action-card">
                        <div class="action-icon">📊</div>
                        <h3>View Analytics</h3>
                        <p>Check store performance</p>
                    </a>
                </div>
            </div>
        </div>
    </main>
    </div>


</asp:Content>

