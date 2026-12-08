package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.Anime;
import com.mvc.service.AnimeService;

@Controller
public class AnimeController {

	private AnimeService service;

	public AnimeController(AnimeService service) {
		super();
		this.service = service;
	}

	// Save Anime
	@RequestMapping("/save")
	public ModelAndView saveAnime(@ModelAttribute Anime anime) {

		Anime obj = service.saveAnime(anime);

		ModelAndView mv = new ModelAndView("addanime");

		if (obj != null) {
			mv.addObject("status", "Anime added successfully.......");
		} else {
			mv.addObject("status", "Error in adding anime.......");
		}

		return mv;
	}

	// Find All Anime
	@RequestMapping("/findAll")
	public ModelAndView getAllAnime() {

		List<Anime> animeList = service.getAllAnime();

		ModelAndView mv = new ModelAndView("viewanime");
		mv.addObject("animeList", animeList);

		return mv;
	}

	// Search Anime By ID
	@RequestMapping("/findById")
	public ModelAndView searchAnime(@RequestParam Long id) {

		Anime anime = service.searchAnime(id);

		ModelAndView mv;

		if (anime != null) {
			mv = new ModelAndView("animedetails");
			mv.addObject("anime", anime);
		} else {
			mv = new ModelAndView("search");
			mv.addObject("status", "Anime not found.......");
		}

		return mv;
	}

	// Open Edit Anime Page
	@RequestMapping(value = "/editAnime", method = RequestMethod.GET)
	public ModelAndView showEditAnimeForm(@RequestParam Long id) {

		Anime anime = service.searchAnime(id);

		ModelAndView mv = new ModelAndView("editanime");
		mv.addObject("anime", anime);

		return mv;
	}

	// Update Anime
	@RequestMapping(value = "/updateAnime", method = RequestMethod.POST)
	public ModelAndView updateAnime(@ModelAttribute Anime anime) {

		service.saveAnime(anime);

		return new ModelAndView("redirect:/findAll");
	}

	// Delete Anime
	@RequestMapping("/delete")
	public ModelAndView deleteAnime(@RequestParam Long id) {

		service.deleteAnime(id);

		return new ModelAndView("redirect:/findAll");
	}

	// View Anime Details
	@RequestMapping("/viewAnime")
	public ModelAndView viewAnime(@RequestParam Long id) {

		Anime anime = service.searchAnime(id);

		ModelAndView mv = new ModelAndView("animedetails");
		mv.addObject("anime", anime);

		return mv;
	}
}