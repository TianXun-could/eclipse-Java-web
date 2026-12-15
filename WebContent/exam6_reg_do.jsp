<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>显示用户注册信息</title>
<style type="text/css">
table{width:90%;border:solid 1px black;border-collapse:collapse;margin:0 auto}
table td{border:solid px Black:padding:3px}
</style>
</head>
<body>
<%
String username=request.getParameter("username");
String password=request.getParameter("password");
String sex=request.getParameter("sex");
String email=request.getParameter("email");
String []lan=request.getParameterValues("lan");
String lans="";
if (lan!=null)
{
	for(int i=0;i<lan.length;i++)
	{
		lans=lans+lan[i]+",";
	}
}
%>
<h2>用户提交注册信息</h2>
<table>
<tr><td>用户名：</td><td><%=username %></td></tr>
<tr><td>密码：</td><td><%=password %></td></tr>
<tr><td>性别：</td><td><%=sex %></td></tr>
<tr><td>E-mail：</td><td><%=email %></td></tr>
<tr><td>熟练开发语言：</td><td><%=lans %></td></tr>
</table>
</body>
</html>