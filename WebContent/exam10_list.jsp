<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户信息</title>
</head>
<body>
<h2>用户信息列表</h2>
<%
    Connection conn=null;
    Statement stat=null;
    ResultSet rs =null;
    Class.forName("com.mysql.cj.jdbc.Driver");

    String url="jdbc:mysql://127.0.0.1:3307/hncst?serverTimezone=GMT&useUnicode=true&characterEncoding=utf8";
    String user="root";
    String password="root";
    conn = DriverManager.getConnection(url,user,password);
    stat = conn.createStatement();
    String sql="SELECT * FROM users";
    rs = stat.executeQuery(sql);
%>
<table width="90%" border ="1" align="center" cellspacing="1">
<tr>
<td>ID</td>
<td>用户名</td>
<td>密码</td>
<td>操作</td>
</tr>
<%
    while (rs.next())
    {%>
<tr>
    <td><%=rs.getInt("id")%></td>
    <td><%=rs.getString("username")%></td>
    <td><%=rs.getString("passwords")%></td>
    <td>
        <a href="edit.jsp?id=<%=rs.getInt("id")%>">修改</a>
        &nbsp;|&nbsp;
        <a href="delete.jsp?id=<%=rs.getInt("id")%>">删除</a>
    </td>

</tr>
<%}
if (rs!=null){
    rs.close();
}
if (stat!=null){
    stat.close();
}
if (conn!=null){
    conn.close();
}
%>
</table>
</body>
</html>
