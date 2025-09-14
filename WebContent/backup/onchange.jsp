<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=EUC-KR">
<title>Insert title here</title>
</head>

<script src="//code.jquery.com/jquery-latest.min.js"></script>
<script>
$(function() {
	$(".my_inputs").change( function() {
		$(this).css("background-color", "yellow");
	});
});
</script>


<body>
<input class="my_inputs" type="text" value="hello" />
<input class="my_inputs" type="text" value="world" />
 


</body>
</html>