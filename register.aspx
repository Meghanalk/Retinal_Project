<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="register.aspx.cs" Inherits="SecureDataStorage.register" %>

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


    <script src="https://ajax.googleapis.com/ajax/libs/jquery/1.12.2/jquery.min.js"></script>
<script>
    $(document).ready(function () {
        $("#phone").change(function () {
            var phone = document.getElementById('phone').value;
            var intRegex = /^(7|8|9)[0-9]{9}$/;
            if ((phone.length < 6) || (!intRegex.test(phone))) {
                alert('Please enter a valid phone number.');
				 $("#phone").focus();
                return false;
            }
        });
    });
</script>
<script>
    $(document).ready(function () {
        $("#mailid").change(function () {
            var email = document.getElementById('mailid').value;
            var emailReg = /^(([^<>()\[\]\\.,;:\s@"]+(\.[^<>()\[\]\\.,;:\s@"]+)*)|(".+"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
           if(!emailReg.test(email) || email == '')
                {
                alert('Please enter a valid email id.');
				 $("#mailid").focus();
                return false;
            }
        });
    });
</script>
    <script>
    $(document).ready(function () {
        $("#name").change(function () {
            document.getElementById('uname').value = document.getElementById('name').value + Math.floor((Math.random() * 900) + 1);

        });
    });
</script>
<script>
    $(document).ready(function () {
        $("#age").change(function () {
            var age = document.getElementById('age').value;
            var regage = /^[0-9]{2}$/;
            if (!regage.test(age)) {
                alert("invalid age");
				
				 $("#age").focus();
            }
        });
    });
</script>
</head>
<body>

	<section class="billboard light" style="height:100px;">
		<header class="wrapper light" style="margin-left: 70px;">
			<a href="index.aspx"><img class="logo" src="img/logo.png" alt="" style="width:30%;height:50px;"/></a>
			<nav>
				<ul>
					<!--<li><a href="aboutus.aspx">About Us</a></li>-->
					<li><a href="register.aspx">Register</a></li>
					<li><a href="login.aspx">Login</a></li>
					<li><a href="contact.aspx">Contact Us</a></li>
				</ul>
			</nav>
		</header>

	</section><!--  End billboard  -->

 <div style="min-height:500px;background-color:#073954;background-image:url('./img/bg.jpg');">
.<div style="width:40%;float:left;margin:0;">
    <img src="./img/img1.jpg" style="height:500px;"/>
            </div>


            <div style="width:50%;float:left;padding-left: 125px;padding-top:10px;color:darkslateblue;">
            
	<form id="form1" runat="server">
        <table class="style1" style="color:darkslateblue;padding-top:10px;font-size:20px;font-weight:bold;padding-left:50px;">
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>&nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="center" colspan="2">
                            <span style="font-weight:bolder;font-size:25px;color:darkslateblue;">Welcome to the signup page !!!</span></td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>&nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            Name:</td>
                        <td>
                        &nbsp;
                        <input type="text" placeholder="Enter your name" runat="server" 
                                id="name" />
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            Enter Desired Password:</td>
                        <td>
                        &nbsp;
                        <input type="password" placeholder="Enter desired password" runat="server" id="pswd" />
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            Confrm Password:</td>
                        <td>
                        &nbsp;
                        <input type="password" placeholder="Confirm password" runat="server" 
                                id="cpswd" />
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>&nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            Enter Desired Username:</td>
                        <td>&nbsp;
                        <input type="text" readonly="readonly" placeholder="Enter desired username" runat="server" id="uname" />
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            Age:</td>
                        <td>
                        &nbsp;
                        <input type="text" placeholder="Enter your age" runat="server" 
                                id="age" />
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style5">
                            </td>
                        <td class="style6">
                            </td>
                        <td align="right" class="style5">
                            Email Id:</td>
                        <td class="style5">
                        &nbsp;
                        <input type="text" placeholder="Enter your mail id" runat="server" 
                                id="mailid" />
                            &nbsp;</td>
                        <td class="style5">
                            </td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td class="style3">
                            </td>
                        <td class="style4">
                            </td>
                        <td align="right">
                            Gender:</td>
                        <td>
                        &nbsp;
                        <select id="gender" runat="server">
                        <option>--Select--</option>                        
                        <option>Male</option>
                        <option>Female</option>
                        </select>
                            &nbsp;</td>
                        <td class="style3">
                            </td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            Phone Number:</td>
                        <td>
                        &nbsp;
                        <input type="text" placeholder="Enter your phone number" runat="server" 
                                id="phone" />
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="right">
                            <input id="reset" type="button" value="Reset" runat="server" onserverclick="Reset" style="background-color:#B8D4E3;border-radius:5px;width:95px;" /></td>
                        <td>
                            &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                             <input id="login" type="button" value="Submit" runat="server" onserverclick="Submit" style="background-color:#B8D4E3;border-radius:5px;width:95px;" />
                        </td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    <tr>
                        <td>
                            &nbsp;</td>
                        <td class="style2">
                            &nbsp;</td>
                        <td align="center" colspan="2">
                            <a href="login.aspx" style="color:darkslateblue;padding-top:0px;font-size:20px;font-weight:bold;"> Go to login page !!!</a>&nbsp;</td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    
                </table>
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