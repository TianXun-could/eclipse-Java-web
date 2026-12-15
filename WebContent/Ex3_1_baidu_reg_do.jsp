<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>注册信息</title>
</head>
<body>
	<%
	// 解决post提交中文乱码
	request.setCharacterEncoding("UTF-8");
	
	// 获取表单参数
	String username = request.getParameter("username");
	String password = request.getParameter("password");
	String sex = request.getParameter("sex");
	String email = request.getParameter("email");
	// 复选框用getParameterValues，返回字符串数组
	String[] langs = request.getParameterValues("lang");
	%>
	
	<h3>您的注册信息：</h3>
	用户名：<%=username %><br>
	密码：<%=password %><br>
	性别：<%=sex %><br>
	邮箱：<%=email %><br>
	熟练开发语言：
	<%
	if(langs != null){
		for(String lang : langs){
			out.print(lang + " ");
		}
	}else{
		out.print("未选择");
	}
	%>
</body>
</html>
