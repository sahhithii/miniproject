const { spawn } = require('child_process');
const path = require('path');

console.log('🚀 Starting MoneyVault Application...');
console.log('📋 Make sure MySQL server is running and database is set up!');
console.log('');

// Use full path to Node.js executable
const nodePath = 'C:\\Program Files\\nodejs\\node.exe';

// Start backend server
console.log('📡 Starting backend server on port 3001...');
const backend = spawn(nodePath, ['server.js'], {
  cwd: path.join(__dirname, 'backend'),
  stdio: 'inherit'
});

// Wait a moment before starting frontend
setTimeout(() => {
  // Start frontend server
  console.log('🌐 Starting frontend server on port 8080...');
  const frontend = spawn(nodePath, ['serve-frontend.js'], {
    cwd: __dirname,
    stdio: 'inherit'
  });

  frontend.on('close', (code) => {
    console.log(`Frontend server exited with code ${code}`);
  });
}, 2000);

// Handle process termination
process.on('SIGINT', () => {
  console.log('\n🛑 Shutting down servers...');
  backend.kill();
  process.exit(0);
});

backend.on('close', (code) => {
  console.log(`Backend server exited with code ${code}`);
});

console.log('');
console.log('📱 Once servers are running:');
console.log('   Frontend: http://localhost:8080');
console.log('   Backend API: http://localhost:3001');
console.log('   Health Check: http://localhost:3001/health');
console.log('');
console.log('Press Ctrl+C to stop all servers');
console.log('');
