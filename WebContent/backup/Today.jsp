<%@ page language="java" contentType="text/html; charset=EUC-KR"
    pageEncoding="EUC-KR"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=EUC-KR">
<title>Insert title here</title>
<script src="../js/ipadmin.js"></script>

</head>
<body>

<%
 java.text.SimpleDateFormat formatter = new java.text.SimpleDateFormat("yyyy-MM-dd"); // 오늘 날짜
 String today = formatter.format(new java.util.Date());

 out.println("Today : " + today);
 out.println("<br>");
 
 out.println("현재시각 : " + new java.util.Date ());
 //out.println("Timezone : " + )
 
%>


<br>
<br>
<input type="button" value="실행" onClick="getIpGroup('192.168.12.5');">





</body>
</html>