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
    public partial class register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }


        protected void Reset(object sender, EventArgs e)
        {
            Resetter();
        }

        void Resetter()
        {
            Response.Redirect("register.aspx");

        }

        protected void Submit(object sender, EventArgs e)
        {
            if (uname.Value == "" || cpswd.Value == "" || name.Value == "" || age.Value == "" || gender.Value == "--Select--" || mailid.Value == "" || phone.Value == "")
            {
                Response.Write("<script>alert('Please fill all details!!!');</script>");
            }
            else
            {
                if (pswd.Value.Equals(cpswd.Value))
                {
                    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                    try
                    {
                        con.Open();
                        string rquery = "insert into Userdata values('" + uname.Value + "','" + pswd.Value + "','" + name.Value + "','" + age.Value + "','" + mailid.Value + "','" + gender.Value + "','" + phone.Value + "');";
                        SqlCommand cmd = new SqlCommand(rquery, con);
                        cmd.ExecuteNonQuery();
                        try
                        {
                            MailMessage m = new MailMessage("praga.chinu@gmail.com", mailid.Value, "Welcome Mail !!!", "​Welcome to the Secure Data Sharing application !!!\n Your Username is: " + uname.Value + "\n Your Password is: " + pswd.Value + "");
                            SmtpClient s = new SmtpClient("smtp.gmail.com", 587);
                            s.Credentials = new System.Net.NetworkCredential("praga.chinu@gmail.com", "chinupraga");
                            s.EnableSsl = true;
                            s.Send(m);
                        }
                        catch
                        {
                        }
                        Response.Write("<script>alert('Thank you for registering with us!!!');</script>");
                        Response.Write("<script>window.location='index.aspx';</script>");
                        //Response.Redirect("index.aspx");
                        // Resetter();
                    }

                    catch
                    {
                    }
                    finally
                    {
                        con.Close();
                    }
                }
                else
                {
                    Response.Write("<script>alert('Password is not matching with confirm password !!!');</script>");
                }
            }
        }
    }
}