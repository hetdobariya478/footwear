<%@ Page Title="" Language="C#" MasterPageFile="~/user/userdashboard.Master" AutoEventWireup="true" CodeBehind="cart.aspx.cs" Inherits="Footwear.user.cart" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" runat="server" ContentPlaceHolderID="ContentPlaceHolder2">
    <!-- Cart Header -->
    <section class="cart-header">
        <div class="container">
            <h1>Shopping Cart</h1>
        </div>
    </section>

    <!-- Cart Content -->
    <section class="cart-content">
        <div class="container">
            <div class="cart-container">
                <div class="cart-items" id="cart-items">
                    <asp:GridView runat="server" ID="gvCart" AutoGenerateColumns="False" DataKeyNames="Prod_Cart_Id" OnRowCommand="gvCart_RowCommand">
                        <Columns>
                            <asp:TemplateField HeaderText="Product Image">
                                <ItemTemplate>
                                    <asp:Image ID="Image1" runat="server" ImageUrl='<%# Eval("Prod_Image") %>' Height="100" Width="100" />
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Product Name">
                                <ItemTemplate>
                                    <asp:Label ID="Label1" runat="server" Text='<%# Eval("Prod_Name") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Product Price">
                                <ItemTemplate>
                                    <asp:Label ID="Label2" runat="server" Text='<%# Eval("Prod_Price") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Product Quantity">
                                <ItemTemplate>
                                    <asp:Label ID="Label3" runat="server" Text='<%# Eval("Prod_Quantity") %>'></asp:Label>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Quantity">
                                <ItemTemplate>
                                    <asp:TextBox ID="txtQuantity" runat="server" Text='<%# Eval("Prod_Quantity") %>'></asp:TextBox>
                                </ItemTemplate>
                            </asp:TemplateField>

                            <asp:TemplateField HeaderText="Action">
                                <ItemTemplate>
                                    <asp:LinkButton ID="btnRemove" runat="server" CommandName="Remove" CommandArgument='<%# Eval("Prod_Cart_Id") %>'>Remove</asp:LinkButton>
                                </ItemTemplate>
                            </asp:TemplateField>
                        </Columns>
                    </asp:GridView>

                    <asp:Button ID="txtUpdateCart" runat="server" Text="update cart" OnClick="txtUpdateCart_Click" />
                    <br />
                    <asp:Label ID="lblFinalTotal" runat="server" Text="lblFinalTotal"></asp:Label>
                </div>
            </div>
        </div>
    </section>
</asp:Content>

