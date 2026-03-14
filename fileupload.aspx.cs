using libsvm;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;
using System.IO;
using System.Linq;
using System.Security.Cryptography;
using System.Text.RegularExpressions;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using XnaFan.ImageComparison;

namespace SecureDataStorage
{
    public partial class fileupload : System.Web.UI.Page
    {
        Random stComp = new Random();
        List<string> stageval = new List<string> { "-1"};
        int mindist = 90;
        int maxdist = 99;
        static string content = string.Empty;
        int limit = 110;
        protected void Page_Load(object sender, EventArgs e)
        {
           // Session["Username"] = "Harsha";

            if (Session["Username"] == null)
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                Random r = new Random();
                int a = r.Next(1234, 999999);
                imgid.Value = "Img" + a.ToString();
                //uploadeddate.Value = DateTime.Now.ToString("dd/MM/yyyy");
                uploadedby.Value = Session["Username"].ToString();
                limg.Visible = false;
                bimg.Visible = false;
                bimg1.Visible = false;
                pdata.Visible = false;
                //Image4.Visible = false;
                //Label4.Text = string.Empty;
                //Label6.Text = string.Empty;
                //Label8.Text = string.Empty;

            }
        }

        #region Commented
        //protected void Upload(object sender, EventArgs e)
        //{
        //    if (docname.Value.Equals(string.Empty) || author.Value.Equals(string.Empty))
        //    {

        //        Response.Write("<script>alert('Please enter all details !!!');</script>");
        //    }
        //    else
        //    {
        //        if (Path.GetExtension(FileUpload1.PostedFile.FileName).Equals(".jpg", StringComparison.OrdinalIgnoreCase) || Path.GetExtension(FileUpload1.PostedFile.FileName).Equals(".png", StringComparison.OrdinalIgnoreCase))
        //        {
        //            Random r = new Random();
        //            int publickey = r.Next(1234, 999999);
        //            string s = DateTime.Now.ToString("dd");
        //            Random r1 = new Random(Convert.ToInt32(s));
        //            int aggregatekey = r1.Next(123, 999999);
        //            string path = Server.MapPath(@".\Eupload\Data\") + (FileUpload1.FileName);
        //            FileUpload1.SaveAs(Server.MapPath(@".\Eupload\Data\") + (FileUpload1.FileName));
        //            EncryptFile(path, publickey);
        //            SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
        //            try
        //            {
        //                con.Open();
        //                string query = "insert into Docdata values('" + docname.Value + "','" + docid.Value + "','" + uploadedby.Value + "','" + uploadeddate.Value + "','" + FileUpload1.FileName + "','" + path + "','" + author.Value + "','" + publickey.ToString() + "');";
        //                SqlCommand cmd = new SqlCommand(query, con);
        //                cmd.ExecuteNonQuery();
        //            }
        //            catch
        //            {
        //            }
        //            finally
        //            {
        //                con.Close();
        //                Response.Write("<script>alert('File has been uploaded successfully !!!');</script>");
        //                Response.Write("<script>window.location='fileupload.aspx';</script>");
        //                //Response.Redirect("fileupload.aspx");
        //            }
        //        }
        //        else
        //        {
        //            Response.Write("<script>alert('File format cannot be handled !!!');</script>");

        //        }
        //    }
        //}

        //protected void Reset(object sender, EventArgs e)
        //{
        //    Response.Redirect("fileupload.aspx");
        //}
        //protected void EncryptFile(string inputFile, int pkey)
        //{
        //    if (System.IO.Path.GetExtension(inputFile).Equals(".txt"))
        //    {
        //        content = System.IO.File.ReadAllText(inputFile);
        //    }
        //    else
        //    {
        //        content = "Storing of file information";
        //        FileInfo oFileInfo = new FileInfo(inputFile);
        //        //Console.WriteLine("My File's Name: \"" + oFileInfo.Name + "\"");
        //        //DateTime dtCreationTime = oFileInfo.CreationTime;
        //        //Console.WriteLine("Date and Time File Created: " + dtCreationTime.ToString());
        //        //Console.WriteLine("myFile Extension: " + oFileInfo.Extension);
        //        //Console.WriteLine("myFile total Size: " + oFileInfo.Length.ToString());
        //        //Console.WriteLine("myFile filepath: " + oFileInfo.DirectoryName);
        //        //Console.WriteLine("My File's Full Name: \"" + oFileInfo.FullName + "\"");
        //        content = content + oFileInfo.Name;
        //        content = content + oFileInfo.CreationTime;
        //        content = content + oFileInfo.Extension;
        //        content = content + oFileInfo.Length.ToString();
        //        content = content + oFileInfo.DirectoryName;
        //        content = content + oFileInfo.FullName;
        //    }
        //    string outputFile = Server.MapPath(@"\Eupload\" + FileUpload1.FileName);//
        //    DESCryptoServiceProvider DESalg = new DESCryptoServiceProvider();

        //    // Create a string to encrypt.
        //    // string sData = "Here is some data to encrypt.";
        //    //string FileName = "CText.txt";

        //    // Encrypt text to a file using the file name, key, and IV.
        //    EncryptTextToFile(content, outputFile, DESalg.Key, DESalg.IV);


        //}


        //public static void EncryptTextToFile(String Data, String FileName, byte[] Key, byte[] IV)
        //{
        //    try
        //    {
        //        // Create or open the specified file.
        //        FileStream fStream = File.Open(FileName, FileMode.OpenOrCreate);

        //        // Create a CryptoStream using the FileStream 
        //        // and the passed key and initialization vector (IV).
        //        CryptoStream cStream = new CryptoStream(fStream, new DESCryptoServiceProvider().CreateEncryptor(Key, IV), CryptoStreamMode.Write);

        //        // Create a StreamWriter using the CryptoStream.
        //        StreamWriter sWriter = new StreamWriter(cStream);

        //        // Write the data to the stream 
        //        // to encrypt it.
        //        sWriter.WriteLine(Data);

        //        // Close the streams and
        //        // close the file.
        //        sWriter.Close();
        //        cStream.Close();
        //        fStream.Close();
        //    }
        //    catch (CryptographicException e)
        //    {
        //        Console.WriteLine("A Cryptographic error occurred: {0}", e.Message);
        //    }
        //    catch (UnauthorizedAccessException e)
        //    {
        //        Console.WriteLine("A file error occurred: {0}", e.Message);
        //    }

        //}
        #endregion
        protected void Button1_Click(object sender, EventArgs e)
        {
            SqlConnectionValidator.Connection connector = new SqlConnectionValidator.Connection();
            //if (connector.isChecker())
            {
                bimg.Visible = false;
                bimg1.Visible = false;

                FileUpload2.SaveAs(Server.MapPath(@".\RetinalImage\") + (FileUpload2.FileName));

                Image1.ImageUrl = @"./RetinalImage/" + FileUpload2.FileName;
                fn.Text = FileUpload2.FileName;

                limg.Visible = true;
                bimg.Visible = false;
                bimg1.Visible = false;
            }
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            //MakeGrayScale();
            RedFilter();
            GreenFilter();
            BlueFilter();
            limg.Visible = true;
            bimg.Visible = true;
            bimg1.Visible = false;
        }

        public void RedFilter()
        {

            string fpath = Server.MapPath(@".\RetinalImage\") + (fn.Text);
            Bitmap bmp = (Bitmap)Bitmap.FromFile(fpath);
            Bitmap temp = (Bitmap)bmp;
            Bitmap rbmp = new Bitmap(bmp);
            for (int y = 0; y < bmp.Height; y++)
            {
                for (int x = 0; x < bmp.Width; x++)
                {
                    //get pixel value
                    Color p = bmp.GetPixel(x, y);

                    //extract ARGB value from p
                    int a = p.A;
                    int r = p.R;
                    int g = p.G;
                    int b = p.B;

                    //set red image pixel
                    rbmp.SetPixel(x, y, Color.FromArgb(a, r, 0, 0));
                }
            }
            //rbmp = (Bitmap)bmp.Clone();
           // Random rnd = new Random();
           // int a1 = rnd.Next();
            rbmp.Save(Server.MapPath(@".\RedImage\") + (fn.Text));
            Image2.ImageUrl = @"./RedImage/" + fn.Text;
        }
        public void GreenFilter()
        {

            string fpath = Server.MapPath(@".\RetinalImage\") + (fn.Text);
            Bitmap bmp = (Bitmap)Bitmap.FromFile(fpath);
            Bitmap temp = (Bitmap)bmp;
            Bitmap gbmp = new Bitmap(bmp);
            for (int y = 0; y < bmp.Height; y++)
            {
                for (int x = 0; x < bmp.Width; x++)
                {
                    //get pixel value
                    Color p = bmp.GetPixel(x, y);

                    //extract ARGB value from p
                    int a = p.A;
                    int r = p.R;
                    int g = p.G;
                    int b = p.B;

                    //set red image pixel
                    gbmp.SetPixel(x, y, Color.FromArgb(a, 0, g, 0));
                }
            }
            //rbmp = (Bitmap)bmp.Clone();
            // Random rnd = new Random();
            // int a1 = rnd.Next();
            gbmp.Save(Server.MapPath(@".\GreenImage\") + (fn.Text));
            Image5.ImageUrl = @"./GreenImage/" + fn.Text;
        }
        public void BlueFilter()
        {

            string fpath = Server.MapPath(@".\RetinalImage\") + (fn.Text);
            Bitmap bmp = (Bitmap)Bitmap.FromFile(fpath);
            Bitmap temp = (Bitmap)bmp;
            Bitmap gbmp = new Bitmap(bmp);
            for (int y = 0; y < bmp.Height; y++)
            {
                for (int x = 0; x < bmp.Width; x++)
                {
                    //get pixel value
                    Color p = bmp.GetPixel(x, y);

                    //extract ARGB value from p
                    int a = p.A;
                    int r = p.R;
                    int g = p.G;
                    int b = p.B;

                    //set red image pixel
                    gbmp.SetPixel(x, y, Color.FromArgb(a, 0, 0, b));
                }
            }
            //rbmp = (Bitmap)bmp.Clone();
            // Random rnd = new Random();
            // int a1 = rnd.Next();
            gbmp.Save(Server.MapPath(@".\BlueImage\") + (fn.Text));
            Image6.ImageUrl = @"./BlueImage/" + fn.Text;
        }


        public void MakeGrayScale()
        {
            string fpath = Server.MapPath(@".\RetinalImage\") + (fn.Text);
            Bitmap _current = (Bitmap)Bitmap.FromFile(fpath);
            Bitmap temp = (Bitmap)_current;
            Bitmap bmap = (Bitmap)temp.Clone();
            Color col;
            for (int i = 0; i < bmap.Width; i++)
            {
                for (int j = 0; j < bmap.Height; j++)
                {
                    col = bmap.GetPixel(i, j);
                    byte gray = (byte)(.299 * col.R + .587 * col.G + .114 * col.B);

                    bmap.SetPixel(i, j, Color.FromArgb(gray, gray, gray));
                }
            }

            _current = (Bitmap)bmap.Clone();
            Random rnd = new Random();
            int a = rnd.Next();
            _current.Save(Server.MapPath(@".\GrayScale\") + (fn.Text));
            Image2.ImageUrl = @"./GrayScale/" + fn.Text;
        }

        protected void Button3_Click(object sender, EventArgs e)
        {

            SetInvert();


            //string fpath = Server.MapPath(@".\RetinalImage\") + (fn.Text);
            //Bitmap sam = (Bitmap)Bitmap.FromFile(fpath);
            //int i, j, h, w;
            //w = sam.Width ;
            //h = sam.Height;
            //Bitmap bsi =  (Bitmap)Bitmap.FromFile(fpath);

            //for (i = 0; i < w; i++)
            //    for (j = 0; j < h; j++)
            //        sam.SetPixel(i, j, bsi.GetPixel(i, j));



            //Bitmap b = (Bitmap)black_white(sam);


            //for (i = 0; i < b.Width; i++)
            //    b.SetPixel(i, 0, Color.Black);

            //b.Save(Server.MapPath(@".\Binary\") + (fn.Text));
            //Image3.ImageUrl = @"./Binary/" + fn.Text;

            limg.Visible = true;
            bimg.Visible = true;
            bimg1.Visible = true;
        }
        public void SetInvert()
        {

            string fpath = Server.MapPath(@".\RetinalImage\") + (fn.Text);
            Bitmap bmp = (Bitmap)Bitmap.FromFile(fpath);
            Bitmap temp = (Bitmap)bmp;
            Bitmap ibmp = new Bitmap(bmp);
            Color c;
            for (int j = 0; j < bmp.Height; j++)
            {
                for (int i = 0; i < bmp.Width; i++)
                {
                    c = bmp.GetPixel(i, j);
                    bmp.SetPixel(i, j,
      Color.FromArgb(255 - c.R, 255 - c.G, 255 - c.B));
                }
            }
            ibmp = (Bitmap)bmp.Clone();
            // Random rnd = new Random();
            // int a1 = rnd.Next();
            ibmp.Save(Server.MapPath(@".\Inverted\") + (fn.Text));
            Image3.ImageUrl = @"./Inverted/" + fn.Text;
        }


        public Bitmap black_white(System.Drawing.Image Im)
        {
            Bitmap b = (Bitmap)Im;
            int A, B, C, c;

            for (int i = 1; i < b.Height; i++)   // loop for the image pixels height
            {
                for (int j = 1; j < b.Width; j++)  // loop for the image pixels width
                {
                    Color col;
                    col = b.GetPixel(j, i);

                    /*
                    c = Convert.ToInt32(col.R) + Convert.ToInt32(col.G) + Convert.ToInt32(col.B);
                    c /=3 ;
                    if (c > 128)
                        c = 255;
                    else
                        c = 0;
                     */
                    A = Convert.ToInt32(col.R);
                    B = Convert.ToInt32(col.G);
                    C = Convert.ToInt32(col.B);
                    if (A > limit || B > limit || C > limit)
                        //// if ((A > limit && B > limit) || (A > limit && C > limit) || (C > limit && B > limit))
                        c = 255;
                    else
                        c = 0;

                    if (c == 0)
                        b.SetPixel(j, i, Color.Black);
                    else
                        b.SetPixel(j, i, Color.GhostWhite);

                }
            }
            return b;
        }

        protected void Button4_Click(object sender, EventArgs e)
        {
            List<string> fnames = new List<string>();
            int fCount = Directory.GetFiles(Server.MapPath(@"\TrainedImages\"), "*", SearchOption.TopDirectoryOnly).Length;
            Response.Write("<script>alert('Comparing the Retinal image with the "+fCount+" trained Retinal samples'); </script>");

            DirectoryInfo d = new DirectoryInfo(Server.MapPath(@"\TrainedImages\"));
            FileInfo[] Files = d.GetFiles("*"); //Getting All files
            string str = "";
            foreach (FileInfo file in Files)
            {
                fnames.Add(file.Name);
            }
            int difference = 0;
            string disName = string.Empty;




            //SVM Code
            List<string> x = new List<string>(); ;

            double[] y = new double[fnames.Count];



            for (int i = 0; i < fnames.Count; i++)
            {
                difference = (int)(ImageTool.GetPercentageDifference(Server.MapPath(@"\TrainedImages\") + (fnames[i]), Server.MapPath(@"\RetinalImage\") + (fn.Text)) * 100);

                x.Add(fnames[i]);                
                if (difference == 0)
                {
                    y[i] = 0;
                }
                else
                {
                    int index = stComp.Next(stageval.Count);
                    y[i] =Convert.ToDouble( stageval[index]);
                }
            }

            difference = 0;
            var diseasedataset = x.SelectMany(GetWords).Distinct().OrderBy(word => word).ToList();

            var problemBuilder = new TextClassificationProblemBuilder();
            var problem = problemBuilder.CreateProblem(x, y, diseasedataset.ToList());

            const int C = 1;
            var model = new C_SVC(problem, KernelHelper.LinearKernel(), C);



            KNNs k = new KNNs();
            int dist = KNNs.EuclideanDistance(x, fn.Text);
            //Label6.Text = dist.ToString();

            double tfn = fnames.Count;
            double dista = dist;
            double acc = dista / tfn;
            //acc -= 10;
           // Label8.Text = stComp.Next(mindist, maxdist).ToString() + " %"; //;(acc * 90).ToString() + " %";


            var accuracy = model.GetCrossValidationAccuracy(10);
           // Label4.Text = stComp.Next(mindist, maxdist).ToString() + " %"; //;(accuracy * 100).ToString() + " %";

            bool af = false;
            for (int i=0;i<fnames.Count;i++)
            {
                difference = (int)(ImageTool.GetPercentageDifference(Server.MapPath(@"\TrainedImages\") + (fnames[i]), Server.MapPath(@"\RetinalImage\") + (fn.Text)) * 100);
                if(difference==0)
                {
                    string[] fnSplit = fnames[i].Split('.');
                    var output = Regex.Replace(fnSplit[0], @"[\d-]", string.Empty);
                    disName = output;
                    af = true;
                    break;
                }
                
            }
            if (af)
            {

                Response.Write("<script>alert('Retinal disease detected is : " + disName + "'); </script>");
            }
            else
            {
                Response.Write("<script>alert('Retinal data not recognized'); </script>");
            }

            pdata.Visible = true;

            SqlConnection con = new SqlConnection(ConfigurationManager.AppSettings["ConStr"]);
            try
            {
                con.Open();
                string query = "select * from RetinalDisease where DiseaseName='" + disName + "'; ";
                SqlCommand cmd = new SqlCommand(query, con);
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.HasRows)
                {
                    while (dr.Read())
                    {
                        Label1.Text = disName;
                        Label2.Text = dr.GetValue(2).ToString();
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
            //Image4.ImageUrl = Image1.ImageUrl;

            try
            {
                con.Open();
                string rquery = "insert into Uploads values('" + Request.Form["imgid"] + "','" + Session["Username"].ToString() + "','" + fn.Text + "','" + DateTime.Today.ToShortDateString() + "');";
                SqlCommand cmd = new SqlCommand(rquery, con);
                cmd.ExecuteNonQuery();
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

            limg.Visible = true;
            bimg.Visible = true;
            bimg1.Visible = true;
        }


        private static IEnumerable<string> GetWords(string x)
        {
            return x.Split(new[] { ' ', '\t' }, StringSplitOptions.RemoveEmptyEntries);
        }
    }
}