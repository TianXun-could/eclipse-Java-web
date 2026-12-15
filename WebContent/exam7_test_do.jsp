
<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>

<body>
<%
try{
	int answer=Integer.parseInt(request.getParameter("answer"));
	int userAnswer=Integer.parseInt(request.getParameter("userAnswer"));
	if(answer==userAnswer){
		response.sendRedirect("exam7_test_correct.jsp");
	}
	else{
		response.sendRedirect("exam7_test_error.jsp");
	}
}
catch(NumberFormatException e){
	out.println("您必须输入整数作为答案");
}
%>
</body>
</html>