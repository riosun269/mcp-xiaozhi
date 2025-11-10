import express from 'express';
import cors from 'cors';

const app = express();
const port = process.env.PORT || 3000;

// Basic middleware
app.use(cors());
app.use(express.json());

// Simple health check
app.get('/health', (req, res) => {
  res.json({
    status: 'healthy',
    message: 'Minimal server is running',
    timestamp: new Date().toISOString(),
    environment: process.env.NODE_ENV || 'development'
  });
});

// Test endpoint
app.get('/test', (req, res) => {
  res.json({
    status: 'ok',
    message: 'Minimal server is running',
    timestamp: new Date().toISOString()
  });
});

// Root endpoint
app.get('/', (req, res) => {
  res.json({
    message: 'MCPHub Minimal Server',
    status: 'running',
    timestamp: new Date().toISOString()
  });
});

// Start server
app.listen(port, () => {
  console.log(`Minimal server running on port ${port}`);
  console.log(`Environment: ${process.env.NODE_ENV || 'development'}`);
  console.log(`Health check: http://localhost:${port}/health`);
});

export default app;
// Force deployment Thu Sep 18 19:59:49 +07 2025
// Railway deployment test Fri Sep 19 10:34:57 +07 2025
// Railway deployment test Fri Sep 19 10:39:25 +07 2025
// Railway deployment test Fri Sep 19 10:42:27 +07 2025
// Railway snapshot fix Fri Sep 19 15:57:05 +07 2025
// Railway deployment test Fri Sep 19 15:59:52 +07 2025
// Railway redeploy Sun Oct 5 2025
