package tech.adriel.naissances.security.activations;


import jakarta.persistence.*;
import lombok.*;
import tech.adriel.naissances.profiles.Profile;

import java.time.LocalDateTime;
import java.util.List;

@Builder
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "activations")
public class Activation {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    private String code;

    @Transient
    private int userCode;
    private Boolean active;
    private LocalDateTime creation;
    private LocalDateTime desactivation;

    @ManyToOne(cascade = {CascadeType.MERGE, CascadeType.DETACH})
    @JoinColumn(name = "profiles_id")
    private Profile profile;
}
