package {{*lua:vim.fn.expand("%:h"):gsub("/", ".")*}};

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

@Repository
public interface {{*camel_case_file*}}Repository extends JpaRepository<{{*entity_type*}}, Long> {
    // {{*cursor*}}
}
{{*end*}}