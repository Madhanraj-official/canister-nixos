// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : TYPESCRIPT MODULE Template
// ---------------------------------------------------------

import * as fs from 'fs';
import * as path from 'path';

export type ID = number;
export interface User { id: ID; name: string; }
export enum Status { Active, Inactive }

export class {{*class_name*}} {
  constructor() {
    // {{*cursor*}}
  }
}

// {{*cursor*}}
{{*end*}}