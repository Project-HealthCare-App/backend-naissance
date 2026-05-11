package tech.adriel.naissances.declarations;

import lombok.AllArgsConstructor;
import org.springframework.http.MediaType;
import org.springframework.web.bind.annotation.*;

import java.util.List;
import java.util.Map;

@AllArgsConstructor
@RestController
@RequestMapping("declarations")

public class DeclarationsController {

    private DeclarationsService declarationsService;

    @GetMapping(produces = MediaType.APPLICATION_JSON_VALUE)
    public List<DeclarationDTO> search() {
        return this.declarationsService.search();
    }

    @PostMapping(consumes = MediaType.APPLICATION_JSON_VALUE)
    public void create(@RequestBody Declaration declaration) {
        this.declarationsService.create(declaration);
    }

    @PatchMapping( path = "{id}/status", consumes = MediaType.APPLICATION_JSON_VALUE)
    public void updateStatus(@PathVariable int id, @RequestBody Map<String, String> params) {
        this.declarationsService.updateStatus(id, params);
    }
}
