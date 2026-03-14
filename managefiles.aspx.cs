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
    public partial class managefiles : System.Web.UI.Page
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
                dt.Columns.AddRange(new DataColumn[4] { new DataColumn("ImageId", typeof(string)),
                            new DataColumn("UploadedBy", typeof(string)),
                            new DataColumn("ImageName", typeof(string)),
                            new DataColumn("UploadedDate", typeof(string))});
                string constr = ConfigurationManager.AppSettings["ConStr"];
                using (SqlConnection con = new SqlConnection(constr))
                {
                    using (SqlCommand cmd = new SqlCommand("SELECT * FROM Uploads"))
                    {
                        cmd.Connection = con;
                        con.Open();
                        SqlDataReader dr = cmd.ExecuteReader();
                        if (dr.HasRows)
                        {
                            while (dr.Read())
                            {
                                dt.Rows.Add(dr.GetValue(0).ToString(), dr.GetValue(1).ToString(), dr.GetValue(2).ToString(), dr.GetValue(3).ToString());
                            }
                        }
                        con.Close();
                    }

                    GridView2.DataSource = dt;
                    GridView2.DataBind();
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
                GridViewRow row = GridView2.Rows[x];
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "Delete from Uploads where ImageId='" + row.Cells[0].Text + "'";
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
                GridView2.EmptyDataText = "Row deleted successfully.";
            }

        }



    }
}