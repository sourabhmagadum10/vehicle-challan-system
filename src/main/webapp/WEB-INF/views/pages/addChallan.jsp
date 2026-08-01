<html>
<head>
	<title>Challan Details</title>



	<meta http-equiv="Content-type" content="text/html;charset=UTF-8" />
	<script type="text/javascript" src="scripts/search.js"></script>
</head>
<body>
<br/>

<div align="center">

	<h1>Challan Details</h1>

	<label> ID:</label>
	<input type="text" name="cid" />
<br/>
<br/>
<form method = "post" action="rule.jsp">
	<label> Rule: </label>
	<input type="text" name="rule" />
</form>

<form method = "post" action="fine.jsp">
	<label> Fine: </label>
	<input type="text" name="fine" />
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