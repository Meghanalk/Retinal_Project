<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="manageusers.aspx.cs" Inherits="SecureDataStorage.manageusers" %>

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

    <style>
        th,td
        {
            text-align:center;
        }
    </style>
</head>
<body>

	<section class="billboard light" style="height:100px;">
		<header class="wrapper light" style="margin-left: 70px;">
			<a href="index.aspx"><img class="logo" src="img/logo.png" alt="" style="width:30%;height:50px;"/></a>
			<nav>
				<ul>
					<li><a href="adminhome.aspx">Home</a></li>
					<li><a href="adddata.aspx">Add Data</a></li>                    
					<li><a href="manageusers.aspx">Users</a></li>
					<li><a href="managefiles.aspx">Uploads</a></li>
					<li><a href="managedata.aspx">Data</a></li>
					<li><a href="login.aspx">Logout</a></li>
				</ul>
			</nav>
		</header>

	</section><!--  End billboard  -->

    
    <div style="min-height:400px;background-color:#073954;color:white;padding-top:50px;">
    <form id="HomeForm" runat="server" style="color:white;">
  
	<h2>Manage Users</h2>   
	
        <br>   
        
   <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table"
                    CellPadding="4"
                    EmptyDataText="There are no data records to display." 
                    GridLines="Horizontal" Width="1100px" OnRowCommand="GridView1_RowCommand" OnRowDeleted="RowDelete" Style="color: #f5f5f5;" HeaderStyle-ForeColor="#9fdfbf" BackColor="White" BorderColor="#336666" BorderStyle="Double" BorderWidth="3px" EnableModelValidation="True" RowStyle-Height="20px">
                    <Columns>
                        <asp:BoundField DataField="Username" HeaderText="Username" 
                            SortExpression="Username" />
                            <asp:BoundField DataField="Name" HeaderText="Name" 
                            SortExpression="Name" />  
                            <asp:BoundField DataField="Phone" HeaderText="Phone #" 
                            SortExpression="Phone" />     
                            <asp:BoundField DataField="Email" HeaderText="Email Id" 
                            SortExpression="Email" />                              
                        <asp:ButtonField ButtonType="Button" CommandName="Delete" HeaderText="Delete" ShowHeader="True" Text="Delete" ControlStyle-Width="150px" ControlStyle-CssClass="btn btn-primary btn-md" >
                   
<ControlStyle CssClass="btn btn-primary btn-md" Width="150px"></ControlStyle>
                        </asp:ButtonField>
                   
                    </Columns>
                    
                    <FooterStyle BackColor="White" ForeColor="#333333" />

<HeaderStyle ForeColor="White" BackColor="#336666" Font-Bold="True"></HeaderStyle>
                    <PagerStyle BackColor="#336666" ForeColor="White" HorizontalAlign="Center" />
                    <RowStyle BackColor="White" ForeColor="#333333" />
                    <SelectedRowStyle BackColor="#339966" Font-Bold="True" ForeColor="White" />
                    
                </asp:GridView>
                          
    <br />
    <br />

  
  </form>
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