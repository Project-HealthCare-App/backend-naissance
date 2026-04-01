package tech.adriel.naissances.profiles;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;


/**
 Controlleur pour gérer les opérations sur les profiles

 */
@AllArgsConstructor
@Slf4j
@RestController
@RequestMapping("profiles")

public class ProfilesController {

    private final ProfilesService profilesService;

    @PostMapping
    public void create(@RequestBody Profile profile) {
        log.info("Création du compte {} ", profile.getEmail());
        this.profilesService.create(profile);
    }

}
