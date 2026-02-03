# MERN App Configuration Guide

## Environment Variables

### Server Configuration (server/.env)

The server uses environment variables for configuration. Create a `.env` file in the `server` directory with the following variables:

```env
# MongoDB Atlas Connection String
MONGODB_URI=mongodb+srv://username:password@cluster0.mongodb.net/mern-app?retryWrites=true&w=majority

# Server Port
PORT=5000

# Environment (development, staging, production)
NODE_ENV=production
```

### Obtaining MongoDB Connection String

1. Log in to MongoDB Atlas
2. Navigate to "Databases"
3. Click "Connect" on your cluster
4. Select "Drivers"
5. Choose Node.js
6. Copy the connection string
7. Replace `<username>`, `<password>`, and database name as needed

Example:
```
mongodb+srv://mernuser:MySecurePassword123@cluster0.mongodb.net/mern-app?retryWrites=true&w=majority
```

## Azure Configuration

### Application Settings in Azure Portal

1. Go to your Web App in Azure Portal
2. Navigate to "Configuration" → "Application settings"
3. Add the following settings:

| Setting Name | Value | Required |
|--------------|-------|----------|
| `MONGODB_URI` | Your MongoDB Atlas connection string | Yes |
| `PORT` | 5000 (Azure will override this) | No |
| `NODE_ENV` | production | Yes |

### Azure Web App Settings

Important settings to configure:

**Platform**: Set to 64-bit
**Startup Command**:
```
cd server && npm start
```

**Connection Strings**: Use "Application settings" instead

## Local Development Setup

### 1. Install Dependencies

```bash
# Install all dependencies
npm run install-all
```

### 2. Create Environment File

```bash
cd server
cp .env.example .env
```

### 3. Edit .env with Your MongoDB Credentials

```env
MONGODB_URI=mongodb+srv://mernuser:yourpassword@cluster0.mongodb.net/mern-app?retryWrites=true&w=majority
PORT=5000
NODE_ENV=development
```

### 4. Start Development Server

```bash
npm run dev
```

This will start both the backend server and React development server.

## Building for Production

### 1. Build React Frontend

```bash
cd client
npm run build
cd ..
```

### 2. Copy Build to Server

The build files should be placed in `server/public`:

```bash
# Copy build files
cp -r client/build/* server/public/
```

### 3. Test Production Build Locally

```bash
cd server
npm start
```

Visit http://localhost:5000 to test the production build.

## Database Configuration

### MongoDB Atlas Cluster Setup

1. **Create Cluster**:
   - M0 Sandbox (free tier) is sufficient for testing
   - M2-M5 for production use
   - Choose region closest to Azure region

2. **Create Database User**:
   - Username: `mernuser` (or custom)
   - Password: Generate strong password (24+ characters)
   - Database: Leave default or specify `mern-app`

3. **Network Access**:
   - Development: 0.0.0.0/0 (Allow all)
   - Production: Add specific IP addresses (Azure Web App IP)

4. **Backup**:
   - Enable automatic backups
   - Check backup retention settings

## Security Best Practices

1. **Never commit .env files** - Always use `.env.example`
2. **Use strong passwords** - MongoDB Atlas requires complex passwords
3. **Limit IP access** - Whitelist only necessary IPs in production
4. **Rotate credentials** - Change database passwords periodically
5. **Use HTTPS** - Enable SSL/TLS for Azure Web App
6. **Validate input** - Always validate user input on server
7. **Use environment variables** - Never hardcode sensitive data

## Scaling Configuration

### App Service Plan Upgrade

Start with Free tier for testing:
- Free: Shared resources
- B1 (Basic): Dedicated, small
- B2/B3 (Basic): More powerful
- S1+ (Standard): Production recommended

To upgrade:
1. Go to App Service Plan in Azure Portal
2. Click "Scale up"
3. Select desired tier
4. Click "Select"

### Database Scaling

MongoDB Atlas tiers:
- M0: Free (shared)
- M2-M5: Dedicated, small
- M10+: Production recommended

To upgrade:
1. Go to Clusters in MongoDB Atlas
2. Click your cluster
3. Click "Modify cluster"
4. Select new tier
5. Complete billing information

## Monitoring and Logs

### Azure Portal Monitoring

1. Go to your Web App
2. Click "Metrics" to view:
   - Request count
   - Response time
   - HTTP errors
   - Resource usage

### View Application Logs

```bash
# Using Azure CLI
az webapp log tail --resource-group mern-resource-group --name mern-app-yourusername

# Or in Azure Portal:
# Navigate to App Service → Log stream
```

### Enable Diagnostics

1. Go to Web App → "Diagnostic settings"
2. Enable logging for:
   - Application logs
   - Web server logs
3. Send to Log Analytics workspace

## Performance Optimization

### Frontend Optimization

- Already handled by Create React App build
- Enable compression in Azure
- Use Azure CDN for static content

### Backend Optimization

```javascript
// In server/app.js - Enable compression
const compression = require('compression');
app.use(compression());
```

### Database Optimization

```javascript
// Create indexes in MongoDB
// In MongoDB Atlas Atlas → Collections → Indexes
db.items.createIndex({ createdAt: -1 })
db.items.createIndex({ name: "text" })
```

## Deployment Checklist

Before deploying to production:

- [ ] All dependencies installed
- [ ] Environment variables configured
- [ ] MongoDB cluster created and accessible
- [ ] React frontend builds without errors
- [ ] API endpoints tested locally
- [ ] .env file added to .gitignore
- [ ] Web App created in Azure
- [ ] Application settings configured in Azure
- [ ] CORS settings configured if needed
- [ ] Azure App Service Plan selected
- [ ] Custom domain configured (if applicable)
- [ ] SSL certificate enabled
- [ ] Monitoring and logging enabled
- [ ] Backup strategy documented

## Troubleshooting Configuration Issues

### MongoDB Connection Fails

```bash
# Check connection string format
# Correct: mongodb+srv://user:pass@host/db
# Wrong: mongodb://user:pass@host/db (missing +srv)

# Test connection locally first
node -e "const mongoose = require('mongoose'); mongoose.connect(process.env.MONGODB_URI).then(() => console.log('Connected')).catch(e => console.error(e))"
```

### Missing Environment Variable

```bash
# Verify .env file exists in server directory
ls -la server/.env

# Check Azure Application Settings
# Go to Configuration → Application settings
```

### Build Fails

```bash
# Clear cache and rebuild
rm -rf node_modules client/node_modules client/build
npm run install-all
npm run build
```

---

For more information, see [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)
