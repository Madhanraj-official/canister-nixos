// Pinia Store Template
import { defineStore } from 'pinia';

export const use{{*camel_case_file*}}Store = defineStore('{{*camel_case_file*}}', {
  state: () => ({
    count: 0,
  }),
  actions: {
    increment() {
      // {{*cursor*}}
      this.count++;
    },
  },
});
{{*end*}}