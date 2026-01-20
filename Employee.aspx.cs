using Javascript;
using Newtonsoft.Json;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Reflection;
using System.Web;
using System.Web.Services;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Xml.Linq;

namespace Javascript
{
    public partial class Employee : System.Web.UI.Page
    {
        static SqlConnection con = new SqlConnection("data source=AMAN\\SQLEXPRESS04;initial catalog=dbjavasc;integrated security=true");
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        [WebMethod]
        public  void Save(string A, long B, int C)
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("employee_insert", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@name", A);
            cmd.Parameters.AddWithValue("@mobile", B);
            cmd.Parameters.AddWithValue("@age", C);
            cmd.ExecuteNonQuery();
            con.Close();
        }
        [WebMethod]
        public  void Update(string A, long B, int C, int D)
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("employee_update", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@empid", D);
            cmd.Parameters.AddWithValue("@name", A);
            cmd.Parameters.AddWithValue("@mobile", B);
            cmd.Parameters.AddWithValue("@age", C);
            cmd.ExecuteNonQuery();
            con.Close();
        }


        [WebMethod]
        public static string EmployeeShow()
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("employee_get", con);
            cmd.CommandType = CommandType.StoredProcedure;
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            con.Close();
            string result = JsonConvert.SerializeObject(dt);
            return result;
        }
        [WebMethod]
        public static string Edit(int D)
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("employee_edit", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@empid", D);
            SqlDataAdapter da = new SqlDataAdapter(cmd);
            DataTable dt = new DataTable();
            da.Fill(dt);
            con.Close();
            string result =JsonConvert.SerializeObject(dt);
            return result;
        }

        [WebMethod]
        public static void Delete(int D)
        {
            con.Open();
            SqlCommand cmd = new SqlCommand("employee_delete", con);
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@empid", D);
            cmd.ExecuteNonQuery();
            con.Close();
        }
    }
}