<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Adminregister.aspx.cs" Inherits="Footwear.admin.Adminregister" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', sans-serif;
        }

        body {
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            background-color: #f8f9fa;
        }

        .container {
            background-color: #fff;
            padding: 2rem;
            width: 350px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            border-radius: 8px;
        }

        .form-box h2 {
            margin-bottom: 0.5rem;
            color: #1c1c1c;
        }

        .form-box p {
            margin-bottom: 1.5rem;
            color: #666;
            font-size: 0.95rem;
        }

        label {
            display: block;
            margin-bottom: 5px;
            color: #333;
            font-size: 0.9rem;
        }

        input {
            width: 100%;
            padding: 10px;
            margin-bottom: 1rem;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 1rem;
        }

        button {
            width: 100%;
            background-color: #233142;
            color: #fff;
            padding: 10px;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
            cursor: pointer;
        }

            button:hover {
                background-color: #1a2532;
            }

        a {
            display: block;
            margin-top: 1rem;
            text-align: center;
            color: #007bff;
            text-decoration: none;
            font-size: 0.9rem;
        }

            a:hover {
                text-decoration: underline;
            }

        .form-button {
            width: 100%;
            background-color: #233142;
            color: #fff;
            padding: 10px;
            border: none;
            border-radius: 5px;
            font-size: 1rem;
            cursor: pointer;
            transition: background-color 0.3s ease;
            margin-top: 10px;
        }

            .form-button:hover {
                background-color: #1a2532;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <h2>Admin Register</h2>
            <p>Create an admin account to manage the store</p>

            <%--  <label for="name">Full Name *</label>
      <input type="text" id="name" name="name" required>--%>
            <b>
                <asp:Label ID="Label1" runat="server" Text="UserName:"></asp:Label></b>
            <asp:TextBox ID="txtunm" runat="server" Placeholder="Your UserName"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ErrorMessage="Plase Enter Your Name" ControlToValidate="txtunm" ForeColor="Red" Display="Dynamic" Font-Size="Small"></asp:RequiredFieldValidator>

            <%--  <label for="email">Admin Email *</label>
      <input type="email" id="email" name="email" required>--%>
            <b>
                <asp:Label ID="Label2" runat="server" Text="Password:"></asp:Label></b>
            <asp:TextBox ID="txtpass" runat="server" placeholder="Your Password"></asp:TextBox>
            <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ErrorMessage="Plase Enter Your Password" ControlToValidate="txtpass" ForeColor="Red" Display="Dynamic" Font-Size="Small"></asp:RequiredFieldValidator>

            <%--  <label for="password">Password *</label>
      <input type="password" id="password" name="password" required>--%>
            <b>
                <asp:Label ID="Label3" runat="server" Text="Confirm Password:"></asp:Label></b>
            <asp:TextBox ID="txtcpss" runat="server" placeholder="Confirm your Password"></asp:TextBox>
            <asp:CompareValidator ID="CompareValidator1" runat="server" ErrorMessage="Password & Confirm Password shoud be same..." ControlToCompare="txtpass" ControlToValidate="txtcpss" ForeColor="Red" Display="Dynamic" SetFocusOnError="true" Font-Size="Small"></asp:CompareValidator>
            <%--   <label for="confirmPassword">Confirm Password *</label>
      <input type="password" id="confirmPassword" name="confirmPassword" required>--%>
            <asp:Label ID="Label4" runat="server" Text="Confirm Password:"></asp:Label></b>
            <asp:TextBox ID="txtemail" runat="server" placeholder="Email"></asp:TextBox>
            <%--<button type="submit">Register</button>--%>
            <asp:Button ID="Button1" runat="server" CssClass="form-button" Text="Register" OnClick="Button1_Click" />

            <a href="index.html">Back to website</a>

        </div>
    </form>
</body>
</html>
