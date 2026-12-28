import { Injectable } from '@angular/core';
import { CanActivate } from '@angular/router';

@Injectable({
  providedIn: 'root'
})
export class {{*camel_case_file*}}Guard implements CanActivate {
  canActivate(): boolean {
    // {{*cursor*}}
    return true;
  }
}
{{*end*}}