package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.User;
import com.mvc.service.UserService;

import jakarta.servlet.http.HttpSession;

@Controller
public class UserController {

	private UserService service;

	public UserController(UserService service) {
		super();
		this.service = service;
	}

	// Open Registration Page
	@RequestMapping(value = "/register", method = RequestMethod.GET)
	public ModelAndView registerPage() {
		return new ModelAndView("register");
	}

	// Register User
	@RequestMapping(value = "/register", method = RequestMethod.POST)
	public ModelAndView registerUser(@RequestParam String name, @RequestParam String email,
			@RequestParam String password) {

		User user = new User();

		user.setName(name);
		user.setEmail(email);
		user.setPassword(password);

		User obj = service.registerUser(user);

		ModelAndView mv = new ModelAndView("register");

		if (obj != null) {
			mv.addObject("status", "Registration successful. Please login.");
		} else {
			mv.addObject("status", "Email already registered.");
		}

		return mv;
	}

	// Open Login Page
	@RequestMapping(value = "/login", method = RequestMethod.GET)
	public ModelAndView loginPage() {
		return new ModelAndView("login");
	}

	// Login User and Admin
	@RequestMapping(value = "/login", method = RequestMethod.POST)
	public ModelAndView loginUser(@RequestParam String email, @RequestParam String password, HttpSession session) {

		User user = service.loginUser(email, password);

		if (user != null) {

			session.setAttribute("loggedInUser", user);

			if ("ADMIN".equals(user.getRole())) {
				return new ModelAndView("redirect:/adminDashboard");
			} else {
				return new ModelAndView("redirect:/userDashboard");
			}
		}

		ModelAndView mv = new ModelAndView("login");
		mv.addObject("status", "Invalid email or password.");

		return mv;
	}

	// Admin Dashboard
	@RequestMapping("/adminDashboard")
	public ModelAndView adminDashboard(HttpSession session) {

		User user = (User) session.getAttribute("loggedInUser");

		if (user == null || !"ADMIN".equals(user.getRole())) {
			return new ModelAndView("redirect:/login");
		}

		return new ModelAndView("adminDashboard");
	}

	// User Dashboard
	@RequestMapping("/userDashboard")
	public ModelAndView userDashboard(HttpSession session) {

		User user = (User) session.getAttribute("loggedInUser");

		if (user == null || !"USER".equals(user.getRole())) {
			return new ModelAndView("redirect:/login");
		}

		return new ModelAndView("userDashboard");
	}

	// View All Users (Admin Only)
	@RequestMapping("/viewUsers")
	public ModelAndView viewUsers(HttpSession session) {

		User loggedInUser = (User) session.getAttribute("loggedInUser");

		if (loggedInUser == null || !"ADMIN".equals(loggedInUser.getRole())) {
			return new ModelAndView("redirect:/login");
		}

		List<User> userList = service.getAllUsers();

		ModelAndView mv = new ModelAndView("viewusers");
		mv.addObject("userList", userList);

		return mv;
	}

	// Logout
	@RequestMapping("/logout")
	public ModelAndView logout(HttpSession session) {

		session.invalidate();

		return new ModelAndView("redirect:/login");
	}
}