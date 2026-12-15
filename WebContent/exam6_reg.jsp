<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户注册</title>
</head>
<body>
<form id="reg" name="reg" method="post" action="exam6_reg_do.jsp">
用户注册<br/>
用户名：<input name="username" type="text" id="username"/><br/>
密码：<input name="password" type="password" id="password"/><br/>
性别：<input type="radio" name="sex" value="male"/>男
	 <input type="radio" name="sex" value="female"/>女<br/>
E-mail:<input name="email" type="text" id="email"/><br/>
熟练开发语言：<input name="lan" type="checkbox" id="lan" value="java"/>Java
			 <input name="lan" type="checkbox" id="lan" value="c"/>C
			 <input name="lan" type="checkbox" id="lan" value="c#"/>C#<br/>
<input type="submit" name="Submit" value="提交"/>
<input type="reset" name="Submit2" value="重置"/>
</form>
</body>
</html>