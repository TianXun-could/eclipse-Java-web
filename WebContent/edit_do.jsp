<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>修改提示</title>
</head>
<body>
<%
    request.setCharacterEncoding("UTF-8");
    String id=request.getParameter("id");
    String username=request.getParameter("username");
    String passwords=request.getParameter("passwords");

    Connection conn=null;
    Statement stat=null;
    Class.forName("com.mysql.cj.jdbc.Driver");

    String url="jdbc:mysql://127.0.0.1:3307/hncst?serverTimezone=GMT&useUnicode=true&characterEncoding=utf8";
    String user="root";
    String password="root";
    conn = DriverManager.getConnection(url,user,password);
    stat = conn.createStatement();

    String sql="update users set username='"+username+"',passwords='"+passwords+"' where id="+id;
    int a=stat.executeUpdate(sql);

    if(a>0)
    {
        out.print("<h3 align='center' style='margin-top:100px'>修改成功！</h3>");
        out.print("<meta http-equiv='refresh' content='1;url=exam10_list.jsp'>");
    }
    else
    {
        out.print("<h3 align='center' style='margin-top:100px'>修改失败！</h3>");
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
