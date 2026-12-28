// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : TYPESCRIPT INTERFACE Template
// ---------------------------------------------------------

import * as fs from 'fs';
import * as path from 'path';

export type ID = number;
export interface User { id: ID; name: string; }
export enum Status { Active, Inactive }

// {{*cursor*}}
{{*end*}}