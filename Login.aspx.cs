using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

namespace ReparacionesWebForms {
  public partial class Login : System.Web.UI.Page {
    protected void btnLogin_Click(object sender, EventArgs e) {
      var cs = ConfigurationManager.ConnectionStrings["ReparacionesDb"].ConnectionString;
      using (var con = new SqlConnection(cs))
      using (var cmd = new SqlCommand("SELECT UsuarioID FROM Usuarios WHERE CorreoElectronico=@c AND (Telefono=@t OR @t IS NULL)", con)) {
        cmd.Parameters.AddWithValue("@c", txtCorreo.Text);
        cmd.Parameters.AddWithValue("@t", string.IsNullOrWhiteSpace(txtTelefono.Text)? (object)DBNull.Value : txtTelefono.Text);
        con.Open();
        var id = cmd.ExecuteScalar();
        if (id != null) {
          Session["UsuarioID"] = id;
          Response.Redirect("~/Default.aspx");
        } else {
          lblMsg.Text = "No encontrado. Regístrate en Usuarios.";
        }
      }
    }
  }
}