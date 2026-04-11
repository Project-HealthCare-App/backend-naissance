package tech.adriel.naissances.profiles;

import jakarta.persistence.*;
import lombok.*;

import java.util.List;

@Builder
@Getter
@Setter
@AllArgsConstructor
@NoArgsConstructor
@Entity
@Table(name = "roles")
public class Role {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Integer id;
    private String name;
    private String descriptions;

    @ManyToMany
            @JoinTable(
                    name = "roles_permissions",
                    joinColumns = @JoinColumn(name = "roles_id"),
                    inverseJoinColumns = @JoinColumn(name = "permissions_id")
            )
    private List<Permission> permissions;
}
