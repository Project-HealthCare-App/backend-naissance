package tech.adriel.naissances.shared.services;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.api.extension.ExtendWith;
import org.mockito.InjectMocks;
import org.mockito.junit.jupiter.MockitoExtension;

import static org.junit.jupiter.api.Assertions.*;

@ExtendWith(MockitoExtension.class)
class ValidationsServiceTest {

    @InjectMocks
    ValidationsService validationsService;

    @Test
    void shouldTestThatEmailIsValid() {
        // (Arrange) Définir les variables
        String email = "test@email.com";

        // (Act) Effectuer le test
        this.validationsService.validateEmail(email);

        // (Assert) Afficher les résultats
    }


    @Test
    void validatePhone() {
        // (Arrange) Définir les variables
        String phone = "+33 (817) 587-26588888";

        // (Act) Effectuer le test
        this.validationsService.validatePhone(phone);

        // (Assert) Afficher les résultats
    }

    @Test
    void shouldThrowExceptionWhenEmailIsInValid() {
        // (Arrange) Définir les variables
        String email = null;

        // (Act) Effectuer le test
        RuntimeException exception = assertThrows(
                RuntimeException.class,
                () -> this.validationsService.validateEmail(email)
        );

        // (Act) Effectuer le test
        assertEquals(exception.getMessage(), "Le mail est requis");

        // (Assert) Afficher les résultats
    }

}