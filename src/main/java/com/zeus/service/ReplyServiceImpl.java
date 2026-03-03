package com.zeus.service;

import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import com.zeus.domain.Reply;
import com.zeus.mapper.ReplyMapper;

@Service
public class ReplyServiceImpl implements ReplyService {
	@Autowired
	private ReplyMapper replyMapper;

	@Override
	@Transactional
	public void create(Reply reply) throws Exception {
		int count = replyMapper.create(reply);
		if (count != 1)
			throw new RuntimeException("reply create failed");

	}

	@Override
	@Transactional
	public void update(Reply reply) throws Exception {
		int cnt = replyMapper.update(reply);
		if (cnt != 1)
			throw new RuntimeException("reply update failed");
	}

	@Override
	@Transactional
	public void delete(int replyNo) throws Exception {
		int cnt = replyMapper.delete(replyNo);
		if (cnt != 1)
			throw new RuntimeException("reply delete failed");

	}

	@Override
	public List<Reply> listByBoardNo(int boardNo) throws Exception {
		return replyMapper.listByBoardNo(boardNo);
	}

	@Override
	public Reply read(int replyNo) throws Exception {
		return replyMapper.read(replyNo);
	}

}
