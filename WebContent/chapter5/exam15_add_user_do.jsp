<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>数据库连接</title>
</head>
<body>
<jsp:useBean id="db" class="chapter5.DBManager" scope="page"/>
<%
    String name=request.getParameter("name");
    String password=request.getParameter("password");
    name=name.trim();
    password=password.trim();
    String sql="insert into users(username,passwords)values('"+name+"','"+password+"')";
    db.executeSql(sql);
    db.Release();
    out.println("添加成功！");

%>
</body>
</html>
