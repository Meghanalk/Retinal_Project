using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SecureDataStorage
{
    public partial class filerequest : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Username"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                Random r = new Random();
                int a = r.Next(1234, 999999);
                //Session["Username"] = "Sunil";
                string uploadedby = Session["Username"].ToString();
                //uploadedby = "Sunil";
                //SqlDataSource1.SelectCommand=  "SELECT D.DocId,D.DocName,D.UploadedBy,D.UploadedDate,D.Filename,D.Filepath,D.DocAuthor from Docdata D INNER JOIN Request ON D.DocId!=Request.RequestId";
                SqlDataSource1.SelectCommand = "SELECT * FROM Docdata where UploadedBy!='" + uploadedby + "' and DocId NOT IN(Select RequestId from Request)";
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

            if (e.CommandName == "Request")
            {
                int x = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView1.Rows[x];
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "insert into Request values('" + row.Cells[0].Text + "','" + row.Cells[1].Text + "','" + row.Cells[2].Text + "','" + Session["Username"].ToString() + "','Pending');";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.ExecuteNonQuery();
                }
                catch
                {
                }
                finally
                {
                    con.Close();
                    Response.Redirect("filerequest.aspx");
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