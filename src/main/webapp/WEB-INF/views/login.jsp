<%@ page language="java" contentType="text/html; charset=ISO-8859-1"
	pageEncoding="ISO-8859-1"%>
<%@ page isELIgnored="false"%>
<%@page import="com.yadnyainvest.utils.CommonConstants"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<html lang="en">
<head>
<title>Login</title>

<meta http-equiv="X-UA-Compatible" content="IE=edge">
<meta name="viewport" content="width=device-width, initial-scale=1">
<link rel="stylesheet" type="text/css" href="static/css/loginPage.css?v=<%=CommonConstants.CSS_VERSION%>">
<script type="text/javascript">


</script>

</head>

<body>
 <div id="preloader" class="">
            <div class="preloader">
                <span></span>
                <span></span>
                <span></span>
                <span></span>
                <span></span>
            </div>
  </div>
<section id="login-section" class="blog-section section-padding">
<div class="wrapper">
        <div class="row loginform nomargin" id="mainLoginDiv">
        <div class="col-sm-12 col-md-12 col-xs-12  nopadding">

            <div class="col-sm-12 col-md-12 col-xs-12 LoginPageBox nopadding">
                <div class="col-sm-5 col-md-5 col-xs-12 nopadding rightSideContent">
                    <div class="">
                   
                    <div class="col-sm-12 col-md-12 col-xs-12 nopadding text-center">
                        <div class="col-sm-12 col-md-12 col-xs-12 text-center Tmargin73">
                            <div class="col-sm-12 col-md-12 col-xs-12 nopadding LoginDiv">
                                <h4 class="">LOGIN</h4>
                                <p class="">To Create Your Financial Plan</p>
								<div class="" id="login-form">
								<div class="">
									<form method="post" name="loginForm" class="form-horizontal" id="validate-form"> 
									<div class="col-md-12">
										<div class="">
											<div class="">
												<c:url var="loginUrl" value="/login" />
													<div class="col-xs-12 mb-md" id="errorMsg">
													
																<div id="invalidUser" tabindex="0" class="alert-danger alert-danger-radius hide" aria-label="Error ! Username and / or password is incorrect." style="margin-bottom: 10px;">Username and/or Password is incorrect.</div>
			
														<c:if test="${param.logout != null}">
															<br />
																<p id="succesfullLogin" tabindex="0" class="alert alert-success" aria-label="You have been logged out successfully.">You have been logged out successfully.</p>
														</c:if>
													</div> 
													<div class="form-group mb-md">
								                        <div class="col-xs-12">
								                        	<div class="input-group">							
																<span class="input-group-addon">
																	<i class="ti ti-user"></i>
																</span>
																<input type="text" id="username" name="username" class="form-control" placeholder="Username" required="required" aria-label="Please enter username.">
															</div>
								                        </div>
													</div>
						
													<div class="form-group mb-md">
								                        <div class="col-xs-12">
								                        	<div class="input-group">
																<span class="input-group-addon">
																	<i class="ti ti-key"></i>
																</span>
																<input type="password" id="password" name="password" class="form-control" id="exampleInputPassword1" placeholder="Password" required="required" aria-label="Please enter password.">
																<span id="viewPassWord" class="input-group-addon cursorPointer" tabindex="0" onclick="viewPassWord()">
																	<i class="fa fa-eye"></i>
																</span>
															</div>
								                        </div>
													</div>
						
													<div class="form-group mb-n">
														<div class="col-xs-12 unstyled">
														  <div class="pull-left">
														    <input id="rememberme" type="checkbox" class="styled-checkbox" aria-label="Remember me checkbox" name="remember-me">
														    <label for="rememberme">Remember Me</label>
														  </div>
														  <div class="pull-right">
														  	<label id="forgotPassword" tabindex="0" onclick="showForgotPasswordModal()">Forgot Password?</label>
														  </div>
														</div>
													</div>
											</div>
											<div class="margin-b-20px">
												<div class="clearfix">
													<input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}" />
													<input type="hidden" id="gpslatitude" name="gpslatitude">
						        					<input type="hidden" id="gpslongitude" name="gpslongitude">
						        					<a href="registration" class="btn btn-primary pull-left hide" title="New registration">Register</a>
													<button type="button" class="btn custom-circular-orange-btn pull-left margin-b-20px" value="Login" aria-label="" onclick="login()">Login</button>
												
													<a class="col-xs-12 text-left nopadding color-white" href="registration">Don't have an account? Please <span class="link-color">click here</span> to register. </a>
												</div>
											</div>
										</div>
									</div>
									</form>
								</div>
						</div>
                            </div>
                        </div>
                    </div>
                </div>
                    </div>
                <div class="SpaceWhileResponsiv"></div>
                
            </div>

        </div>

        <span id="lbllicenceexpiry"></span>
        
            </div>
    </div>
</section> <!-- login-section -->
		

 <script type="text/javascript">
 function login() {
	  if($('#rememberme').prop('checked'))
	  	setCookie('rememberMe', true, 365);
	  //  var checkEmail = /^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$/;
	   
	   $("#invalidUser").addClass('hide');
	   $("#invalidUser").empty();
	   
	   var username = $("#username").val();
	   var password = $("#password").val();
	   var warningMsg = "";
	   if(username == ""){
		   warningMsg = "Please Enter Email.";				  
	   }
	   /* else if(!checkEmail.test( $("#username").val())){
				 $("#username").parent().parent().addClass("error-block");
				 $("#username").val("");
				 $("#username").attr("placeholder","Please enter a valid email address");
				warningMsg +="Please Enter a valid email Address. <br>";
	   } */
	   if(password==""){
		   if(warningMsg!="")
			   warningMsg += "<br>"
		   warningMsg += "Please Enter Password.";
	   } 
	   if(warningMsg=="" ){
		    $.ajax({
		        type: 'POST',
		        url:  'login',
		        data: $('#validate-form').serialize(),
		        cache: false,
		        dataType: "json",
		        crossDomain: false,
		        beforeSend : function() {
		        	$("#preloader").show();
				},
		        success: function (data) {
		            if (data.success == "<%=CommonConstants.SUCCESS%>") {
		                $('#login-modal').modal('hide');
		                window.location.href = data.successUrl;
		            }else{		 
		            	$("#preloader").hide();
		               $("#invalidUser").removeClass('hide');
		      		   $("#invalidUser").html(data.success);
		            }
		        },
		        error: function (data) {
		        	$("#preloader").hide();
		        	   $("#invalidUser").removeClass('hide');
		      		   $("#invalidUser").html( data.responseJSON.success);      		     	
		        },
		        complete : function() {
		        //	$("#preloader").hide();
		    	},
		    });
	   }else{		 
		   $("#invalidUser").removeClass('hide');
		   $("#invalidUser").html(warningMsg);		   	
	   }	 
	}
 </script>
 <script src="/static/js/merged-footer.js?v=<%=CommonConstants.CSS_VERSION%>"></script>
 </body>
</html>

