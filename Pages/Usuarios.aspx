<%@ Page Title="Usuarios" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Usuarios.aspx.cs" Inherits="ReparacionesWebForms.Pages.Usuarios" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <h2>Usuarios</h2>
  <asp:GridView ID="gv" runat="server" AutoGenerateColumns="False" DataKeyNames="UsuarioID"
    OnRowEditing="gv_RowEditing" OnRowCancelingEdit="gv_RowCancelingEdit" OnRowUpdating="gv_RowUpdating" OnRowDeleting="gv_RowDeleting">
    <Columns>
      <asp:BoundField DataField="UsuarioID" HeaderText="ID" ReadOnly="true" />
      <asp:BoundField DataField="Nombre" HeaderText="Nombre" />
      <asp:BoundField DataField="CorreoElectronico" HeaderText="Correo" />
      <asp:BoundField DataField="Telefono" HeaderText="Teléfono" />
      <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>
  </asp:GridView>

  <h3>Agregar</h3>
  <label>Nombre: </label><asp:TextBox ID="txt_Nombre" runat="server" />
  <asp:RequiredFieldValidator runat="server" ControlToValidate="txt_Nombre" ErrorMessage="Nombre requerido" ForeColor="Red" /><br />

  <label>Correo: </label><asp:TextBox ID="txt_CorreoElectronico" runat="server" />
  <asp:RequiredFieldValidator runat="server" ControlToValidate="txt_CorreoElectronico" ErrorMessage="Correo requerido" ForeColor="Red" />
  <asp:RegularExpressionValidator runat="server" ControlToValidate="txt_CorreoElectronico" ErrorMessage="Correo inválido" ForeColor="Red" 
      ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$" /><br />

  <label>Teléfono: </label><asp:TextBox ID="txt_Telefono" runat="server" />
  <asp:RegularExpressionValidator runat="server" ControlToValidate="txt_Telefono" ErrorMessage="Solo dígitos y + -" ForeColor="Red" 
      ValidationExpression="^[0-9+\-\s]{7,20}$" /><br />

  <asp:Button ID="btnAdd" runat="server" Text="Agregar" OnClick="btnAdd_Click" />
  <asp:ValidationSummary runat="server" ForeColor="Red" />
</asp:Content>