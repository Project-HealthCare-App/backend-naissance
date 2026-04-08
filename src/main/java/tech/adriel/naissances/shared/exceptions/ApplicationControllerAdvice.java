package tech.adriel.naissances.shared.exceptions;


import jakarta.persistence.EntityNotFoundException;
import lombok.extern.slf4j.Slf4j;
import org.springframework.dao.DataIntegrityViolationException;
import org.springframework.http.HttpStatus;
import org.springframework.web.bind.annotation.ControllerAdvice;
import org.springframework.web.bind.annotation.ExceptionHandler;
import org.springframework.web.bind.annotation.ResponseBody;
import org.springframework.web.bind.annotation.ResponseStatus;

import java.time.LocalDateTime;

@Slf4j
@ControllerAdvice
public class ApplicationControllerAdvice {

    @ResponseStatus(value = HttpStatus.NOT_FOUND)
    @ExceptionHandler(EntityNotFoundException.class)
    public @ResponseBody ErrorEntity entityNotFoundExceptionHandler(EntityNotFoundException exception){
        log.error("erreur {}", exception.getMessage(), exception);
        return new ErrorEntity(
                LocalDateTime.now(),
                HttpStatus.NOT_FOUND.value(),
                null,
                exception.getMessage()
        );
    }

    @ResponseStatus(HttpStatus.BAD_REQUEST)
    @ExceptionHandler(RuntimeException.class)
    public @ResponseBody ErrorEntity runtimeExceptionHandler(RuntimeException exception){
        log.error("erreur {}", exception.getMessage(), exception);
        return new ErrorEntity(
                LocalDateTime.now(),
                HttpStatus.BAD_REQUEST.value(),
                null,
                exception.getMessage()
        );
    }

    @ResponseStatus(HttpStatus.BAD_REQUEST)
    @ExceptionHandler(DataIntegrityViolationException.class)
    public @ResponseBody ErrorEntity dataIntegrityViolationExceptionHandler(DataIntegrityViolationException exception){
        log.error("erreur {}", exception.getMessage(), exception);
        return new ErrorEntity(
                LocalDateTime.now(),
                HttpStatus.BAD_REQUEST.value(),
                null,
                "Une donnée que vous saisie est invalide"
        );
    }
}
