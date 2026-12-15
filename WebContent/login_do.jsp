<%@ page language="java" contentType="text/html; charset=UTF-8"
pageEncoding="UTF-8" import="java.sql.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
欢迎！
<%
request.setCharacterEncoding("UTF-8");

String username=request.getParameter("username");
String password=request.getParameter("password");

Connection conn = null;
Statement stat = null;
ResultSet rs = null;

Class.forName("com.mysql.cj.jdbc.Driver");

String url = "jdbc:mysql://127.0.0.1:3307/hncst?useSSL=false&characterEncoding=utf8&serverTimezone=Asia/Shanghai";
String user = "root";
String password_db = "root";
conn = DriverManager.getConnection(url,user,password_db);
stat = conn.createStatement();

String sql = "select * from users where username='"+username+"' and passwords='"+password+"'";
rs = stat.executeQuery(sql);

if(rs.next())
{
    out.print("登录成功！！！");
}
else
{
    out.print("登录失败！！！");
}

rs.close();
stat.close();
conn.close();
%>
</body>
</html>