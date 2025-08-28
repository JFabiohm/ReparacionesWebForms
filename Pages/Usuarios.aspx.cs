using System;
using System.Data;
using System.Data.SqlClient;

namespace ReparacionesWebForms.Pages {
  public partial class Usuarios : System.Web.UI.Page {
    protected void Page_Load(object sender, EventArgs e) { if(!IsPostBack) Bind(); }
    void Bind(){ gv.DataSource = Data.Table("usp_Usuarios_Listar"); gv.DataBind(); }
    protected void gv_RowEditing(object sender, System.Web.UI.WebControls.GridViewEditEventArgs e){ gv.EditIndex = e.NewEditIndex; Bind(); }
    protected void gv_RowCancelingEdit(object sender, System.Web.UI.WebControls.GridViewCancelEditEventArgs e){ gv.EditIndex = -1; Bind(); }
    protected void gv_RowUpdating(object sender, System.Web.UI.WebControls.GridViewUpdateEventArgs e){
      var id = gv.DataKeys[e.RowIndex].Value;
      var row = gv.Rows[e.RowIndex];
      var nombre = (row.Cells[1].Controls[0] as System.Web.UI.WebControls.TextBox)?.Text;
      var correo = (row.Cells[2].Controls[0] as System.Web.UI.WebControls.TextBox)?.Text;
      var tel = (row.Cells[3].Controls[0] as System.Web.UI.WebControls.TextBox)?.Text;
      Data.Exec("usp_Usuarios_Actualizar", 
        new SqlParameter("@Id", id),
        new SqlParameter("@F1", nombre??(object)DBNull.Value),
        new SqlParameter("@F2", correo??(object)DBNull.Value),
        new SqlParameter("@F3", string.IsNullOrWhiteSpace(tel)? (object)DBNull.Value : tel)
      );
      gv.EditIndex=-1; Bind();
    }
    protected void gv_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e){
      var id = gv.DataKeys[e.RowIndex].Value; Data.Exec("usp_Usuarios_Eliminar", new SqlParameter("@Id", id)); Bind();
    }
    protected void btnAdd_Click(object sender, EventArgs e){
      if(!Page.IsValid) return;
      var nombre = txt_Nombre.Text;
      var correo = txt_CorreoElectronico.Text;
      var tel = string.IsNullOrWhiteSpace(txt_Telefono.Text)? (object)DBNull.Value : txt_Telefono.Text;
      Data.Scalar("usp_Usuarios_Crear", new SqlParameter("@Nombre", nombre), new SqlParameter("@CorreoElectronico", correo), new SqlParameter("@Telefono", tel));
      Bind();
    }
  }
}