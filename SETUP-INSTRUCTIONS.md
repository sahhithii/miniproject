# MoneyVault Setup Instructions

## Prerequisites

Before setting up MoneyVault, you need to install:

### 1. Node.js (Required)
- **Download**: https://nodejs.org/
- **Version**: 14.0 or higher (LTS recommended)
- **Installation**: Download and run the installer
- **Verify**: Open command prompt and run `node --version`

### 2. MySQL Server (Required)
- **Download**: https://dev.mysql.com/downloads/mysql/
- **Version**: 8.0 or higher
- **Installation**: 
  - Download MySQL Community Server
  - During installation, set a root password (remember this!)
  - Choose "Use Strong Password Encryption"
  - Start MySQL as a Windows Service
- **Verify**: Open command prompt and run `mysql --version`

## Quick Setup (Recommended)

### Option 1: Automated Setup
1. **Run the setup script**:
   ```bash
   quick-setup.bat
   ```
   This will check prerequisites and set up everything automatically.

### Option 2: Manual Setup
If the automated setup doesn't work, follow these steps:

#### Step 1: Install Dependencies
```bash
cd backend
npm install
```

#### Step 2: Configure Database
1. **Update database password**:
   - Open `backend/.env` file
   - Change `DB_PASSWORD=password@123` to your MySQL root password

2. **Create database manually**:
   - Open MySQL Workbench or command line
   - Run the script in `manual-db-setup.sql`
   
   OR
   
   - Connect to MySQL: `mysql -u root -p`
   - Run: `source database/schema.sql`

#### Step 3: Test Database Setup
```bash
cd backend
node setup-database.js
```

#### Step 4: Start the Application
```bash
# Start both servers
node start-all.js

# OR start separately:
# Backend (in one terminal):
cd backend
npm start

# Frontend (in another terminal):
node serve-frontend.js
```

## Application URLs

Once running, access the application at:
- **Frontend**: http://localhost:8080
- **Backend API**: http://localhost:3001
- **Health Check**: http://localhost:3001/health

## Configuration

### Database Configuration (`backend/.env`)
```env
DB_HOST=localhost
DB_PORT=3306
DB_USER=root
DB_PASSWORD=your_mysql_password_here
DB_NAME=moneyvault_finance
```

### Server Configuration
- **Backend Port**: 3001
- **Frontend Port**: 8080
- **Environment**: development

## Troubleshooting

### Common Issues

1. **"Node is not recognized"**
   - Install Node.js from https://nodejs.org/
   - Restart command prompt after installation

2. **"MySQL is not recognized"**
   - Install MySQL from https://dev.mysql.com/downloads/mysql/
   - Add MySQL to system PATH or use MySQL Workbench

3. **Database connection failed**
   - Check if MySQL service is running
   - Verify password in `backend/.env` file
   - Ensure database exists

4. **Port already in use**
   - Change PORT in `backend/.env` file
   - Kill existing processes on ports 3001/8080

5. **CORS errors**
   - Ensure frontend is served from http://localhost:8080
   - Check FRONTEND_URL in `backend/.env`

### Manual Database Setup

If automated database setup fails:

1. **Using MySQL Workbench**:
   - Open MySQL Workbench
   - Connect to your MySQL server
   - Open and execute `manual-db-setup.sql`

2. **Using Command Line**:
   ```bash
   mysql -u root -p
   source manual-db-setup.sql
   ```

## Features

MoneyVault includes:
- 👤 User authentication and profiles
- 💰 Account management
- 📊 Transaction tracking
- 📈 Budget management
- 💳 Bill tracking
- 🏦 EMI management
- 📱 Responsive web interface

## API Endpoints

The backend provides RESTful APIs for:
- `/api/auth/*` - Authentication
- `/api/accounts/*` - Account management
- `/api/transactions/*` - Transaction management
- `/api/budgets/*` - Budget management
- `/api/bills/*` - Bill management
- `/api/emis/*` - EMI management
- `/api/dashboard/*` - Dashboard data

## Support

If you encounter issues:
1. Check this troubleshooting guide
2. Verify all prerequisites are installed
3. Check console output for specific error messages
4. Ensure MySQL service is running
