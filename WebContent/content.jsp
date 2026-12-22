<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>过滤器测试</title>
</head>
<body>
<form action="content.jsp" method="post">
<p>请输入内容：<input type="text" name="content"></p>
<input type="submit" value="提交">
</form>

<p>收到的内容：<%= request.getParameter("content") %></p>
</body>
</html>
