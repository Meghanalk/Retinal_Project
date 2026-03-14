<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="fileupload.aspx.cs" Inherits="SecureDataStorage.fileupload" %>

<!DOCTYPE html>
<html lang="en">
<head>
	<title>Retinal Disease Detector</title>
	<meta charset="utf-8">
	<meta name="author" content="pixelhint.com">
	<meta name="description" content="Sublime Stunning free HTML5/CSS3 website template"/>
	<link rel="stylesheet" type="text/css" href="css/reset.css">
	<link rel="stylesheet" type="text/css" href="css/fancybox-thumbs.css">
	<link rel="stylesheet" type="text/css" href="css/fancybox-buttons.css">
	<link rel="stylesheet" type="text/css" href="css/fancybox.css">
	<link rel="stylesheet" type="text/css" href="css/animate.css">
	<link rel="stylesheet" type="text/css" href="css/main.css">

    <script type="text/javascript" src="js/jquery.js"></script>
    <script type="text/javascript" src="js/fancybox.js"></script>
    <script type="text/javascript" src="js/fancybox-buttons.js"></script>
    <script type="text/javascript" src="js/fancybox-media.js"></script>
    <script type="text/javascript" src="js/fancybox-thumbs.js"></script>
    <script type="text/javascript" src="js/wow.js"></script>
    <script type="text/javascript" src="js/main.js"></script>
</head>
<body>

	<section class="billboard light" style="height:100px;">
		<header class="wrapper light" style="margin-left: 70px;">
			<a href="index.aspx"><img class="logo" src="img/logo.png" alt="" style="width:30%;height:50px;"/></a>
			<nav>
				<ul>
						<li><a href="userpage.aspx">Home</a></li> 
						<li><a href="fileupload.aspx">Retinal Upload</a></li>  
						<li><a href="managemyfiles.aspx">My Uploads</a></li>                      
						<li><a href="login.aspx">Logout</a></li>
				</ul>
			</nav>
		</header>

	</section><!--  End billboard  -->

    
              <form id="form1" runat="server">
    <div style="min-height:1200px;background-color:#073954;color:white;padding-top:0px;">
        
	<center><h1 style="color:white;">Image Loading Page</h1></center>
        <div  style="width:50%;float:left;">
             <div style="width:100%;float:left;">
                Retinal Scan Id : <input type="text" id="imgid" runat="server" style="border-radius:10px;height:25px;" />                     
            </div>

            <br />
            <br />

            <br />
            <br />

                       
            <div style="width:100%;float:left;">
               Uploaded By : <input type="text" id="uploadedby" readonly="readonly" runat="server" style="border-radius:10px;height:25px;" />             
            </div>
             <br />
            <br />

            <br />
            <br />

            <div style="width:100%;float:left;margin:0;">

                <table class="container" style="color:#ffffcc;padding-top:150px;">
                 <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">Select Retinal Image:
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          <asp:FileUpload ID="FileUpload2" runat="server" /></td>
                      <td>
                          &nbsp;<asp:Button ID="Button1" runat="server" Text="Load Image" OnClick="Button1_Click" /></td>
                  </tr>

                </table>

                 <table class="container" style="color:#ffffcc;padding-top:150px;">

                     </table>
                    
                
            </div>


            </div>


        
        <div  style="width:50%;float:left;">
            
            <div style="width:100%;float:left;">
                Filename: <asp:Label ID="fn" runat="server" Text="Label"></asp:Label>              
            </div>


            <div  id="limg" runat="server" visible="false">

                  <asp:Image ID="Image1" runat="server"  width="300px" Height="300px" ImageUrl="~/img/noimage.png"  /><br />
                      <br />
                      <center><asp:Button ID="Button2" runat="server" Text="Process Image" OnClick="Button2_Click"/></center>
                <br />
                <br />
            </div>
        </div>
              

        <br />
        <br />       
        <br />
        <br />




                  <div style="width:100%;float:left;padding-left:0px;padding-right:0px;" id="bimg" runat="server" visible="false" >
                     <center> <h1>Filtered Images</h1></center>
                      <asp:Image ID="Image2" runat="server"  width="400px" Height="400px" />
                       <asp:Image ID="Image5" runat="server"  width="400px" Height="400px" />
                       <asp:Image ID="Image6" runat="server"  width="400px" Height="400px" /><br />
                      <br />
                      <center><asp:Button ID="Button3" runat="server" Text="Extract Features Image" OnClick="Button3_Click" /></center>
                  </div>

        <br />
        <br />       
        <br />
        <br />


                  <div style="width:32%;float:left;padding-left:10px;padding-right:10px;" id="bimg1" runat="server" visible="false" >
                      <asp:Image ID="Image3" runat="server"   width="400px" Height="300px"   /><br />
                      <br />
                      <center><asp:Button ID="Button4" runat="server" Text="Process Image" OnClick="Button4_Click" /></center>
                      <br />
                      <br />
                  <%--    <asp:Label ID="Label3" runat="server" Text="SVM Accuracy : "></asp:Label>
                      <asp:Label ID="Label4" runat="server" Text=""></asp:Label>
                      <br />
                      <br />
                      <asp:Label ID="Label5" runat="server" Text="KNN Distance : "></asp:Label>
                      <asp:Label ID="Label6" runat="server" Text=""></asp:Label>
                      <br />
                      <br />
                      <asp:Label ID="Label7" runat="server" Text="KNN Accuracy : "></asp:Label>
                      <asp:Label ID="Label8" runat="server" Text=""></asp:Label>--%>
                  </div>

                  <div style="width:25%;float:left;padding-left:10px;padding-right:10px;" id="Div1" runat="server" visible="false" >
                     Test
                  </div>
        <br />
        <br />
        <br />
<div id="pdata" runat="server" visible="false" style="padding-top:25px;">
    <center><h2>Data Part</h2></center>
  <%--  <div style="float:left;width:300px;">
        <asp:Image ID="Image4" runat="server" Width="290" Height="200" />
    </div>--%>
    <div style="float:left;width:800px;">
        <table>
            <tr>
            <td align="right" style="font-size:20px;color:blue;width: 200px;">
                Disease Name :
            </td>
            <td align="left">
                <asp:Label ID="Label1" runat="server" Text=""></asp:Label>
            </td>
            </tr>
            <tr>
                <td>

                </td>
                <td>

                </td>
            </tr>
            <tr>
            <td align="right" style="font-size:20px;color:blue; width: 200px;">
                Description :
            </td>
            <td align="left">
                <asp:Label ID="Label2" runat="server" Text=""></asp:Label>
            </td>
            </tr>
        </table>
    </div>

</div>
        
        </div>
            </form>
	
	
    <script src='../ga.js'></script>
</body>
</html>