package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}};

import org.springframework.stereotype.Service;

@Service
public class {{*camel_case_file*}}Service {
    // {{*cursor*}}
}
{{*end*}}