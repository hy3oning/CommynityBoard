<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>글 등록</title>
</head>
<body>

	<h2>글 등록</h2>

	<form method="post" action="<c:url value='/board/register' />">

		<div>
			<label>제목</label><br> <input type="text" name="title" required>
		</div>

		<br>

		<div>
			<label>작성자</label><br> <input type="text" name="writer" required>
		</div>

		<br>

		<div>
			<label>내용</label><br>
			<textarea name="content" rows="10" cols="60" required></textarea>
		</div>

		<br>

		<button type="submit">등록</button>
		<a href="<c:url value='/board/list' />">목록</a>

	</form>

</body>
</html>