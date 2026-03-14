<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="managedata.aspx.cs" Inherits="SecureDataStorage.managedata" %>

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


    		<div style="min-height:450px;background-color:#073954;">
           <center>
    <form id="HomeForm" runat="server" style="color:white;">
  
	<h2>Manage Data Loaded</h2>   
	
        <br>   
        
   <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" CssClass="table"
                    CellPadding="3"
                    EmptyDataText="There are no data records to display." Width="1200px" OnRowCommand="GridView1_RowCommand" OnRowDeleted="RowDelete" Style="color: #f5f5f5;" HeaderStyle-ForeColor="#9fdfbf" BackColor="White" BorderColor="#CCCCCC" BorderStyle="None" BorderWidth="1px" >
                    <Columns>

                        <asp:BoundField DataField="Id" HeaderText="Data Id" 
                            SortExpression="Id" />
                            <asp:BoundField DataField="DiseaseName" HeaderText="Disease Name" 
                            SortExpression="DiseaseName" />    
                            <asp:BoundField DataField="Descr" HeaderText="Description" 
                            SortExpression="Descr" /> 
                                                   
                        <asp:ButtonField ButtonType="Button" CommandName="Delete" HeaderText="Delete" ShowHeader="True" Text="Delete" ControlStyle-Width="150px" >
                   
<ControlStyle Width="150px"></ControlStyle>
                        </asp:ButtonField>
                    </Columns>
                    
                    <FooterStyle BackColor="White" ForeColor="#000066" />

<HeaderStyle ForeColor="White" BackColor="#006699" Font-Bold="True"></HeaderStyle>
                    <PagerStyle BackColor="White" ForeColor="#000066" HorizontalAlign="Left" />
                    <RowStyle ForeColor="#000066" />
                    <SelectedRowStyle BackColor="#669999" Font-Bold="True" ForeColor="White" />
                    <SortedAscendingCellStyle BackColor="#F1F1F1" />
                    <SortedAscendingHeaderStyle BackColor="#007DBB" />
                    <SortedDescendingCellStyle BackColor="#CAC9C9" />
                    <SortedDescendingHeaderStyle BackColor="#00547E" />
                    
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