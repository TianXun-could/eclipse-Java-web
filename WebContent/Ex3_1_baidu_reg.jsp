<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户注册</title>
</head>
<body>
	<h3>用户注册</h3>
	<form action="Ex3_1_baidu_reg_do.jsp" method="post">
		用户名：<input type="text" name="username"><br><br>
		密码：<input type="password" name="password"><br><br>
		性别：
		<input type="radio" name="sex" value="男" checked>男
		<input type="radio" name="sex" value="女">女
		<br><br>
		E-mail：<input type="text" name="email"><br><br>
		熟练开发语言：
		<input type="checkbox" name="lang" value="Java">Java
		<input type="checkbox" name="lang" value="C">C
		<input type="checkbox" name="lang" value="C#">C#
		<br><br>
		<input type="submit" value="提交">
		<input type="reset" value="重置">
	</form>
</body>
</html>
