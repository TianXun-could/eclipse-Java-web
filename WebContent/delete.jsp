<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>删除提示</title>
</head>
<body>
<%
    String id=request.getParameter("id");
    Connection conn=null;
    Statement stat=null;
    Class.forName("com.mysql.cj.jdbc.Driver");

    String url="jdbc:mysql://127.0.0.1:3307/hncst?serverTimezone=GMT&useUnicode=true&characterEncoding=utf8";
    String user="root";
    String password="root";
    conn = DriverManager.getConnection(url,user,password);
    stat = conn.createStatement();
    String sql="delete from users where id='"+id+"'";
    int a=stat.executeUpdate(sql);

    if(a>0)
    {
        out.print("<h3 align='center' style='margin-top:100px'>删除成功！</h3>");
        out.print("<meta http-equiv='refresh' content='1;url=exam10_list.jsp'>");
    }
    else
    {
        out.print("<h3 align='center' style='margin-top:100px'>删除失败！</h3>");
        out.print("<meta http-equiv='refresh' content='1;url=exam10_list.jsp'>");
    }

    if (stat!=null){
        stat.close();
    }
    if (conn!=null){
        conn.close();
    }
%>
</body>
</html>
