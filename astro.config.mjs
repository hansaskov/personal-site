import { defineConfig } from "astro/config";
import tailwindcss from "@tailwindcss/vite";
import { postBuildMedia } from "./scripts/post-build-integration.mjs";

export default defineConfig({
  site: "https://hans.askov.dk",
  output: "static",
  integrations: [postBuildMedia()],
  i18n: {
    locales: ["en", "da"],
    defaultLocale: "en",
    routing: "manual",
  },
  build: {
    inlineStylesheets: "never",
  },
  vite: {
    plugins: [tailwindcss()],
    build: {
      // Inline fonts into the CSS as data URIs so text never reflows on navigation.
      assetsInlineLimit: (file) => (file.endsWith(".woff2") ? true : undefined),
    },
    preview: {
      allowedHosts: ["hans.askov.dk"],
    },
  },

  image: {
    service: {
      config: {
        webp: { effort: import.meta.env.PROD ? 6 : 0 },
        avif: { effort: import.meta.env.PROD ? 9 : 0 },
      },
    },
  },
});
