import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

// https://vitejs.dev/config/
export default defineConfig({
  plugins: [react()],
  server: {
    host: true, // Exposes the dev server to the local network
    port: 3000  // Optional: You can set the port here, default is 5173
  },
  base: '/', // e.g., '/my-app/'

})
