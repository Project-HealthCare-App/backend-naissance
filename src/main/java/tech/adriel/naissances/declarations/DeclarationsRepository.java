package tech.adriel.naissances.declarations;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;

import java.util.List;

public interface DeclarationsRepository extends JpaRepository<Declaration, Integer> {
    @Query("from Declaration d join Profile fp on d.firstParent.id = fp.id where fp.email = ?1")
    List<Declaration> findCurrentUserDeclarations(String email);
}
