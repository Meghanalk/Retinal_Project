using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SecureDataStorage
{
    public partial class manageusers : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                DataTable dt = new DataTable();
                dt.Columns.AddRange(new DataColumn[4] { new DataColumn("Username", typeof(string)),
                            new DataColumn("Name", typeof(string)),
                            new DataColumn("Phone", typeof(string)),
                            new DataColumn("Email", typeof(string))});
                string constr = ConfigurationManager.AppSettings["ConStr"];
                using (SqlConnection con = new SqlConnection(constr))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Userdata"))
                    {
                        cmd.Connection = con;
                        con.Open();
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.HasRows)
                        {
                            while (dr.Read())
                            {
                                dt.Rows.Add(dr.GetValue(0).ToString(), dr.GetValue(2).ToString(), dr.GetValue(6).ToString(), dr.GetValue(4).ToString());
                            }
                        }
                        con.Close();
                    }

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
        }


        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {

            if (e.CommandName == "Delete")
            {
                int x = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView1.Rows[x];
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "Delete from Userdata where Username='" + row.Cells[0].Text + "'";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.ExecuteNonQuery();

                }
                catch
                {
                }
                finally
                {
                    con.Close();
                    Response.Redirect("manageusers.aspx");
                }
            }
            //if (e.CommandName == "Approve")
            //{
            //    int x = Convert.ToInt32(e.CommandArgument);
            //    GridViewRow row = GridView1.Rows[x];
            //    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
            //    try
            //    {
            //        con.Open();
            //        string query = "Delete From Request where RequestId='" + row.Cells[0].Text + "';";
            //        SqlCommand cmd = new SqlCommand(query, con);
            //        cmd.ExecuteNonQuery();
            //    }
            //    catch
            //    {
            //    }
            //    finally
            //    {
            //        con.Close();
            //        Response.Redirect("manageusers.aspx");
            //    }
            //}
        }

        protected void RowDelete(Object sender, GridViewDeletedEventArgs e)
        {
            if (e.Exception == null)
            {
                GridView1.EmptyDataText = "Row deleted successfully.";
            }

        }

    }
}