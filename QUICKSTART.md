# Quick Start Guide

## 5-Minute Setup

### Prerequisites
- Node.js 18+ installed
- MongoDB Atlas account (free)
- Azure account (free tier available)

### Local Setup

1. **Install dependencies**
   ```bash
   npm run install-all
   ```

2. **Create MongoDB cluster** at [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)

3. **Create .env file** in `server` directory
   ```bash
   cd server
   cp .env.example .env
   # Edit .env with your MongoDB connection string
   ```

4. **Build and test locally**
   ```bash
   npm run build
   cd server
   npm start
   ```

5. **Access the app** at http://localhost:5000

### Deploy to Azure

1. **Create Web App** in [Azure Portal](https://portal.azure.com)
   - Choose Node.js 18
   - Free tier is fine for testing

2. **Set up deployment**
   ```bash
   git init
   git add .
   git commit -m "Initial commit"
   git remote add azure <your-azure-git-url>
   git push azure main
   ```

3. **Configure environment variables** in Azure Portal
   - Add `MONGODB_URI` with your MongoDB connection string

4. **Done!** Your app is live on Azure

## File Structure

```
├── server/              # Backend
│   ├── app.js          # Express server
│   ├── package.json    # Dependencies
│   └── .env.example    # Environment template
├── client/             # Frontend
│   ├── src/            # React components
│   └── package.json    # Dependencies
└── Deployment guides and scripts
```

## Available Commands

```bash
# Install all dependencies
npm run install-all

# Build React for production
npm run build

# Start server (production)
npm start

# Start both server and client (development)
npm run dev
```

## Environment Variables Needed

```env
# MongoDB Atlas connection string (required)
MONGODB_URI=mongodb+srv://username:password@cluster.mongodb.net/dbname

# Server port (optional, defaults to 5000)
PORT=5000

# Environment (optional, defaults to development)
NODE_ENV=production
```

## Key Files

| File | Purpose |
|------|---------|
| [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) | Complete deployment instructions |
| [CONFIGURATION.md](CONFIGURATION.md) | Configuration options and settings |
| server/.env.example | Environment variables template |
| build.bat | Build script for Windows |
| build.sh | Build script for Linux/Mac |
| web.config | Azure IIS configuration |

## Troubleshooting

**Can't connect to MongoDB?**
- Check connection string in .env
- Verify IP is whitelisted in MongoDB Atlas
- Test locally first

**Build fails?**
- Delete `node_modules` and `client/build`
- Run `npm run install-all` again
- Check Node.js version (need 18+)

**App not running on Azure?**
- Check logs in Azure Portal → Log stream
- Verify environment variables are set
- Ensure startup command is configured

## Next Steps

1. Read [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) for detailed instructions
2. Explore the project code in `server/app.js` and `client/src/`
3. Add features like authentication or more complex routes
4. Set up monitoring in Azure Portal

---

**Need help?** Check the [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) or [CONFIGURATION.md](CONFIGURATION.md)
