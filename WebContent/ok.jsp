<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>登陆成功</title>
</head>
<body>
<%
	String name=(String)session.getAttribute("abc"); //session.getAttribute("名称"):取数据，将这个名称的值取出来
%>
欢迎你，<%=name %>
</body>
</html>