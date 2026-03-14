<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="filerequest.aspx.cs" Inherits="SecureDataStorage.filerequest" %>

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
            <div style="width:10%;float:left;margin:0;">.
            </div>


 <div style="width:50%;float:left;padding-left:1px;">
              <form id="form1" runat="server">
            <h3>Documents in Cloud Uploaded by other users</h3><br />
              <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                    CellPadding="4" DataSourceID="SqlDataSource1" 
                    EmptyDataText="There are no data records to display." ForeColor="#333333" 
                    GridLines="None" Width="800px" OnRowCommand="GridView1_RowCommand" OnRowDeleted="RowDelete" EnableModelValidation="True">
                             <Columns>
                    
                        <asp:BoundField DataField="DocId" HeaderText="Id" 
                            SortExpression="DocId" />
                         <asp:BoundField DataField="Filename" HeaderText="Filename" HeaderStyle-HorizontalAlign="Center"
                            SortExpression="Filename" />
                            <asp:BoundField DataField="UploadedBy" HeaderText="Uploaded By" 
                            SortExpression="UploadedBy" />  
                        <asp:BoundField DataField="UploadedDate" HeaderText="Uploaded Date" 
                            SortExpression="UploadedDate" />                    
                        <asp:BoundField DataField="DocAuthor" HeaderText="Author" 
                            SortExpression="DocAuthor" HeaderStyle-HorizontalAlign="Center" />                       
                        <asp:ButtonField ButtonType="Button" CommandName="Request" HeaderText="Send Request" ShowHeader="True" Text="File Request" ControlStyle-Width="150px" />
                    </Columns>
                    <EditRowStyle BackColor="#999999" />
                    <FooterStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <HeaderStyle BackColor="#5D7B9D" Font-Bold="True" ForeColor="White" />
                    <PagerStyle BackColor="#284775" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="#F7F6F3" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#E2DED6" Font-Bold="True" ForeColor="#333333" />

                </asp:GridView>
                  <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="<%$ ConnectionStrings:SecureDbConnectionString %>" SelectCommand=""></asp:SqlDataSource>
            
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