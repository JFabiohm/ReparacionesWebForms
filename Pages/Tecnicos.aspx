<%@ Page Title="Tecnicos" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Tecnicos.aspx.cs" Inherits="ReparacionesWebForms.Pages.Tecnicos" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <h2>Tecnicos</h2>
  <asp:GridView ID="gv" runat="server" AutoGenerateColumns="False" DataKeyNames="TecnicoID"
    OnRowEditing="gv_RowEditing" OnRowCancelingEdit="gv_RowCancelingEdit" OnRowUpdating="gv_RowUpdating" OnRowDeleting="gv_RowDeleting">
    <Columns><asp:BoundField DataField="TecnicoID" HeaderText="ID" ReadOnly="true" /></Columns><Columns><asp:BoundField DataField="Nombre" HeaderText="Nombre" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="Especialidad" HeaderText="Especialidad" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="Activo" HeaderText="Activo" ReadOnly="false" /></Columns>
    <Columns>
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>
  </asp:GridView>

  <h3>Agregar</h3>
  <label>Nombre: </label><asp:TextBox ID="txt_Nombre" runat="server" /><br /><label>Especialidad: </label><asp:TextBox ID="txt_Especialidad" runat="server" /><br />
  <asp:Button ID="btnAdd" runat="server" Text="Agregar" OnClick="btnAdd_Click" />
</asp:Content>
