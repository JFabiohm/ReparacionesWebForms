<%@ Page Title="Reparaciones" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Reparaciones.aspx.cs" Inherits="ReparacionesWebForms.Pages.Reparaciones" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <h2>Reparaciones</h2>
  <div class="filters">
    <label>Desde:</label><asp:TextBox ID="txtDesde" runat="server" TextMode="Date" />
    <label>Hasta:</label><asp:TextBox ID="txtHasta" runat="server" TextMode="Date" />
    <label>Estado:</label>
      <asp:DropDownList ID="ddlEstado" runat="server">
        <asp:ListItem Text="(Todos)" Value=""></asp:ListItem>
        <asp:ListItem>Pendiente</asp:ListItem>
        <asp:ListItem>EnProceso</asp:ListItem>
        <asp:ListItem>Finalizada</asp:ListItem>
        <asp:ListItem>Cancelada</asp:ListItem>
      </asp:DropDownList>
    <label>Técnico:</label><asp:DropDownList ID="ddlTecnico" runat="server" />
    <asp:Button ID="btnBuscar" runat="server" Text="Buscar" OnClick="btnBuscar_Click" />
  </div>

  <asp:GridView ID="gv" runat="server" AutoGenerateColumns="False" DataKeyNames="ReparacionID"
    OnRowEditing="gv_RowEditing" OnRowCancelingEdit="gv_RowCancelingEdit" OnRowUpdating="gv_RowUpdating" OnRowDeleting="gv_RowDeleting">
    <Columns>
      <asp:BoundField DataField="ReparacionID" HeaderText="ID" ReadOnly="true" />
      <asp:BoundField DataField="EquipoID" HeaderText="EquipoID" />
      <asp:BoundField DataField="FechaSolicitud" HeaderText="FechaSolicitud" ReadOnly="true" />
      <asp:BoundField DataField="Estado" HeaderText="Estado" />
      <asp:CommandField ShowEditButton="True" ShowDeleteButton="True" />
    </Columns>
  </asp:GridView>

  <h3>Agregar</h3>
  <label>EquipoID: </label><asp:TextBox ID="txt_EquipoID" runat="server" />
  <asp:RequiredFieldValidator runat="server" ControlToValidate="txt_EquipoID" ErrorMessage="EquipoID requerido" ForeColor="Red" /><br />
  <label>Estado: </label><asp:TextBox ID="txt_Estado" runat="server" Text="Pendiente" />
  <asp:RequiredFieldValidator runat="server" ControlToValidate="txt_Estado" ErrorMessage="Estado requerido" ForeColor="Red" /><br />
  <asp:Button ID="btnAdd" runat="server" Text="Agregar" OnClick="btnAdd_Click" />
  <asp:ValidationSummary runat="server" ForeColor="Red" />
</asp:Content>