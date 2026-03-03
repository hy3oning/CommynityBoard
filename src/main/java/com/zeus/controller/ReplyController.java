package com.zeus.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.zeus.domain.Reply;
import com.zeus.service.ReplyService;

@Controller
@RequestMapping("/reply")
public class ReplyController {

	@Autowired
	private ReplyService replyService;

	@PostMapping("/create")
	public String create(Reply reply, RedirectAttributes rttr) throws Exception {
		replyService.create(reply);
		rttr.addFlashAttribute("msg", "댓글 등록 완료");
		return "redirect:/board/read?boardNo=" + reply.getBoardNo();
	}

	@PostMapping("/delete")
	public String delete(int replyNo, int boardNo, RedirectAttributes rttr) throws Exception {
		replyService.delete(replyNo);
		rttr.addFlashAttribute("msg", "댓글 삭제 완료");
		return "redirect:/board/read?boardNo=" + boardNo;
	}

	@PostMapping("/modify")
	public String modify(Reply reply, RedirectAttributes rttr) throws Exception {
		replyService.update(reply);
		rttr.addFlashAttribute("msg", "댓글 수정 완료");
		return "redirect:/board/read?boardNo=" + reply.getBoardNo();
	}
}