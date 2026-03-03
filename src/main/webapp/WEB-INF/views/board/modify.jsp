<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시글 수정</title>
</head>
<body>
	<h2>게시글 수정</h2>

	<form method="post" action="<c:url value='/board/modify' />">

		<input type="hidden" name="boardNo" value="${board.boardNo}">

		<div>
			<label>제목</label><br> <input type="text" name="title"
				value="${board.title}" required>
		</div>

		<br>

		<div>
			<label>작성자</label><br>
			<!-- 익명 게시판이라도 보통 작성자는 수정 못하게 readonly 추천 -->
			<input type="text" name="writer" value="${board.writer}" readonly>
		</div>

		<br>

		<div>
			<label>내용</label><br>
			<textarea name="content" rows="10" cols="60" required>${board.content}</textarea>
		</div>

		<br>

		<button type="submit">수정</button>
		<a href="<c:url value='/board/read?boardNo=${board.boardNo}' />">취소</a>

	</form>

</body>
</html>