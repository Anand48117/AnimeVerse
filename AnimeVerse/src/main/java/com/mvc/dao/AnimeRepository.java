
package com.mvc.dao;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.mvc.model.Anime;

@Repository
public interface AnimeRepository extends JpaRepository<Anime, Long> {

}
