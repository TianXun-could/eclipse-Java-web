<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户登录</title>
</head>
<body>
<center>
<h1>用户登录</h1>
<hr>
<form action="LoginServlet.java" method="post" name="loginForm">
<p>用户名：<input type="text" name="username"></p>
<p>密码：<input type="password" name="password"></p>
<input type="submit" name="subi=mit1" value="提交">
<input type="reset" name="subnit2" value="取消">
</form>
</center>
</body>
</html>