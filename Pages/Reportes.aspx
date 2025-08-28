<%@ Page Title="Reportes" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Reportes.aspx.cs" Inherits="ReparacionesWebForms.Pages.Reportes" %>
<asp:Content ID="c1" ContentPlaceHolderID="MainContent" runat="server">
  <h2>Reportes de Reparaciones</h2>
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
    <asp:Button ID="btnFiltrar" runat="server" Text="Generar" OnClick="btnFiltrar_Click" />
  </div>
  <asp:GridView ID="gvReporte" runat="server" AutoGenerateColumns="true"></asp:GridView>
</asp:Content>