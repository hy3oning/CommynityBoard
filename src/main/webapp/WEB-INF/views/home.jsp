<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<body>
	<nav class="menu">
		<ul>
			<li><a href="<c:url value='/' />">Home</a></li>
			<li><a href="<c:url value='/board/list' />">게시판</a></li>
			<li><a href="<c:url value='/board/register' />">글쓰기</a></li>
		</ul>
	</nav>
	<h2>어서오십시오</h2>
</body>
</html>