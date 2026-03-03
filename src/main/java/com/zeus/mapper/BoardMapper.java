package com.zeus.mapper;

import java.util.List;

import org.apache.ibatis.annotations.Param;

import com.zeus.domain.Board;

public interface BoardMapper {

	// 목록
	List<Board> list() throws Exception;

	// 상세
	Board read(@Param("boardNo") int boardNo) throws Exception;

	// 등록 (PK는 트리거)
	int create(Board board) throws Exception;

	// 수정
	int update(Board board) throws Exception;

	// 삭제
	int delete(@Param("boardNo") int boardNo) throws Exception;
}
