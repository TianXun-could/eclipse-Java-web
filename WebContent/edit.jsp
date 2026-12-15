<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.sql.*,java.util.*" %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>修改用户</title>
</head>
<body>
<h2 align="center">修改用户信息</h2>
<%
    String id=request.getParameter("id");
    if(id==null || id.trim().equals("")){
        out.print("参数错误，请从列表页进入！<a href='exam10_list.jsp'>返回列表</a>");
        return;
    }

    Connection conn=null;
    Statement stat=null;
    ResultSet rs=null;
    Class.forName("com.mysql.cj.jdbc.Driver");

    String url="jdbc:mysql://127.0.0.1:3307/hncst?serverTimezone=GMT&useUnicode=true&characterEncoding=utf8";
    String user="root";
    String password="root";
    conn = DriverManager.getConnection(url,user,password);
    stat = conn.createStatement();
    String sql="select * from users where id="+id;
    rs = stat.executeQuery(sql);
    rs.next();
%>
<form action="edit_do.jsp" method="post">
    <input type="hidden" name="id" value="<%=rs.getInt("id")%>">
    <table border="1" width="400" align="center" cellspacing="1">
        <tr>
            <td>用户名</td>
            <td><input type="text" name="username" value="<%=rs.getString("username")%>"></td>
        </tr>
        <tr>
            <td>密码</td>
            <td><input type="text" name="passwords" value="<%=rs.getString("passwords")%>"></td>
        </tr>
        <tr>
            <td colspan="2" align="center">
                <input type="submit" value="保存修改">
                &nbsp;&nbsp;
                <a href="exam10_list.jsp">返回列表</a>
            </td>
        </tr>
    </table>
</form>
<%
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
</body>
</html>
