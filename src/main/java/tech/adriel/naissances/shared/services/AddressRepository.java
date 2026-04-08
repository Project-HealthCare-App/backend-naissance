package tech.adriel.naissances.shared.services;

import org.springframework.data.jpa.repository.JpaRepository;
import tech.adriel.naissances.shared.entities.Address;

public interface AddressRepository extends JpaRepository<Address, Integer> {
}
