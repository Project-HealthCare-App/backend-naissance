package tech.adriel.naissances.shared.services;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Component;
import tech.adriel.naissances.shared.entities.Address;

@AllArgsConstructor
@Component
public class AddressesService {
    private final AddressRepository addressRepository;

    public Address create(Address address) {
        return this.addressRepository.save(address);
    }
}
