<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
    <%@ page import="java.sql.*,java.util.*"  %>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>用户信息</title>
</head>
<body>
<h2>用户信息列表</h2>
<%
//分页参数
int pagesize=5;
int id=1;//当前页
int spage=1;//页码
String Ppage="";//前页
String npage="";//下一页
int rowcount=0;
int pagecount=0;
String path="";
if(request.getParameter("id")!=null){
	try{
		id=Integer.parseInt(request.getParameter("id"));
	}catch(Exception e){
		id=1;
	}
}
Connection conn=null;
Statement stat=null;
ResultSet rs=null;
Class.forName("com.mysql.cj.jdbc.Driver");
String url="jdbc:mysql://127.0.0.1:3307/hncst?serverTimezone=GMT&useUnicode=true&characterEncoding=utf8";
String user="root";
String passwords="root";
conn=DriverManager.getConnection(url,user,passwords);
stat=conn.createStatement();
String sql="SELECT count(*) FROM users";
rs=stat.executeQuery(sql);
rs.next();
rowcount=rs.getInt(1);
rs.close();
if(rowcount % pagesize == 0){
	pagecount=rowcount/pagesize;
}
else{
	pagecount=rowcount/pagesize + 1;
}
if(pagecount==0){
	pagecount=1;
}
spage=id;
if(spage>pagecount){
	spage=pagecount;
}
if(spage<1){
	spage=1;
}
sql="SELECT * FROM users limit "+(spage-1)*pagesize+","+pagesize;
rs=stat.executeQuery(sql);
%>
<table width="90%" border="1" align="center" cellspacing="1">
<tr>
<td>用户名：</td>
<td>密码：</td>
<td>性别：</td>
<td>E-mail</td>
<td>熟练开发语言：</td>
</tr>
<%
while(rs.next()){
	out.print("<tr>");
	out.print("<td>"+rs.getString("username")+"</td>");
	out.print("<td>"+rs.getString("passwords")+"</td>");
	out.print("<td>"+rs.getString("sex")+"</td>");
	out.print("<td>"+rs.getString("email")+"</td>");
	out.print("<td>"+rs.getString("lan")+"</td>");
	out.print("</tr>");
}
if(rs!=null){
	rs.close();
}
if(stat!=null){
	stat.close();
}
if(conn!=null){
	conn.close();
}
%>
</table>
<center>
<% if(spage==1){ %>
首页
上一页
<%}else{ %>
<a href="?id=1">首页</a>
<a href="?id=<%=(spage-1) %>">上一页</a>
<%}
if(spage>=pagecount){
%>
下一页
尾页
<%}else{ %>
<a href="?id=<%=(spage+1) %>">下一页</a>
<a href="?id=<%=pagecount %>">尾页</a>
<%} %>
</center>
</body>
</html>
