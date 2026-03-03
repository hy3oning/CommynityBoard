package com.zeus.service;

import java.util.List;

import com.zeus.domain.Board;

public interface BoardService {

	List<Board> list() throws Exception;

	Board read(int boardNo) throws Exception;

	void create(Board board) throws Exception;

	void update(Board board) throws Exception;

	void delete(int boardNo) throws Exception;
}
