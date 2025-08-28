<%@ Page Title="DetallesReparacion" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="DetallesReparacion.aspx.cs" Inherits="ReparacionesWebForms.Pages.DetallesReparacion" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <h2>DetallesReparacion</h2>
  <asp:GridView ID="gv" runat="server" AutoGenerateColumns="False" DataKeyNames="DetalleID"
    OnRowEditing="gv_RowEditing" OnRowCancelingEdit="gv_RowCancelingEdit" OnRowUpdating="gv_RowUpdating" OnRowDeleting="gv_RowDeleting">
    <Columns><asp:BoundField DataField="DetalleID" HeaderText="ID" ReadOnly="true" /></Columns><Columns><asp:BoundField DataField="ReparacionID" HeaderText="ReparacionID" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="Descripcion" HeaderText="Descripcion" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="FechaInicio" HeaderText="FechaInicio" ReadOnly="false" /></Columns><Columns><asp:BoundField DataField="FechaFin" HeaderText="FechaFin" ReadOnly="false" /></Columns>
    <Columns>
        <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>
  </asp:GridView>

  <h3>Agregar</h3>
  <label>ReparacionID: </label><asp:TextBox ID="txt_ReparacionID" runat="server" /><br /><label>Descripcion: </label><asp:TextBox ID="txt_Descripcion" runat="server" /><br /><label>FechaInicio: </label><asp:TextBox ID="txt_FechaInicio" runat="server" /><br /><label>FechaFin: </label><asp:TextBox ID="txt_FechaFin" runat="server" /><br />
  <asp:Button ID="btnAdd" runat="server" Text="Agregar" OnClick="btnAdd_Click" />
</asp:Content>
