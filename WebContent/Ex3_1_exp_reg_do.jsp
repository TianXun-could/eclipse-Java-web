<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>注册信息确认</title>
</head>
<body>
	<%
	request.setCharacterEncoding("UTF-8");
	
	// 接收所有表单参数
	String username = request.getParameter("username");
	String cname = request.getParameter("cname");
	String ename = request.getParameter("ename");
	String sex = request.getParameter("sex");
	String country = request.getParameter("country");
	String province = request.getParameter("province");
	String city = request.getParameter("city");
	String otherCity = request.getParameter("otherCity");
	String password = request.getParameter("password");
	String question = request.getParameter("question");
	String answer = request.getParameter("answer");
	String officeTel = request.getParameter("officeTel");
	String homeTel = request.getParameter("homeTel");
	String mobile = request.getParameter("mobile");
	String telFirst = request.getParameter("telFirst");
	String personalEmail = request.getParameter("personalEmail");
	String officeEmail = request.getParameter("officeEmail");
	String emailFirst = request.getParameter("emailFirst");
	String fee = request.getParameter("fee");
	String consultTime = request.getParameter("consultTime");
	%>
	
	<h3>您填写的注册信息：</h3>
	用户名：<%=username %><br>
	中文名：<%=cname %><br>
	英文名：<%=ename %><br>
	性别：<%=sex %><br>
	国家：<%=country %><br>
	省份：<%=province %>，城市：<%=city %>，其他：<%=otherCity %><br>
	密码：<%=password %><br>
	找回密码问题：<%=question %><br>
	答案：<%=answer %><br>
	办公电话：<%=officeTel %><br>
	个人电话：<%=homeTel %><br>
	手机：<%=mobile %>（首选联系方式：<%=telFirst %>）<br>
	个人邮箱：<%=personalEmail %><br>
	办公邮箱：<%=officeEmail %>（首选邮箱：<%=emailFirst %>）<br>
	服务费/小时：<%=fee %> $<br>
	咨询时间：<%=consultTime %><br>
</body>
</html>
