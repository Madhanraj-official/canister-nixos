import { Controller, Get } from '@nestjs/common';

@Controller('{{*file_name*}}')
export class {{*camel_case_file*}}Controller {
    // {{*cursor*}}
    @Get()
    findAll() {
        return [];
    }
}
{{*end*}}