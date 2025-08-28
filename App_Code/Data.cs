using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;

public static class Data {
  public static string CS => ConfigurationManager.ConnectionStrings["ReparacionesDb"].ConnectionString;

  public static DataTable Table(string sp, params SqlParameter[] ps) {
    using (var con = new SqlConnection(CS))
    using (var da = new SqlDataAdapter(sp, con)) {
      da.SelectCommand.CommandType = CommandType.StoredProcedure;
      if (ps != null) foreach (var p in ps) da.SelectCommand.Parameters.Add(p);
      var dt = new DataTable();
      da.Fill(dt);
      return dt;
    }
  }

  public static object Scalar(string sp, params SqlParameter[] ps) {
    using (var con = new SqlConnection(CS))
    using (var cmd = new SqlCommand(sp, con)) {
      cmd.CommandType = CommandType.StoredProcedure;
      if (ps != null) foreach (var p in ps) cmd.Parameters.Add(p);
      con.Open();
      return cmd.ExecuteScalar();
    }
  }

  public static int Exec(string sp, params SqlParameter[] ps) {
    using (var con = new SqlConnection(CS))
    using (var cmd = new SqlCommand(sp, con)) {
      cmd.CommandType = CommandType.StoredProcedure;
      if (ps != null) foreach (var p in ps) cmd.Parameters.Add(p);
      con.Open();
      return cmd.ExecuteNonQuery();
    }
  }
}