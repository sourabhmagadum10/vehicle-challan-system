<html xmlns="http://www.w3.org/1999/xhtml">
<head>
<title>Vehicle Details</title>

<meta http-equiv="Content-type" content="text/html;charset=UTF-8" />
<script type="text/javascript" src="scripts/search.js"></script>
</head>
<body>
<br/>
<div align="center">
<h1>Vehicle Details</h1>

<label> ID:</label>
<input type="text" name="vid" />
<br/>
<br/>
<form method = "post" action="rent.jsp" >
&nbsp
&nbsp
&nbsp
&nbsp

<label>Owner First Name: </label>
<input type="text" name="fname" />
&nbsp
&nbsp
<label>Owner Last Name:</label>
<input type="text" name="lname" />

</form>

<form method = "post" action="adviser.jsp">
<label> Fine: </label>
<input type="text" name="fine" />

</form>
<form method = "post" action="adviser.jsp">
<label> Fine Type: </label>
<input type="text" name="finetype" />

</form>
<form method = "post" action="delete_std.jsp">

<input type="submit" value=" New " onClick="clear()"{font-size:80px}/>
<input type="submit" value="Save" onClick="save"/>
<input type="submit" value="Update" onClick="update()"/>
<input type="submit" value="Delete" onClick="delete()"/>

</form>

</div>
</body>
</html>