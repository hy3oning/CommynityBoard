<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>게시글 상세</title>

<script>
	function toggleEdit(id) {
		var el = document.getElementById("editForm-" + id);
		if (el.style.display === "none") {
			el.style.display = "block";
		} else {
			el.style.display = "none";
		}
	}
</script>

</head>
<body>

	<c:if test="${not empty msg}">
		<script>
			alert("${msg}");
		</script>
	</c:if>

	<h2>게시글 상세</h2>

	<!-- 게시글 영역 -->
	<div>
		<p>
			<strong>번호:</strong> ${board.boardNo}
		</p>
		<p>
			<strong>제목:</strong> ${board.title}
		</p>
		<p>
			<strong>작성자:</strong> ${board.writer}
		</p>
		<p>
			<strong>작성일:</strong> ${board.regDate}
		</p>
		<p>
			<strong>수정일:</strong> ${board.updDate}
		</p>
		<hr>
		<p>${board.content}</p>
	</div>

	<hr>

	<!-- 버튼 영역 -->
	<div>
		<a href="<c:url value='/board/list' />">목록</a> <a
			href="<c:url value='/board/modify?boardNo=${board.boardNo}' />">수정</a>

		<form method="post" action="<c:url value='/board/remove' />"
			style="display: inline;">
			<input type="hidden" name="boardNo" value="${board.boardNo}">
			<button type="submit">삭제</button>
		</form>
	</div>

	<hr>

	<!-- 댓글 작성 폼 -->
	<h3>댓글 작성</h3>

	<form method="post" action="<c:url value='/reply/create' />">
		<input type="hidden" name="boardNo" value="${board.boardNo}">

		<div>
			<label>작성자</label><br> <input type="text" name="writer" required>
		</div>

		<br>

		<div>
			<label>내용</label><br>
			<textarea name="content" rows="4" cols="60" required></textarea>
		</div>

		<br>

		<button type="submit">댓글 등록</button>
	</form>

	<hr>

	<!-- 댓글 목록 -->
	<h3>댓글 목록</h3>

	<c:if test="${empty replyList}">
		<p>등록된 댓글이 없습니다.</p>
	</c:if>

	<c:forEach var="reply" items="${replyList}">
		<div>
			<p>
				<strong>${reply.writer}</strong> (${reply.regDate})
			</p>
			<p>${reply.content}</p>

			<!-- 수정 버튼 -->
			<button type="button" onclick="toggleEdit('${reply.replyNo}')">
				수정</button>

			<!-- 삭제 버튼 -->
			<form method="post" action="<c:url value='/reply/delete' />"
				style="display: inline;">
				<input type="hidden" name="replyNo" value="${reply.replyNo}">
				<input type="hidden" name="boardNo" value="${board.boardNo}">
				<button type="submit">삭제</button>
			</form>

			<!-- 수정 폼 (처음엔 숨김) -->
			<div id="editForm-${reply.replyNo}"
				style="display: none; margin-top: 10px;">
				<form method="post" action="<c:url value='/reply/modify' />">
					<input type="hidden" name="replyNo" value="${reply.replyNo}">
					<input type="hidden" name="boardNo" value="${board.boardNo}">

					<textarea name="content" rows="4" cols="60" required>
${reply.content}</textarea>
					<br>
					<br>
					<button type="submit">수정 완료</button>
				</form>
			</div>

			<hr>
		</div>
	</c:forEach>

</body>
</html>