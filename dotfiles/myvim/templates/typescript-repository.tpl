// ---------------------------------------------------------
// File        : {{*file_name*}}
// Author      : {{*author*}}
// Email       : {{*email*}}
// Date        : {{*date*}}
// Description : TYPESCRIPT REPOSITORY Template
// ---------------------------------------------------------

import * as fs from 'fs';
import * as path from 'path';

export function add(a: number, b: number): number { return a + b; }
export async function fetchAsync(): Promise<string> { return 'data'; }

export type ID = number;
export interface User { id: ID; name: string; }
export enum Status { Active, Inactive }

// {{*cursor*}}
{{*end*}}