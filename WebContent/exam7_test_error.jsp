<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
<p style="dont-size:20px;color:red">
您的答案不正确，正确答案应该是<%=request.getParameter("answer") %>!
</p>
<a href="exam7_test.jsp">继续答题</a>
</body>
</html>