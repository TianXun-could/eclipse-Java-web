<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>统计访问人数</title>
</head>
<body>
<%
	//从application取出全局访问数
	Object count = application.getAttribute("Count");
	int num;
	//判断session里有没有标记，没有代表第一次点击
	if(session.getAttribute("hasVisit")==null){
		if(count == null){
			//网站第一次被访问
			num = 1;
		}
		else{
			num = (Integer)count;
			num+=1;
		}
		//更新全局application计数
		application.setAttribute("Count",num);
		//给当前用户session打上.已访问标记
		session.setAttribute("hasVisit","yes");
	}

%>
<center>
	<h2>本站累计访问人数：<%=application.getAttribute("Count") %></h2>
</center>
</body>
</html>