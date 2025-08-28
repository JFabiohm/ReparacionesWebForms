using System;
using System.Data;
using System.Data.SqlClient;

namespace ReparacionesWebForms.Pages {
  public partial class Reportes : System.Web.UI.Page {
    protected void Page_Load(object sender, EventArgs e) {
      if(!IsPostBack) {
        CargarTecnicos();
      }
    }
    void CargarTecnicos(){
      var dt = Data.Table("usp_Tecnicos_Listar");
      ddlTecnico.DataSource = dt;
      ddlTecnico.DataTextField = "Nombre";
      ddlTecnico.DataValueField = "TecnicoID";
      ddlTecnico.DataBind();
      ddlTecnico.Items.Insert(0, new System.Web.UI.WebControls.ListItem("(Todos)",""));
    }
    protected void btnFiltrar_Click(object sender, EventArgs e) {
      DateTime d1, d2;
      var p1 = new SqlParameter("@Desde", DateTime.TryParse(txtDesde.Text, out d1) ? (object)d1 : DBNull.Value);
      var p2 = new SqlParameter("@Hasta", DateTime.TryParse(txtHasta.Text, out d2) ? (object)d2 : DBNull.Value);
      var p3 = new SqlParameter("@Estado", string.IsNullOrEmpty(ddlEstado.SelectedValue)? (object)DBNull.Value : ddlEstado.SelectedValue);
      var p4 = new SqlParameter("@TecnicoID", string.IsNullOrEmpty(ddlTecnico.SelectedValue)? (object)DBNull.Value : int.Parse(ddlTecnico.SelectedValue));
      gvReporte.DataSource = Data.Table("usp_Reportes_Reparaciones", p1,p2,p3,p4);
      gvReporte.DataBind();
    }
  }
}