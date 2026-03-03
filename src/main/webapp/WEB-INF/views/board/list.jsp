<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시글 목록</title>
</head>
<body>
	<jsp:include page="/WEB-INF/views/common/menu.jsp" />
	<h2>게시글 목록</h2>

	<!-- 플래시 메시지 -->
	<c:if test="${not empty msg}">
		<script>
			alert("${msg}");
		</script>
	</c:if>

	<div>
		<a href="<c:url value='/board/register' />">글쓰기</a>
	</div>

	<br>

	<table border="1" cellpadding="8" cellspacing="0">
		<thead>
			<tr>
				<th>번호</th>
				<th>제목</th>
				<th>작성자</th>
				<th>작성일</th>
			</tr>
		</thead>
		<tbody>
			<c:if test="${empty list}">
				<tr>
					<td colspan="4">게시글이 없습니다.</td>
				</tr>
			</c:if>

			<c:forEach var="b" items="${list}">
				<tr>
					<td>${b.boardNo}</td>
					<td><a
						href="<c:url value='/board/read?boardNo=${b.boardNo}' />">
							${b.title} </a></td>
					<td>${b.writer}</td>
					<td>${b.regDate}</td>
				</tr>
			</c:forEach>
		</tbody>
	</table>

</body>
</html>