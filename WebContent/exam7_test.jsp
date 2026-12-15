<%@ page contentType="text/html;charset=UTF-8" language="java" import="java.util.Random" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>四则运算测试</title>
</head>
<body>
<h1>四则运算测试</h1>
<hr/>
<%
Random rand=new Random();
int a=rand.nextInt(100);
int b=rand.nextInt(100);
int operator=rand.nextInt(4);
int answer=0;
out.print(a);
switch(operator){
	case 0:
		out.print("+");
		answer=a+b;
		break;
	case 1:
		out.print("-");
		answer=a-b;
		break;
	case 2:
		out.print("*");
		answer=a*b;
		break;
	case 3:
		answer=a/b;
		out.print("/");
}
out.print(b);
out.print("=");
%>
<form action="exam7_test_do.jsp" method="get">
<input type="hidden" name="answer" value="<%=answer %>"/>
<input type="text" name="userAnswer"/><br/>
<input type="submit" value="提交"/>
</form>
</body>
</html>