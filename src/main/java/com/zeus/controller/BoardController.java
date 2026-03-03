package com.zeus.controller;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;

import com.zeus.domain.Board;
import com.zeus.service.BoardService;
import com.zeus.service.ReplyService;

@Controller
@RequestMapping("/board")
public class BoardController {
	@Autowired
	private BoardService boardService;
	@Autowired
	private ReplyService replyService;

	@GetMapping("/list")
	public String list(Model model) throws Exception {
		model.addAttribute("list", boardService.list());
		return "board/list";
	}

	@GetMapping("/register")
	public String registerForm(Model model) {
		model.addAttribute("board", new Board());
		return "board/register";
	}

	@PostMapping("/register")
	public String register(Board board, RedirectAttributes rttr) throws Exception {
		boardService.create(board);
		rttr.addFlashAttribute("msg", "SUCCESS");
		return "redirect:/board/read?boardNo=" + board.getBoardNo();
	}

	@GetMapping("/read")
	public String read(int boardNo, Model model) throws Exception {
		model.addAttribute("board", boardService.read(boardNo));
		model.addAttribute("replyList", replyService.listByBoardNo(boardNo));
		return "board/read";
	}

	@GetMapping("/modify")
	public String modifyForm(int boardNo, Model model) throws Exception {
		model.addAttribute("board", boardService.read(boardNo));
		return "board/modify";
	}

	@PostMapping("/modify")
	public String modify(Board board, RedirectAttributes rttr) throws Exception {
		boardService.update(board);
		rttr.addFlashAttribute("msg", "SUCCESS");
		return "redirect:/board/read?boardNo=" + board.getBoardNo();
	}

	@PostMapping("/remove")
	public String remove(int boardNo, RedirectAttributes rttr) throws Exception {
		boardService.delete(boardNo);
		rttr.addFlashAttribute("msg", "SUCCESS");
		return "redirect:/board/list";
	}
}
