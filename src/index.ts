import 'reflect-metadata';

// Always use full server for Railway deployment
console.log('🚀 Starting MCPHub full server with API endpoints');
const AppServer = (await import('./server.js')).default;
const appServer = new AppServer();

async function boot() {
  try {
    await appServer.initialize();
    appServer.start();
  } catch (error) {
    console.error('Failed to start application:', error);
    process.exit(1);
  }
}

boot();
