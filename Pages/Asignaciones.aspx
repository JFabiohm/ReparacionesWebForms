<%@ Page Title="Asignaciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Asignaciones.aspx.cs" Inherits="ReparacionesWebForms.Pages.Asignaciones" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <h2>Asignaciones</h2>
  <asp:GridView ID="gv" runat="server" AutoGenerateColumns="False" DataKeyNames="AsignacionID"
    OnRowEditing="gv_RowEditing" OnRowCancelingEdit="gv_RowCancelingEdit" OnRowUpdating="gv_RowUpdating" OnRowDeleting="gv_RowDeleting">
    <Columns><asp:BoundField DataField="AsignacionID" HeaderText="ID" ReadOnly="true" /></Columns><Columns><asp:BoundField DataField="ReparacionID" HeaderText="ReparacionID" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="TecnicoID" HeaderText="TecnicoID" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="FechaAsignacion" HeaderText="FechaAsignacion" ReadOnly="false" /></Columns>
    <Columns>
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>
  </asp:GridView>

  <h3>Agregar</h3>
  <label>ReparacionID: </label><asp:TextBox ID="txt_ReparacionID" runat="server" /><br /><label>TecnicoID: </label><asp:TextBox ID="txt_TecnicoID" runat="server" /><br />
  <asp:Button ID="btnAdd" runat="server" Text="Agregar" OnClick="btnAdd_Click" />
</asp:Content>
