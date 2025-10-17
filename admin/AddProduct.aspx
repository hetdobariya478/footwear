<%@ Page Title="" Language="C#" MasterPageFile="~/admin/AddProduct.Master" AutoEventWireup="true" CodeBehind="AddProduct.aspx.cs" Inherits="Footwear.admin.AddProduct1" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <!-- Main Content -->
    <main class="admin-main">
        <div class="add-product-container">
            <div class="add-product-header">
                <h1>Add New Product</h1>
                <p>Fill in the details below to add a new product to your store</p>
            </div>

            <div class="product-form-container">
                <form id="addProductForm" class="product-form">
                    <!-- Basic Information -->
                    <div class="form-section">
                        <h2>Product Details</h2>
                        <div class="form-group">
                            <label for="productName">Product Name *</label>
                            <%--<input type="text" id="productName" name="productName" required>--%>
                            <asp:TextBox ID="productName" runat="server"></asp:TextBox>
                        </div>

                        <div class="form-group">
                            <label for="productCategory">Category *</label>
                            <%-- <select id="productCategory" name="productCategory" required>
                                            <option value="">Select Category</option>
                                            <option value="sneakers">Sneakers</option>
                                            <option value="sports">Sports</option>
                                            <option value="casual">Casual</option>
                                            <option value="formal">Formal</option>
                                        </select>--%>
                            <asp:DropDownList ID="productCategory" runat="server">
                                <asp:ListItem>Select Category</asp:ListItem>
                                <asp:ListItem>Sneakers</asp:ListItem>
                                <asp:ListItem>Sports</asp:ListItem>
                                <asp:ListItem>Casual</asp:ListItem>
                                <asp:ListItem>Formal</asp:ListItem>
                            </asp:DropDownList>
                        </div>

                        <div class="form-grid">
                            <div class="form-group">
                                <label for="productPrice">Price (₹) *</label>
                                <%--<input type="number" id="productPrice" name="productPrice" min="0" step="10" required>--%>
                                <asp:TextBox ID="productPrice" runat="server"></asp:TextBox>
                            </div>
                            <div class="form-group">
                                <label for="productStock">Stock *</label>
                                <%--<input type="number" id="productStock" name="productStock" min="0" required>--%>
                                <asp:TextBox ID="productStock" runat="server"></asp:TextBox>
                            </div>
                        </div>

                        <div class="form-group">
                            <label for="productDescription">Description</label>
                            <%--<textarea id="productDescription" name="productDescription" rows="3"></textarea>--%>
                            <asp:TextBox ID="productDescription" runat="server"></asp:TextBox>
                        </div>
                    </div>

                    <!-- Product Images -->
                    <div class="form-section">
                        <h2>Product Images</h2>
                        <div class="form-group">
                            <label>Main Image *</label>
                            <%-- <div class="file-upload">
                                            <%--<input type="file" id="mainImage" name="mainImage" accept="image/*" required>--%>
                            <%--<label for="mainImage" class="file-upload-label">Choose Image</label>
                                        </div>
                                        <div id="mainImagePreview" class="image-preview"></div>--%>
                            <asp:FileUpload ID="mainImage" runat="server" />
                        </div>

                        <%-- <div class="form-group">
                                        <label>Additional Images</label>
                                        <div class="file-upload">
                                            <input type="file" id="additionalImages" name="additionalImages"
                                                accept="image/*" multiple>
                                            <label for="additionalImages" class="file-upload-label">Choose Additional Images</label>
                                            <span id="additionalImagesName" class="file-name">No files chosen</span>
                                        </div>
                                        <div id="additionalImagesPreview" class="image-previews"></div>
                                    </div>--%>
                    </div>

                    <!-- Form Actions -->
                    <div class="form-actions">
                        <%--<button type="button" class="btn btn-secondary" onclick="window.history.back()">
                                        Cancel
                                    </button>--%>                                    <%--<button type="submit" class="btn btn-primary">
                                        <span>Save Product</span>
                                    </button>--%>
                        <asp:Button ID="btnsvprod" runat="server" class="btn btn-primary" Text="Save Product" OnClick="btnsvprod_Click" />
                    </div>
                    <br />
                    <br />
                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" OnRowCommand="GridView1_RowCommand">
                        <Columns>
                            <asp:TemplateField HeaderText="Product Name">
                                <ItemTemplate>
                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("ProductName") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Category">
                                <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Category") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Price">
                                <ItemTemplate>
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("Price") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Stock">
                                <ItemTemplate>
                                    <asp:Label ID="Label4" runat="server" Text='<%# Eval("Stock") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Description">
                                <ItemTemplate>
                                    <asp:Label ID="Label5" runat="server" Text='<%# Eval("Description") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="MainImage">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" Height="100" Width="100" ImageUrl='<%# Eval("MainImage") %>' />
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Edit">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lbedit" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_edit">Edit</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                            <asp:TemplateField HeaderText="Remove">
                                <ItemTemplate>
                                    <asp:LinkButton ID="lbremove" runat="server" CommandArgument='<%# Eval("Id") %>' CommandName="cmd_remove">Remove</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>

                </form>
            </div>
        </div>
    </main>
    </div>

</asp:Content>

