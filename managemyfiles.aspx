<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="managemyfiles.aspx.cs" Inherits="SecureDataStorage.managemyfiles" %>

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


    <div style="min-height:500px;background-color:#073954;">
            <div style="width:10%;float:left;margin:0;">.
            </div>


<div style="width:50%;float:left;padding-left:1px;">
              <form id="form1" runat="server">
            <h3>Manage my files page !!!</h3><br />
              <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    CellPadding="4" DataSourceID="SqlDataSource1" 
                    EmptyDataText="There are no data records to display." 
                    GridLines="Horizontal" Width="800px" OnRowCommand="GridView1_RowCommand" OnRowDeleted="RowDelete" BackColor="White" BorderColor="#336666" BorderStyle="Double" BorderWidth="3px" EnableModelValidation="True">
                    <Columns>
                    
                        <asp:BoundField DataField="ImageId" HeaderText="Image Id" 
                            SortExpression="ImageId" />
                            <asp:BoundField DataField="UploadedBy" HeaderText="Uploaded By" 
                            SortExpression="UploadedBy" />    
                            <asp:BoundField DataField="ImageName" HeaderText="Image Name" 
                            SortExpression="ImageName" /> 
                            <asp:BoundField DataField="UploadedDate" HeaderText="Uploaded Date" 
                            SortExpression="UploadedDate" />    
                                                    
                        <asp:ButtonField ButtonType="Button" CommandName="Delete" HeaderText="Delete" ShowHeader="True" Text="Delete" ControlStyle-Width="150px" >
                   
<ControlStyle Width="150px"></ControlStyle>
                        </asp:ButtonField>
                   
                    </Columns>
                    <FooterStyle BackColor="White" ForeColor="#333333" />
                    <HeaderStyle BackColor="#336666" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#336666" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#339966" Font-Bold="True" ForeColor="White" />

                </asp:GridView>
             <!-- <table class="container" style="">
              <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">Select Document :
                          &nbsp;</td>
                      <td align="left" colspan="2">-->
                          
                          <asp:SqlDataSource ID="SqlDataSource1" runat="server" 

                              
                  ConnectionString="<%$ ConnectionStrings:DbConnectionString %>" SelectCommand=""></asp:SqlDataSource>
                     <!--     &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;</td>
                      <td align="left" colspan="2">
                          &nbsp;</td>
                      <td>
                          &nbsp;</td>
                  </tr>
                  <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">
                          &nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
                          <td align="left">
                          &nbsp;&nbsp;&nbsp;&nbsp;
                         <td align="center">
                          &nbsp;</td>
                      <td align="left">&nbsp;&nbsp;</td>
                  </tr>
                 
              </table>-->
            </form>
            </div>

            <div style="width:30%;float:right;">
            </div>
        </div>
	
	
	
	<footer style="text-align:center;color:black;">
		<div class="wrapper">
			<div class="rights">
				
				<p>© Retinal Disease Detector. All Rights Reserved 2019 </p>
			</div>

		</div>		
	</footer><!--  End footer  -->
    <script src='../ga.js'></script>
</body>
</html>