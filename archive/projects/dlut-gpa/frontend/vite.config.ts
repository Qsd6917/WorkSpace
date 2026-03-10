import { defineConfig } from 'vite';
import react from '@vitejs/plugin-react';
import { VitePWA } from 'vite-plugin-pwa';

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [
    react(),
    VitePWA({
      registerType: 'autoUpdate',
      manifest: {
        name: 'DLUT GPA 计算器',
        short_name: 'DLUT GPA',
        description: '专为大连理工大学学生设计的GPA计算与分析工具',
        theme_color: '#3b82f6',
        background_color: '#ffffff',
        display: 'standalone',
        icon: 'public/icon-192x192.png',
        icons: [
          {
            src: 'public/icon-192x192.png',
            sizes: '192x192',
            type: 'image/png',
          },
          {
            src: 'public/icon-512x512.png',
            sizes: '512x512',
            type: 'image/png',
          },
        ],
      },
    }),
  ],
  resolve: {
    alias: {
      '@': '/src',
      '@components': '/src/components',
      '@hooks': '/src/hooks',
      '@contexts': '/src/contexts',
      '@utils': '/src/utils',
      '@types': '/src/types',
      '@services': '/src/services',
      '@assets': '/src/assets',
      '@constants': '/src/constants',
    },
  },
  server: {
    port: 3000,
    open: true,
  },
  build: {
    outDir: 'dist',
    sourcemap: true,
    rollupOptions: {
      output: {
        manualChunks: {
          vendor: ['react', 'react-dom'],
          charts: ['recharts'],
          utils: ['lucide-react'],
        },
      },
    },
  },
  test: {
    globals: true,
    environment: 'jsdom',
    setupFiles: './tests/setup.ts',
  },
});