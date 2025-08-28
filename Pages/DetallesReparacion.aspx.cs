
using System;
using System.Data;
using System.Data.SqlClient;

namespace ReparacionesWebForms.Pages {
  public partial class DetallesReparacion : System.Web.UI.Page {
    protected void Page_Load(object sender, EventArgs e) { if(!IsPostBack) Bind(); }

    void Bind() { gv.DataSource = Data.Table("usp_DetallesReparacion_Listar"); gv.DataBind(); }

    protected void gv_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e) { gv.EditIndex = e.NewEditIndex; Bind(); }
    protected void gv_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e) { gv.EditIndex = -1; Bind(); }
    protected void gv_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e) {
      var id = gv.DataKeys[e.RowIndex].Value;
      var row = gv.Rows[e.RowIndex];
      var pars = new System.Collections.Generic.List<SqlParameter>();
      pars.Add(new SqlParameter("@Id", id));
      // update all editable fields
      for(int i=1;i<row.Cells.Count-1;i++) {
        var txt = row.Cells[i].Controls[0] as System.Web.UI.WebControls.TextBox;
        if (txt!=null) pars.Add(new SqlParameter("@F"+i, (object)txt.Text ?? DBNull.Value));
      }
      Data.Exec("usp_DetallesReparacion_Actualizar", pars.ToArray());
      gv.EditIndex = -1; Bind();
    }
    protected void gv_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e) {
      var id = gv.DataKeys[e.RowIndex].Value;
      Data.Exec("usp_DetallesReparacion_Eliminar", new SqlParameter("@Id", id));
      Bind();
    }

    protected void btnAdd_Click(object sender, EventArgs e) {
      var pars = new System.Collections.Generic.List<SqlParameter>();
      int idx=0;
      pars.Add(new SqlParameter("@ReparacionID", (object)txt_ReparacionID.Text ?? DBNull.Value));pars.Add(new SqlParameter("@Descripcion", (object)txt_Descripcion.Text ?? DBNull.Value));pars.Add(new SqlParameter("@FechaInicio", (object)txt_FechaInicio.Text ?? DBNull.Value));pars.Add(new SqlParameter("@FechaFin", (object)txt_FechaFin.Text ?? DBNull.Value));
      var newId = Data.Scalar("usp_DetallesReparacion_Crear", pars.ToArray());
      Bind();
    }
  }
}
