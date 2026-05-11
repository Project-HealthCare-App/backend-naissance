package tech.adriel.naissances.profiles;


import org.springframework.data.jpa.repository.JpaRepository;

import java.util.Optional;
import java.util.Set;

public interface ProfilesRepository extends JpaRepository<Profile, Integer> {

    Optional<Profile> findByEmail(String email);


}
