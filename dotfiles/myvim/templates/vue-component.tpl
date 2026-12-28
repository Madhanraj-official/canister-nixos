<!-- Vue Component Setup SFC -->
<script setup lang="ts">
import { ref } from 'vue';

const count = ref(0);
// {{*cursor*}}
</script>

<template>
  <button @click="count++">{{ count }}</button>
</template>
{{*end*}}