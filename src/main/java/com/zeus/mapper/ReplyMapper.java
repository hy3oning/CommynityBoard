package com.zeus.mapper;

import java.util.List;

import com.zeus.domain.Reply;

public interface ReplyMapper {

	int create(Reply reply) throws Exception;

	int update(Reply reply) throws Exception;

	int delete(int replyNo) throws Exception;

	List<Reply> listByBoardNo(int boardNo) throws Exception;

	Reply read(int replyNo) throws Exception;
}
