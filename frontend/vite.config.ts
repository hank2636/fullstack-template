import { defineConfig } from 'vite'
import react from '@vitejs/plugin-react'

export default defineConfig({
  plugins: [react()],
  server: {
    host: '172.16.1.114',
    port: 2222,
    allowedHosts: [
      '172.16.1.114',
      'localhost'
    ]
  }
})
