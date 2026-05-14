// https://nuxt.com/docs/api/configuration/nuxt-config
import { dirname, resolve } from 'node:path';
import { fileURLToPath } from 'node:url';

const currentDir = dirname(fileURLToPath(import.meta.url));

export default defineNuxtConfig({
  compatibilityDate: '2025-07-15',
  devtools: { enabled: true },
  nitro: {
    output: {
      dir: resolve(currentDir, '../../dist/apps/client-shell'),
    },
  },
});
