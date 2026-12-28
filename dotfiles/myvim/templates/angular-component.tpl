import { Component } from '@angular/core';

@Component({
  selector: 'app-{{*file_name*}}',
  templateUrl: './{{*file_name*}}.component.html',
  styleUrls: ['./{{*file_name*}}.component.css']
})
export class {{*camel_case_file*}}Component {
  // {{*cursor*}}
}
{{*end*}}