package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}};

import org.springframework.web.bind.annotation.*;
import org.springframework.http.ResponseEntity;

@RestController
@RequestMapping("/api/v1/{{*file_name*}}")
public class {{*camel_case_file*}}Controller {

    // {{*cursor*}}
    @GetMapping("/health")
    public ResponseEntity<String> getHealth() {
        return ResponseEntity.ok("OK");
    }
}
{{*end*}}