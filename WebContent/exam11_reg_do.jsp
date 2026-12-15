<!-- 课本93页 -->课本93页
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<%
request.setCharacterEncoding("UTF-8");
String username=request.getParameter("username");
String password=request.getParameter("password");
String sex=request.getParameter("sex");
String email=request.getParameter("email");
String intro=request.getParameter("intro");
String[] lan=request.getParameterValues("lan");
String lans="";
if(lan!=null){
	for(int i=0;i<lan.length;i++){
		lans=lans+lan[i]+",";
	}
}
%>
</body>
</html>