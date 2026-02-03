# MERN Stack Application - Azure Deployment Guide

## Table of Contents
1. [Prerequisites](#prerequisites)
2. [Project Setup](#project-setup)
3. [MongoDB Atlas Setup](#mongodb-atlas-setup)
4. [Azure Account Setup](#azure-account-setup)
5. [Local Testing](#local-testing)
6. [Deploying to Azure](#deploying-to-azure)
7. [Environment Configuration](#environment-configuration)
8. [Troubleshooting](#troubleshooting)

---

## Prerequisites

Before you begin, ensure you have the following installed:
- **Node.js** (version 18.x or higher) - [Download](https://nodejs.org/)
- **npm** (comes with Node.js)
- **Git** - [Download](https://git-scm.com/)
- **Azure CLI** - [Download](https://docs.microsoft.com/en-us/cli/azure/install-azure-cli)
- A **GitHub account** (optional, for CI/CD)

## Project Setup

### 1. Install Dependencies

The project is organized into two main directories:
- **server**: Node.js/Express backend
- **client**: React frontend

Install all dependencies:

```bash
npm run install-all
```

Or manually:

```bash
# Install server dependencies
cd server
npm install
cd ..

# Install client dependencies
cd client
npm install
cd ..
```

### 2. Understand the Project Structure

```
.
├── server/                 # Node.js/Express backend
│   ├── app.js             # Main application file
│   ├── package.json       # Backend dependencies
│   └── .env.example       # Environment variables template
├── client/                # React frontend
│   ├── src/
│   │   ├── App.js         # Main React component
│   │   ├── components/    # Reusable components
│   │   └── App.css        # Styling
│   ├── public/
│   │   └── index.html     # HTML template
│   └── package.json       # Frontend dependencies
├── package.json           # Root package.json
├── build.sh              # Build script (Linux/Mac)
├── build.bat             # Build script (Windows)
└── web.config            # Azure IIS configuration
```

---

## MongoDB Atlas Setup

### Step 1: Create MongoDB Atlas Account

1. Go to [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Click "Try Free" and sign up with your email
3. Create a new organization and project

### Step 2: Create a Cluster

1. Click "Create a Deployment"
2. Choose "M0 Sandbox" (free tier)
3. Select your preferred region (choose closest to your Azure region)
4. Click "Create Deployment"

### Step 3: Set Up Database User

1. In the left sidebar, click "Database Access"
2. Click "Add New Database User"
3. Create username: `mernuser` (or your choice)
4. Create password: Generate a strong password
5. Click "Add User"

### Step 4: Configure Network Access

1. Click "Network Access" in the left sidebar
2. Click "Add IP Address"
3. For development: Click "Allow Access from Anywhere" (0.0.0.0/0)
4. For production: Add your Azure Web App's IP address
5. Click "Confirm"

### Step 5: Get Connection String

1. Go to "Databases" and click "Connect"
2. Choose "Drivers"
3. Select Node.js and version 4.x
4. Copy the connection string

Example:
```
mongodb+srv://mernuser:password@cluster0.mongodb.net/mern-app?retryWrites=true&w=majority
```

Replace `password` with your actual password.

---

## Azure Account Setup

### Step 1: Create Azure Account

1. Go to [Azure Portal](https://portal.azure.com)
2. Sign up for a free account (includes $200 credits)
3. Complete the signup process

### Step 2: Create Resource Group

1. In Azure Portal, click "Create a resource"
2. Search for "Resource group"
3. Click "Create"
4. Name: `mern-resource-group`
5. Region: Select the same region as your MongoDB Atlas cluster
6. Click "Review + Create" > "Create"

### Step 3: Create Web App Service

1. In Azure Portal, click "Create a resource"
2. Search for "App Service"
3. Click "Web App"
4. Fill in the details:
   - **Resource Group**: Select `mern-resource-group`
   - **Name**: `mern-app-yourusername` (must be globally unique)
   - **Runtime stack**: Node 18
   - **Operating System**: Linux
   - **Region**: Same as your resource group
   - **App Service Plan**: Create new plan (Free tier for testing)
5. Click "Review + Create" > "Create"

### Step 4: Configure Application Settings

1. Go to your Web App in Azure Portal
2. Click "Configuration" in the left sidebar
3. Click "New application setting" and add:
   - **Name**: `MONGODB_URI`
   - **Value**: Your MongoDB Atlas connection string
   - Click "OK"
4. Click "Save"

---

## Local Testing

### Step 1: Build the Application

Run the build script appropriate for your system:

**Windows:**
```bash
build.bat
```

**Linux/Mac:**
```bash
bash build.sh
```

Or manually:
```bash
cd client
npm run build
cd ..
```

### Step 2: Set Environment Variables

Create a `.env` file in the `server` directory:

```bash
cd server
cp .env.example .env
```

Edit `server/.env`:
```
MONGODB_URI=mongodb+srv://mernuser:yourpassword@cluster0.mongodb.net/mern-app?retryWrites=true&w=majority
PORT=5000
NODE_ENV=development
```

### Step 3: Start the Server

```bash
cd server
npm start
```

The server will start on http://localhost:5000

### Step 4: Test the Application

- Open your browser and go to http://localhost:5000
- Test adding, editing, and deleting items
- Verify the MongoDB connection is working

---

## Deploying to Azure

### Option 1: Deploy Using Git (Recommended)

#### 1. Initialize Git Repository

```bash
git init
git add .
git commit -m "Initial MERN app setup"
```

#### 2. Get Azure Deployment Credentials

1. In Azure Portal, go to your Web App
2. Click "Deployment Center" in the left sidebar
3. Choose "Local Git"
4. Copy the Git clone URL
5. Under "Git credentials", generate new credentials

#### 3. Add Azure Remote

```bash
git remote add azure <your-git-clone-url>
```

#### 4. Deploy to Azure

```bash
git push azure main
```

(If your branch is `master`, use `master` instead of `main`)

#### 5. Monitor Deployment

1. In Azure Portal, go to "Deployment Center"
2. Check the deployment logs
3. Wait for deployment to complete

### Option 2: Deploy Using Azure CLI

```bash
# Login to Azure
az login

# Create deployment
az webapp deployment source config-local-git --resource-group mern-resource-group --name mern-app-yourusername

# Push to Azure
git push azure main
```

### Option 3: Deploy Using GitHub Actions (CI/CD)

#### 1. Push Code to GitHub

```bash
git remote add origin https://github.com/yourusername/mern-app.git
git branch -M main
git push -u origin main
```

#### 2. Configure GitHub Secrets

1. Go to your GitHub repository
2. Click "Settings" > "Secrets and variables" > "Actions"
3. Add `AZURE_WEBAPP_PUBLISH_PROFILE`:
   - In Azure Portal, go to your Web App
   - Click "Download publish profile"
   - Copy the entire contents
   - Add as a new secret in GitHub

#### 3. Run Workflow

The GitHub Actions workflow will automatically deploy on every push to main.

---

## Environment Configuration

### Production Environment Variables

In Azure Portal, add the following in "Configuration":

| Variable | Value | Example |
|----------|-------|---------|
| `MONGODB_URI` | MongoDB Atlas connection string | `mongodb+srv://user:pass@cluster.mongodb.net/db` |
| `PORT` | Server port | `5000` |
| `NODE_ENV` | Environment | `production` |

### Accessing Environment Variables

In `server/app.js`, environment variables are accessed using:
```javascript
const mongoURI = process.env.MONGODB_URI || 'mongodb://localhost:27017/mern-app';
const PORT = process.env.PORT || 5000;
```

---

## Troubleshooting

### Issue: Cannot connect to MongoDB

**Solution:**
1. Verify MongoDB Atlas connection string is correct
2. Check that your IP address is allowed in Network Access
3. Ensure username and password are correct
4. Test connection locally first

### Issue: Build fails with module not found

**Solution:**
```bash
# Clear cache and reinstall
rm -rf node_modules client/node_modules client/build
npm run install-all
npm run build
```

### Issue: React routes not working

**Solution:**
- The `web.config` file handles React routing on Azure
- Ensure the file is in the root directory
- Verify all static files are copied to `server/public`

### Issue: File uploads not working

**Solution:**
- Add CORS configuration in `server/app.js`
- Increase file size limits in Express middleware
- Check Azure App Service file upload limits

### Issue: App returns 404 errors

**Solution:**
1. Check that `server/public` directory exists
2. Verify React build files are copied
3. Check Azure App Service logs:
   - Go to "Log stream" in Azure Portal
   - Look for error messages

### Accessing Logs

View application logs:
```bash
az webapp log tail --resource-group mern-resource-group --name mern-app-yourusername
```

---

## Testing Your Deployment

Once deployed, test the following:

1. **Frontend Load**: Access your app URL from Azure
2. **API Endpoints**: Test CRUD operations
   ```bash
   curl https://your-app.azurewebsites.net/api/items
   ```
3. **Database Connection**: Add an item and verify it appears in MongoDB Atlas
4. **Error Handling**: Test error scenarios (invalid input, etc.)

---

## Performance Tips

1. **Optimize React Build**: Already minified by Create React App
2. **Use MongoDB Indexing**: Create indexes for frequently queried fields
3. **Enable Caching**: Configure caching headers in Express
4. **Monitor Costs**: Azure free tier limits may apply
5. **Scale as Needed**: Upgrade App Service Plan if needed

---

## Next Steps

- Add authentication (JWT, OAuth)
- Implement data validation
- Add unit and integration tests
- Set up monitoring and alerting
- Implement CI/CD pipeline
- Add SSL/TLS certificate

---

## Support and Resources

- [Azure Documentation](https://docs.microsoft.com/en-us/azure/)
- [MongoDB Atlas Help](https://docs.atlas.mongodb.com/)
- [Express.js Documentation](https://expressjs.com/)
- [React Documentation](https://react.dev/)

---

**Congratulations! Your MERN app is now deployed on Azure!**
