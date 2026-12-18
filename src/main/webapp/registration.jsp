<html>

<head>
	<title>Registration Form</title>

	<meta http-equiv="Content-type" content="text/html;charset=UTF-8" />
	<link href="https://cdn.jsdelivr.net/npm/bootstrap@5.0.2/dist/css/bootstrap.min.css" rel="stylesheet"
		integrity="sha384-EVSTQN3/azprG1Anm3QDgpJLIm9Nao0Yz1ztcQTwFspd3yD65VohhpuuCOmLASjC" crossorigin="anonymous">
	<script src="https://ajax.googleapis.com/ajax/libs/jquery/3.3.1/jquery.min.js">
	</script>
	<script type="text/javascript">

		var flag = 0;

		// function txtValid() {

		// 	var firstName = document.getElementById("ownerFirstName").value;
		// 	var lastName = document.getElementById("ownerLastName").value;
		// 	var phoneNumber = document.getElementById("ownerPhoneNumber").value;
		// 	var username = document.getElementById("userLoginId").value;
		// 	var password = document.getElementById("userLoginPassword").value;

		// 	if (firstName == "") {
		// 		alert("pls enter first name");

		// 	}
		// 	if (lastName == "") {
		// 		alert("plese enter a last name");

		// 	}
		// 	if (phoneNumber == "") {
		// 		alert("pls enter a phone number");
		// 	}
		// 	if (username == "") {
		// 		alert("pls enter a user name");
		// 	}
		// 	if (password == "") {
		// 		alert("pls enter a password");
		// 	}
		// 	else //(firstName != "" && lastName != "" && phoneNumber != "" && username != "" && password != "")
		// 	{
		// 		//alert("Registration successfully back to login ");
		// 		return flag++;

		// 	}
		// }

		function openWin() {
			myWin = window.open("http://localhost:8080/challan/registration.jsp");
		}



		function userRegistration() {

			var user = {
				ownerFirstName: document.getElementById('ownerFirstName').value,
				ownerLastName: document.getElementById('ownerLastName').value,
				ownerPhoneNumber: document.getElementById('ownerPhoneNumber').value,
				userLoginId: document.getElementById('userLoginId').value,
				userLoginPassword: document.getElementById('userLoginPassword').value

			};
			if (flag == 0)
				$.ajax({
					type: 'POST',
					url: '/challan/user/registerUser',
					data: JSON.stringify(user),
					cache: false,
					contentType: "application/json",
					crossDomain: false,
					success: function (data) {
						if (data != null && data.id != "" /* && data.ownerFirstName !="" && data.ownerLastName !== "" && data.ownerPhoneNumber !="" && data.userLoginId !="" && data.userLoginPassword !="" */){
							alert("User registration successfully done");
							window.location.href = "http://localhost:8080/challan/registrationSuccess.jsp";

						}else
							alert("Fill the empty field");
					},
					error: function (data) {
						alert("System error. Please contact system administrator.");
					},
					complete: function () {
						//	$("#preloader").hide();
					},
				});
		}




		function clearField() {
			document.getElementById("ownerFirstName").value = "";
			document.getElementById("ownerLastName").value = "";
			document.getElementById("ownerPhoneNumber").value = "";
			document.getElementById("userLoginId").value = "";
			document.getElementById("userLoginPassword").value = "";

		}

	</script>
	<!-- <style>
	.button {
  		background-color: rgb(184, 15, 77)22, 148;
  		border: none;
  		color: rgb(174, 47, 47);
  		text-align: center;
  		text-decoration: none;
  		display: inline-block;
  		font-size: 16px;
	}
	.bImage {
		background-image: url("https://images.pexels.com/photos/129731/pexels-photo-129731.jpeg?auto=compress&cs=tinysrgb&w=1260&h=750&dpr=1");
		height: 100%;
		background-repeat: no-repeat;
		background-position: center;
		background-size: cover;
		}
</style> -->


</head>

<body>

	<div class="row-2 container d-flex justify-content-center w-100 rounded-circle">
		<form class="w-100 mt-5 col-12  shadow-lg p-3 mb-5 bg-white rounded d-flex justify-content-center">
			<!-- <h1>Registration </h1> -->
			<div class="row w-75 mb-3 mt-3">
				<div class="col-xs-4 mb-2 w-25 ">
					<label class="form-label"> First Name: </label>
					<input class="form-control" type="text" id="ownerFirstName" autocomplete="off" required />
				</div>
				<div class="col-xs-4 mb-2 w-25">
					<label class="form-label">Last Name:</label>
					<input class="form-control" type="text" id="ownerLastName" autocomplete="off" required />
				</div>

				<div class="col-xs-4 mb-2 w-25  ">
					<label class="form-label">Phone Number:</label>
					<input class="form-control" type="tel " maxlength="10" pattern="[0-9]{10}" id="ownerPhoneNumber" required />
				</div>
				<div class=" w-50 mb-2">
					<label class="form-label">Username:</label>
					<!-- <input class="form-control" type="text" id="userLoginId" required /> -->
					<input type="email" class="form-control  " id="userLoginId" aria-describedby="emailHelp">
				</div>
				<div class=" w-50 mb-2  ">
					<label class="form-label">Password:</label>
					<input class="form-control" type="password" id="userLoginPassword" required />
				</div>
				<div class="w-50 mt-3 ">
					<button id="submit" onClick=" userRegistration(); clearField(); "
						class="btn btn-primary justify-content-center">Submit</button>
				</div>
				<!-- <a href="http://localhost:8080/challan/login.jsp"><button class="">Sign In</button></a>
				 -->
			</div>
		</form>
	</div>
</body>

</html>