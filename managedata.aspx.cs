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
    public partial class managedata : System.Web.UI.Page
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
                dt.Columns.AddRange(new DataColumn[3] { new DataColumn("Id", typeof(string)),
                            new DataColumn("DiseaseName", typeof(string)),
                            new DataColumn("Descr", typeof(string))});
                string constr = ConfigurationManager.AppSettings["ConStr"];
                using (SqlConnection con = new SqlConnection(constr))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM RetinalDisease"))
                    {
                        cmd.Connection = con;
                        con.Open();
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.HasRows)
                        {
                            while (dr.Read())
                            {
                                dt.Rows.Add(dr.GetValue(0).ToString(), dr.GetValue(1).ToString(), dr.GetValue(2).ToString());
                            }
                        }
                        con.Close();
                    }

                    GridView1.DataSource = dt;
                    GridView1.DataBind();
                }
            }
        }


        protected void Upload(object sender, EventArgs e)
        {
            //Random r = new Random();
            //int publickey = r.Next(1234, 999999);
            //string s = DateTime.Now.ToString("dd");
            //Random r1 = new Random(Convert.ToInt32(s));
            //int aggregatekey = r1.Next(123, 999999);
            // string path = Server.MapPath(@".\upload\") + (FileUpload1.PostedFile.FileName);
            // FileUpload1.SaveAs(Server.MapPath(@".\upload\") + (FileUpload1.PostedFile.FileName));
            // SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
            // try
            // {
            //     con.Open();
            //     string query = "insert into Docdata values('" + docname.Value + "','" + docid.Value + "','" + uploadedby.Value + "','" + uploadeddate.Value + "','" + FileUpload1.FileName + "','" + path + "','" + author.Value + "','" + publickey.ToString() + "','" + aggregatekey.ToString() + "');";
            //     SqlCommand cmd = new SqlCommand(query, con);
            //     cmd.ExecuteNonQuery();
            // }
            // catch
            // {
            // }
            // finally
            // {
            //     con.Close();
            // }
        }

        protected void Reset(object sender, EventArgs e)
        {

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
                    string query = "Delete from RetinalDisease where Id='" + row.Cells[0].Text + "'";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.ExecuteNonQuery();

                }
                catch
                {
                }
                finally
                {
                    con.Close();
                    Response.Redirect("managefiles.aspx");
                }
            }
            if (e.CommandName == "Approve")
            {
                int x = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView1.Rows[x];
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "Delete From Request where RequestId='" + row.Cells[0].Text + "';";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.ExecuteNonQuery();
                }
                catch
                {
                }
                finally
                {
                    con.Close();
                    Response.Redirect("managefiles.aspx");
                }
            }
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