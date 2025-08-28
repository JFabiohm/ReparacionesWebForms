using System;
using System.Data;
using System.Data.SqlClient;

namespace ReparacionesWebForms.Pages {
  public partial class Reparaciones : System.Web.UI.Page {
    protected void Page_Load(object sender, EventArgs e) { if(!IsPostBack){ CargarTecnicos(); Bind(); } }
    void CargarTecnicos(){
      var dt = Data.Table("usp_Tecnicos_Listar");
      ddlTecnico.DataSource = dt;
      ddlTecnico.DataTextField = "Nombre";
      ddlTecnico.DataValueField = "TecnicoID";
      ddlTecnico.DataBind();
      ddlTecnico.Items.Insert(0, new System.Web.UI.WebControls.ListItem("(Todos)",""));
    }
    void Bind(){
      gv.DataSource = Data.Table("usp_Reparaciones_Listar");
      gv.DataBind();
    }
    protected void btnBuscar_Click(object sender, EventArgs e){
      DateTime d1, d2;
      var p1 = new SqlParameter("@Estado", string.IsNullOrEmpty(ddlEstado.SelectedValue)? (object)DBNull.Value : ddlEstado.SelectedValue);
      var p2 = new SqlParameter("@Desde", DateTime.TryParse(txtDesde.Text, out d1)? (object)d1 : DBNull.Value);
      var p3 = new SqlParameter("@Hasta", DateTime.TryParse(txtHasta.Text, out d2)? (object)d2 : DBNull.Value);
      var p4 = new SqlParameter("@TecnicoID", string.IsNullOrEmpty(ddlTecnico.SelectedValue)? (object)DBNull.Value : int.Parse(ddlTecnico.SelectedValue));
      gv.DataSource = Data.Table("usp_Reparaciones_Buscar", p1,p2,p3,p4);
      gv.DataBind();
    }

    protected void gv_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e) { gv.EditIndex = e.NewEditIndex; Bind(); }
    protected void gv_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e) { gv.EditIndex = -1; Bind(); }
    protected void gv_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e) {
      var id = gv.DataKeys[e.RowIndex].Value;
      var row = gv.Rows[e.RowIndex];
      var pars = new System.Collections.Generic.List<SqlParameter>();
      pars.Add(new SqlParameter("@Id", id));
      var txtEquipo = row.Cells[1].Controls[0] as System.Web.UI.WebControls.TextBox;
      var txtEstado = row.Cells[3].Controls[0] as System.Web.UI.WebControls.TextBox;
      pars.Add(new SqlParameter("@F1", txtEquipo.Text));
      pars.Add(new SqlParameter("@F2", DBNull.Value));
      pars.Add(new SqlParameter("@F3", txtEstado.Text));
      Data.Exec("usp_Reparaciones_Actualizar", pars.ToArray());
      gv.EditIndex = -1; Bind();
    }
    protected void gv_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e) { var id = gv.DataKeys[e.RowIndex].Value; Data.Exec("usp_Reparaciones_Eliminar", new SqlParameter("@Id", id)); Bind(); }
    protected void btnAdd_Click(object sender, EventArgs e) {
      if(!Page.IsValid) return;
      var pars = new System.Collections.Generic.List<SqlParameter>();
      pars.Add(new SqlParameter("@EquipoID", int.Parse(txt_EquipoID.Text)));
      pars.Add(new SqlParameter("@Estado", txt_Estado.Text));
      Data.Scalar("usp_Reparaciones_Crear", pars.ToArray());
      Bind();
    }
  }
}