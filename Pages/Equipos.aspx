<%@ Page Title="Equipos" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Equipos.aspx.cs" Inherits="ReparacionesWebForms.Pages.Equipos" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <h2>Equipos</h2>
  <asp:GridView ID="gv" runat="server" AutoGenerateColumns="False" DataKeyNames="EquipoID"
    OnRowEditing="gv_RowEditing" OnRowCancelingEdit="gv_RowCancelingEdit" OnRowUpdating="gv_RowUpdating" OnRowDeleting="gv_RowDeleting">
    <Columns><asp:BoundField DataField="EquipoID" HeaderText="ID" ReadOnly="true" /></Columns><Columns><asp:BoundField DataField="TipoEquipo" HeaderText="Tipo" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="Modelo" HeaderText="Modelo" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="UsuarioID" HeaderText="UsuarioID" ReadOnly="false" /></Columns>
    <Columns>
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>
  </asp:GridView>

  <h3>Agregar</h3>
  <label>TipoEquipo: </label><asp:TextBox ID="txt_TipoEquipo" runat="server" /><br /><label>Modelo: </label><asp:TextBox ID="txt_Modelo" runat="server" /><br /><label>UsuarioID: </label><asp:TextBox ID="txt_UsuarioID" runat="server" /><br />
  <asp:Button ID="btnAdd" runat="server" Text="Agregar" OnClick="btnAdd_Click" />
</asp:Content>
