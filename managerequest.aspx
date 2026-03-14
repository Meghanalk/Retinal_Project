<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="managerequest.aspx.cs" Inherits="SecureDataStorage.managerequest" %>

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
						<li><a href="fileupload.aspx">File Upload</a></li>
						<li><a href="filerequest.aspx">File Request</a></li> 
						<li><a href="managerequest.aspx">Manage Request</a></li>      
						<li><a href="managemyfiles.aspx">Manage My Files</a></li>                      
						<li><a href="login.aspx">Logout</a></li>
				</ul>
			</nav>
		</header>

	</section><!--  End billboard  -->


    <div style="min-height:500px;background-color:#073954;">
            <div style="width:5%;float:left;margin:0;">.
            </div>

<div style="width:50%;float:left;padding-left:1px;">
              <form id="form1" runat="server">
            <h3>Manage request page !!!</h3><br />
              <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    CellPadding="3" DataSourceID="SqlDataSource1" 
                    EmptyDataText="There are no data records to display." Width="1100px" OnRowCommand="GridView1_RowCommand" OnRowDeleted="RowDelete" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" EnableModelValidation="True">
                    <AlternatingRowStyle CssClass="abc" HorizontalAlign="Left" />
                    <Columns>
                    
                        <asp:BoundField DataField="RequestId" HeaderText="Id" 
                            SortExpression="RequestId" />
                         <asp:BoundField DataField="Filename" HeaderText="Filename" HeaderStyle-HorizontalAlign="Center"
                            SortExpression="Filename" >
<HeaderStyle HorizontalAlign="Center"></HeaderStyle>
                        </asp:BoundField>
                            <asp:BoundField DataField="UploadedBy" HeaderText="Uploaded By" 
                            SortExpression="UploadedBy" />  
                        <asp:BoundField DataField="RequestedBy" HeaderText="Requested By" 
                            SortExpression="RequestedDateBy" />                                       
                        <asp:ButtonField ButtonType="Button" CommandName="Approve" HeaderText="" ShowHeader="True" Text="Grant" ControlStyle-Width="150px" >
<ControlStyle Width="150px"></ControlStyle>
                        </asp:ButtonField>
                        <asp:ButtonField ButtonType="Button" CommandName="Revoke" HeaderText="" ShowHeader="True" Text="Revoke" ControlStyle-Width="150px" >
<ControlStyle Width="150px"></ControlStyle>
                        </asp:ButtonField>
                        <asp:ButtonField ButtonType="Button" CommandName="Reject" HeaderText="" ShowHeader="True" Text="Reject" ControlStyle-Width="150px" >
                   
<ControlStyle Width="150px"></ControlStyle>
                        </asp:ButtonField>
                   
                    </Columns>
                    <FooterStyle BackColor="White" ForeColor="#000066" />
                    <HeaderStyle BackColor="#006699" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                    <RowStyle ForeColor="#000066" />
                    <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />

                </asp:GridView>
             <!-- <table class="container" style="">
              <tr>
                      <td>
                          &nbsp;</td>
                      <td align="right">Select Document :
                          &nbsp;</td>
                      <td align="left" colspan="2">-->
                          
                          <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                              
                  ConnectionString="<%$ ConnectionStrings:SecureDbConnectionString %>" SelectCommand=""></asp:SqlDataSource>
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