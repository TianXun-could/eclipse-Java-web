<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page language="java" import="chapter5.UserInfo"%>
<!DOCTYPE html PUBLIC "-//W3C//DTD HTML 4.01 Transitional//EN" "http://www.w3.org/TR/html4/loose.dtd">
<html>
<head>
<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
<title>显示用户信息</title>
</head>
<body>
<jsp:useBean id="user" class="chapter5.UserInfo" scope="page"/>
<jsp:setProperty name="user" property="userName" value="lijunqing"/>
<jsp:setProperty name="user" property="userPassword" value="123"/>
<jsp:setProperty name="user" property="sex" value="男"/>
<jsp:setProperty name="user" property="age" value="30"/>
<jsp:setProperty name="user" property="address" value="海南琼海"/>
<h2>显示用户信息</h2>
<table border="1">
<tr><td>用户名</td>
<td><jsp:getProperty name="user" property="userName"/></td></tr>
<tr><td>密码</td>
<td><jsp:getProperty name="user" property="userPassword"/></td>
</tr>
<tr><td>性别</td>
<td><jsp:getProperty name="user" property="sex"/></td></tr>
<tr><td>年龄</td>
<td><jsp:getProperty name="user" property="age"/></td></tr>
<tr><td>家庭住址</td>
<td><jsp:getProperty name="user" property="address"/></td></tr>
</table>
</body>
</html>
