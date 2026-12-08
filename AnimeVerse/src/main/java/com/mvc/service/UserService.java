
package com.mvc.service;

import java.util.List;
import java.util.Optional;

import org.springframework.stereotype.Service;

import com.mvc.dao.UserRepository;
import com.mvc.model.User;

@Service
public class UserService {

    private UserRepository repository;

    public UserService(UserRepository repository) {
        super();
        this.repository = repository;
    }

    // Register User
    public User registerUser(User user) {

        Optional<User> existingUser =
                repository.findByEmail(user.getEmail());

        if (existingUser.isPresent()) {
            return null;
        }

        user.setRole("USER");

        return repository.save(user);
    }

    // Login User
    public User loginUser(String email, String password) {

        Optional<User> existingUser =
                repository.findByEmail(email);

        if (existingUser.isPresent()) {

            User user = existingUser.get();

            if (user.getPassword().equals(password)) {
                return user;
            }
        }

        return null;
    }

    // Get All Users
    public List<User> getAllUsers() {
        return repository.findAll();
    }

    // Search User By ID
    public User searchUser(Long id) {
        return repository.findById(id).orElse(null);
    }

    // Delete User
    public void deleteUser(Long id) {
        repository.deleteById(id);
    }

}
