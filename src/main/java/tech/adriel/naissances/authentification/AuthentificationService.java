package tech.adriel.naissances.authentification;

import lombok.AllArgsConstructor;
import lombok.extern.slf4j.Slf4j;
import org.springframework.security.crypto.bcrypt.BCryptPasswordEncoder;
import org.springframework.stereotype.Service;
import tech.adriel.naissances.profiles.Profile;
import tech.adriel.naissances.profiles.ProfileDTO;
import tech.adriel.naissances.profiles.ProfileMapper;
import tech.adriel.naissances.profiles.ProfilesRepository;
import tech.adriel.naissances.shared.services.ValidationsService;

@Slf4j
@AllArgsConstructor
@Service
public class AuthentificationService {
    private ProfileMapper profileMapping;
    private final ProfilesRepository profilesRepository;
    private final ValidationsService validationsService;

    private final BCryptPasswordEncoder passwordEncoder;

    public void  create(ProfileDTO profileDTO) {
        log.info("Nouveau compte avec l'email {}", profileDTO.email());

        Profile profile = this.profileMapping.dtoToEntity(profileDTO);

        // Mote de passe encodé
        String userPassword = profileDTO.password();
        String encodedPassword = this.passwordEncoder.encode(userPassword);
        profile.setPassword(encodedPassword);

        this.validationsService.validateEmail(profile.getEmail());
        this.validationsService.validatePhone(profile.getPhone());
        this.profilesRepository.save(profile);
    }
}
