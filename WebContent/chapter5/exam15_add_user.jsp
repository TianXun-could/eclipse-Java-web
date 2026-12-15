<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>添加用户界面</title>
</head>
<body>
<center><br>
<h1>添加用户</h1>
<hr>
<form action="exam15_add_user_do.jsp" method="post" name="addUser">
<p>用户名：<input type="text" name="name"></p>
<p>密码：<input type="password" name="password"></p>
<input type="submit" name="submit1" value="提交">
<input type="reset" name="submit2" value="重写">
</form>
</center>
</body>
</html>
