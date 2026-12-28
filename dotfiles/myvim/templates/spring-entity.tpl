package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}};

import jakarta.persistence.*;

@Entity
@Table(name = "{{*file_name*}}")
public class {{*camel_case_file*}}Entity {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;

    // {{*cursor*}}
}
{{*end*}}