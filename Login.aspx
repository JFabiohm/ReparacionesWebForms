<%@ Page Title="Login" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="ReparacionesWebForms.Login" %>
<asp:Content ID="Content1" ContentPlaceHolderID="MainContent" runat="server">
    <h2>Login (demo)</h2>
    <asp:Label runat="server" AssociatedControlID="txtCorreo" Text="Correo:"></asp:Label>
    <asp:TextBox ID="txtCorreo" runat="server" Width="300"></asp:TextBox><br />
    <asp:Label runat="server" AssociatedControlID="txtTelefono" Text="Teléfono:"></asp:Label>
    <asp:TextBox ID="txtTelefono" runat="server" Width="200"></asp:TextBox><br />
    <asp:Button ID="btnLogin" runat="server" Text="Ingresar" OnClick="btnLogin_Click" />
    <asp:Label ID="lblMsg" runat="server" CssClass="msg"></asp:Label>
</asp:Content>