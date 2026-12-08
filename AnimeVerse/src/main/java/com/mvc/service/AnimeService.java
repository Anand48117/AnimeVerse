
package com.mvc.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.mvc.dao.AnimeRepository;
import com.mvc.model.Anime;

@Service
public class AnimeService {

    private AnimeRepository repository;

    public AnimeService(AnimeRepository repository) {
        super();
        this.repository = repository;
    }

    // Save Anime
    public Anime saveAnime(Anime anime) {
        return repository.save(anime);
    }

    // Get All Anime
    public List<Anime> getAllAnime() {
        return repository.findAll();
    }

    // Search Anime By ID
    public Anime searchAnime(Long id) {
        return repository.findById(id).orElse(null);
    }

    // Delete Anime
    public void deleteAnime(Long id) {
        repository.deleteById(id);
    }

}
