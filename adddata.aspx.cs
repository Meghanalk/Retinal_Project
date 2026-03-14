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
    public partial class adddata : System.Web.UI.Page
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
            Response.Redirect("adddata.aspx");

        }

        protected void Submit(object sender, EventArgs e)
        {
            if (disname.Value == "" || desc.Text == "")
            {
                Response.Write("<script>alert('Please fill all details!!!');</script>");
            }
            else
            {
                    SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                    try
                    {
                        con.Open();
                        Random r = new Random();
                        string disId = "Dis" + r.Next(123, 99999);
                        string rquery = "insert into RetinalDisease values('" + disId + "','" + disname.Value + "','" + desc.Text + "');";
                        SqlCommand cmd = new SqlCommand(rquery, con);
                        cmd.ExecuteNonQuery();
                        Response.Write("<script>alert('Disease data stored successfully!!!');</script>");
                        Response.Write("<script>window.location='adddata.aspx';</script>");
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
        }
    }
}