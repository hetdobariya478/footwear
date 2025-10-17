<%@ Page Title="" Language="C#" MasterPageFile="~/admin/AddProduct.Master" AutoEventWireup="true" CodeBehind="analytics.aspx.cs" Inherits="Footwear.admin.analytics" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <main class="admin-main">
        <div class="admin-container">
            <div class="admin-header">
                <h1>Analytics</h1>
                <p>Track your store's performance and insights.</p>
            </div>

            <!-- Analytics Overview -->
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

            <!-- Revenue Chart -->
            <div class="admin-section">
                <h2>Revenue Overview</h2>
                <div class="chart-container">
                    <canvas id="revenue-chart" width="400" height="200"></canvas>
                </div>
            </div>

            <!-- Orders Chart -->
            <div class="admin-section">
                <h2>Orders Overview</h2>
                <div class="chart-container">
                    <canvas id="orders-chart" width="400" height="200"></canvas>
                </div>
            </div>

            <!-- Top Products -->
            <div class="admin-section">
                <h2>Top Selling Products</h2>
                <div class="table-container">
                    <table class="admin-table">
                        <thead>
                            <tr>
                                <th>Product</th>
                                <th>Category</th>
                                <th>Price</th>
                                <th>Sales</th>
                                <th>Revenue</th>
                            </tr>
                        </thead>
                        <tbody id="top-products-table">
                            <!-- Top products will be loaded by JavaScript -->
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Recent Activity -->
            <div class="admin-section">
                <h2>Recent Activity</h2>
                <div class="activity-list" id="recent-activity">
                    <!-- Recent activity will be loaded by JavaScript -->
                </div>
            </div>
        </div>
    </main>

</asp:Content>

