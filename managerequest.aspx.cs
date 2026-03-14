using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Net.Mail;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SecureDataStorage
{
    public partial class managerequest : System.Web.UI.Page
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
                //Session["Username"] = "Sanjay";
                string uploadedby = Session["Username"].ToString();
                //uploadedby = "Sunil";
                //SqlDataSource1.SelectCommand=  "SELECT D.DocId,D.DocName,D.UploadedBy,D.UploadedDate,D.Filename,D.Filepath,D.DocAuthor from Docdata D INNER JOIN Request ON D.DocId!=Request.RequestId";
                SqlDataSource1.SelectCommand = "SELECT * FROM Request where UploadedBy='" + uploadedby + "' and ApprovalStatus='Pending'";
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

            if (e.CommandName == "Approve")
            {
                int x = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView1.Rows[x];
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "Update Request Set ApprovalStatus='Approved' where RequestId='" + row.Cells[0].Text + "';";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.ExecuteNonQuery();
                    String mail = string.Empty;
                    query = "Select Email from Userdata where Username='" + row.Cells[3].Text + "';";
                    cmd = new SqlCommand(query, con);
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.HasRows)
                    {
                        while (dr.Read())
                        {
                            mail = dr["Email"].ToString();
                        }
                    }
                    dr.Close();

                    String pk = string.Empty;
                    query = "Select PublicKey from Docdata where DocId='" + row.Cells[0].Text + "';";
                    cmd = new SqlCommand(query, con);
                    SqlDataReader dr1 = cmd.ExecuteReader();
                    if (dr1.HasRows)
                    {
                        while (dr1.Read())
                        {
                            pk = dr1["PublicKey"].ToString();
                        }
                    }
                    dr1.Close();
                    MailMessage m = new MailMessage("praga.chinu@gmail.com", mail, "Secret key mail from Secure Data Sharing !!!", "The secret key for the file " + row.Cells[1].Text + " is: " + pk + "");
                    SmtpClient s = new SmtpClient("smtp.gmail.com", 587);
                    s.Credentials = new System.Net.NetworkCredential("praga.chinu@gmail.com", "chinupraga");
                    s.EnableSsl = true;
                    s.Send(m);
                }
                catch(Exception ex)
                {
                }
                finally
                {
                    con.Close();
                    Response.Redirect("managerequest.aspx");
                }
            }

            if (e.CommandName == "Revoke")
            {
                int x = Convert.ToInt32(e.CommandArgument);
                GridViewRow row = GridView1.Rows[x];
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "Update Request Set ApprovalStatus='Pending' where RequestId='" + row.Cells[0].Text + "';";
                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.ExecuteNonQuery();
                }
                catch
                {
                }
                finally
                {
                    con.Close();
                    Response.Redirect("managerequest.aspx");
                }
            }
            if (e.CommandName == "Reject")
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
                    Response.Redirect("managerequest.aspx");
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