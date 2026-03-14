<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="contact.aspx.cs" Inherits="SecureDataStorage.contact" %>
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
					<li><a href="aboutus.aspx">About Us</a></li>
					<li><a href="register.aspx">Register</a></li>
					<li><a href="login.aspx">Login</a></li>
					<li><a href="contact.aspx">Contact Us</a></li>
				</ul>
			</nav>
		</header>

	</section><!--  End billboard  -->
<div class="row">
    <div class="col-md-6 " id="form_container">
        <center><h1>Contact Us</h1></center>
        <p style="text-align:center;">
           Please send your message below. We will get back to you at the earliest!
        </p><br /><br />
        <form role="form" method="post" id="reused_form" runat="server"  style="text-align:center;">

            <div class="row"  style="text-align:center;font-size:25px;">
                <div class="col-sm-12 form-group">
                    <label for="message">
                        Message:</label><br />
                    <textarea class="form-control" type="textarea" id="message" name="message" maxlength="6000" rows="7" cols="70"></textarea>
                </div>
            </div><br />
            <div class="row"  style="text-align:center;font-size:25px;">
                <div class="col-sm-6 form-group">
                    <label for="name">
                        Your Name:</label><br />
                    <input type="text" class="form-control" id="name" name="name" style="width:600px;" required>
                </div><br />
            <div class="row"  style="text-align:center;font-size:25px;">
                    <label for="email">
                        Email:</label><br />
                    <input type="email" class="form-control" id="email" name="email"  style="width:600px;" required>
                </div>
            </div>


            <br /><br />
            <div class="row">
                <div class="col-sm-12 form-group">
                    <asp:Button ID="Button1" runat="server" Text="Send Message" />
                </div>
            </div>

        </form>
        <div id="success_message" style="width:100%; height:100%; display:none; ">
            <h3>Posted your message successfully!</h3>
        </div>
        <div id="error_message"
                style="width:100%; height:100%; display:none; ">
                    <h3>Error</h3>
                    Sorry there was an error sending your form.

        </div>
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