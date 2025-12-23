const { spawn, exec } = require('child_process');
const path = require('path');
const fs = require('fs');

console.log('🔧 MoneyVault Complete Setup Script');
console.log('=====================================');
console.log('This script will:');
console.log('1. Check prerequisites (Node.js, MySQL)');
console.log('2. Install backend dependencies');
console.log('3. Setup MySQL database');
console.log('4. Test the configuration');
console.log('');

// Function to run command and return promise
function runCommand(command, cwd = __dirname) {
  return new Promise((resolve, reject) => {
    console.log(`📋 Running: ${command}`);
    exec(command, { cwd }, (error, stdout, stderr) => {
      if (error) {
        console.error(`❌ Error: ${error.message}`);
        reject(error);
        return;
      }
      if (stderr && !stderr.includes('npm WARN')) {
        console.log(`⚠️ Warning: ${stderr}`);
      }
      if (stdout) {
        console.log(stdout);
      }
      resolve(stdout);
    });
  });
}

async function setupApplication() {
  try {
    // Step 1: Check prerequisites
    console.log('Step 1: Checking prerequisites...');
    
    try {
      await runCommand('node --version');
      console.log('✅ Node.js is installed');
    } catch (error) {
      console.error('❌ Node.js is not installed. Please install Node.js from https://nodejs.org/');
      process.exit(1);
    }

    try {
      await runCommand('mysql --version');
      console.log('✅ MySQL is available');
    } catch (error) {
      console.log('⚠️ MySQL command not found in PATH. Make sure MySQL is installed and running.');
    }

    // Step 2: Install backend dependencies
    console.log('\nStep 2: Installing backend dependencies...');
    await runCommand('npm install', path.join(__dirname, 'backend'));
    console.log('✅ Backend dependencies installed');

    // Step 3: Setup database
    console.log('\nStep 3: Setting up database...');
    try {
      await runCommand('node setup-database.js', path.join(__dirname, 'backend'));
      console.log('✅ Database setup completed');
    } catch (error) {
      console.log('⚠️ Database setup failed. You may need to set it up manually.');
      console.log('   1. Start MySQL server');
      console.log('   2. Update backend/.env with correct MySQL password');
      console.log('   3. Run: cd backend && node setup-database.js');
    }

    // Step 4: Test backend
    console.log('\nStep 4: Testing backend configuration...');
    try {
      await runCommand('node check-database.js', path.join(__dirname, 'backend'));
      console.log('✅ Backend configuration is valid');
    } catch (error) {
      console.log('⚠️ Backend test failed. Please check your database configuration.');
    }

    console.log('\n🎉 Setup completed!');
    console.log('');
    console.log('Next steps:');
    console.log('1. Make sure MySQL server is running');
    console.log('2. Start the application: node start-all.js');
    console.log('3. Open http://localhost:8080 in your browser');
    console.log('');
    console.log('If you encounter issues:');
    console.log('- Check backend/.env file for correct MySQL credentials');
    console.log('- Ensure MySQL service is running');
    console.log('- Check console output for specific error messages');

  } catch (error) {
    console.error('❌ Setup failed:', error.message);
    process.exit(1);
  }
}

setupApplication();
