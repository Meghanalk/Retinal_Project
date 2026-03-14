using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Net;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace SecureDataStorage
{
    public partial class download : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }
        protected void Button1_Click(object sender, EventArgs e)
        {
            try
            {

                string strURL = string.Empty;
                SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
                try
                {
                    con.Open();
                    string query = "select Filepath from Docdata where PublicKey='" + sk.Value + "';";
                    SqlCommand cmd = new SqlCommand(query, con);
                    SqlDataReader dr = cmd.ExecuteReader();
                    if (dr.HasRows)
                    {
                        while (dr.Read())
                        {
                            strURL = dr["Filepath"].ToString();

                            WebClient req = new WebClient();
                            HttpResponse response = HttpContext.Current.Response;
                            response.Clear();
                            response.ClearContent();
                            response.ClearHeaders();
                            response.Buffer = true;
                            Response.AddHeader("Content-Disposition", "attachment;filename=\"" + strURL + "\"");
                            Response.TransmitFile(strURL);
                            Response.End();
                        }
                    }
                }
                catch
                {
                }
                finally
                {
                    con.Close();
                }
            }
            catch (Exception ex)
            {
            }
        }
    }
}