<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>登录处理</title>
</head>
<body>

<jsp:useBean id="db" class="chapter5.DBManager" scope="page"/>

<%
request.setCharacterEncoding("UTF-8");

String username = request.getParameter("username");
String password = request.getParameter("password");

username = username.trim();
password = password.trim();

String sql = "select * from users where username='" + username
        + "' and passwords='" + password + "'";

ResultSet rs = db.getResult(sql);

if (rs != null && rs.next()) {
    String sex = rs.getString("sex");
    String email = rs.getString("email");
    String lan = rs.getString("lan");
    String intro = rs.getString("intro");

    out.println("<h2>登录成功！</h2>");
    out.println("<p>欢迎你：" + username + "</p>");
    out.println("<p>性别：" + sex + "</p>");
    out.println("<p>E-mail：" + email + "</p>");
    out.println("<p>熟练开发语言：" + lan + "</p>");
    out.println("<p>简介：" + intro + "</p>");
} else {
    out.println("<h2>用户名或密码错误！</h2>");
}

db.Release();
%>

<p><a href="login.jsp">返回登录页面</a></p>

</body>
</html>
