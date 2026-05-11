package tech.adriel.naissances.shared.services;

import lombok.AllArgsConstructor;
import org.springframework.stereotype.Component;
import tech.adriel.naissances.shared.entities.Company;
import tech.adriel.naissances.shared.repositories.CompaniesRepository;

import java.util.Optional;

@AllArgsConstructor
@Component
public class CompaniesService {

    private CompaniesRepository companiesRepository;

    public Company createIfNotExist(Company company) {
        Optional<Company> optionalCompany = this.companiesRepository.findByName(company.getName());
        if(optionalCompany.isEmpty()) {
            company = this.companiesRepository.save(company);
        } else {
            company = optionalCompany.get();
        }
        return company;
    }
}
