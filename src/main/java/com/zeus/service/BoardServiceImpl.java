package com.zeus.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.zeus.domain.Board;
import com.zeus.mapper.BoardMapper;

@Service
public class BoardServiceImpl implements BoardService {

	@Autowired
	private BoardMapper boardMapper;

	@Override
	public List<Board> list() throws Exception {
		return boardMapper.list();
	}

	@Override
	public Board read(int boardNo) throws Exception {
		return boardMapper.read(boardNo);
	}

	@Override
	@Transactional
	public void create(Board board) throws Exception {
		int count = boardMapper.create(board);
		if (count != 1)
			throw new RuntimeException("board create failed");
	}

	@Override
	@Transactional
	public void update(Board board) throws Exception {
		int count = boardMapper.update(board);
		if (count != 1)
			throw new RuntimeException("board update failed");
	}

	@Override
	@Transactional
	public void delete(int boardNo) throws Exception {
		int count = boardMapper.delete(boardNo);
		if (count != 1)
			throw new RuntimeException("board delete failed");
	}
}
