package com.zeus.service;

import java.util.List;

import com.zeus.domain.Reply;

public interface ReplyService {
	void create(Reply reply) throws Exception;

	void update(Reply reply) throws Exception;

	void delete(int replyNo) throws Exception;

	List<Reply> listByBoardNo(int boardNo) throws Exception;

	Reply read(int replyNo) throws Exception;
}
