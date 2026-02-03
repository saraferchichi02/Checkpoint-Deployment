# README - MERN Stack Azure Deployment

This is a complete MERN (MongoDB, Express, React, Node.js) stack application configured and ready for deployment on Microsoft Azure.

## Overview

This application demonstrates a full-stack web application with:
- **Frontend**: React with modern UI components
- **Backend**: Node.js/Express REST API
- **Database**: MongoDB (via MongoDB Atlas)
- **Deployment**: Microsoft Azure Web App Service
- **CI/CD**: GitHub Actions (optional)

## Features

✅ Full CRUD operations (Create, Read, Update, Delete)
✅ MongoDB Atlas integration
✅ RESTful API with Express
✅ Modern React frontend with components
✅ Azure deployment configuration
✅ Responsive design
✅ Environment variable management
✅ Error handling
✅ GitHub Actions CI/CD ready

## Quick Start

See [QUICKSTART.md](QUICKSTART.md) for 5-minute setup instructions.

## Detailed Guides

- **[DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md)** - Step-by-step Azure deployment
- **[CONFIGURATION.md](CONFIGURATION.md)** - Configuration options and security
- **[QUICKSTART.md](QUICKSTART.md)** - Quick setup guide

## Project Structure

```
.
├── server/                          # Node.js/Express backend
│   ├── app.js                       # Main server file
│   ├── package.json                 # Backend dependencies
│   ├── .env.example                 # Environment variables template
│   └── .gitignore                   # Git ignore rules
├── client/                          # React frontend
│   ├── src/
│   │   ├── App.js                   # Main React component
│   │   ├── App.css                  # Application styles
│   │   ├── components/              # Reusable components
│   │   │   ├── ItemForm.js          # Add item form
│   │   │   ├── ItemList.js          # Items list display
│   │   │   └── *.css                # Component styles
│   │   ├── index.js                 # Entry point
│   │   └── index.css                # Global styles
│   ├── public/
│   │   └── index.html               # HTML template
│   ├── package.json                 # Frontend dependencies
│   └── .gitignore                   # Git ignore rules
├── .github/
│   └── workflows/
│       └── deploy.yml               # GitHub Actions CI/CD
├── package.json                     # Root package configuration
├── .gitignore                       # Root git ignore
├── .nvmrc                           # Node version specification
├── web.config                       # Azure IIS configuration
├── azure.yaml                       # Azure deployment config
├── build.sh                         # Build script (Linux/Mac)
├── build.bat                        # Build script (Windows)
├── DEPLOYMENT_GUIDE.md              # Complete deployment guide
├── CONFIGURATION.md                 # Configuration documentation
├── QUICKSTART.md                    # Quick start guide
└── README.md                        # This file
```

## Prerequisites

- Node.js 18+ ([Download](https://nodejs.org/))
- npm or yarn
- Git ([Download](https://git-scm.com/))
- Azure account ([Sign up free](https://azure.microsoft.com/free/))
- MongoDB Atlas account ([Sign up free](https://www.mongodb.com/cloud/atlas))

## Installation

### 1. Clone the Repository
```bash
git clone <repository-url>
cd Checkpoint\ Deployment
```

### 2. Install Dependencies
```bash
npm run install-all
```

### 3. Configure Environment Variables

Create `.env` file in the `server` directory:
```bash
cp server/.env.example server/.env
```

Edit `server/.env` with your MongoDB Atlas connection string:
```env
MONGODB_URI=mongodb+srv://username:password@cluster0.mongodb.net/mern-app?retryWrites=true&w=majority
PORT=5000
NODE_ENV=development
```

### 4. Build React Frontend
```bash
npm run build
```

### 5. Start the Application

**Development:**
```bash
npm run dev
```

**Production:**
```bash
npm start
```

Access the application at `http://localhost:5000`

## MongoDB Atlas Setup

1. Create account at [MongoDB Atlas](https://www.mongodb.com/cloud/atlas)
2. Create a free M0 cluster
3. Create database user (username: `mernuser`)
4. Whitelist your IP address (0.0.0.0/0 for development)
5. Copy connection string and add to `.env` file

## Azure Deployment

### Option 1: Git-Based Deployment (Recommended)

1. Create Web App in Azure Portal
2. Set up Local Git deployment
3. Add Azure remote: `git remote add azure <url>`
4. Push to Azure: `git push azure main`
5. Configure environment variables in Azure Portal

### Option 2: GitHub Actions

1. Push code to GitHub
2. Add `AZURE_WEBAPP_PUBLISH_PROFILE` secret
3. Workflow automatically deploys on push

See [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) for detailed instructions.

## API Endpoints

All endpoints are prefixed with `/api`

### Items
- `GET /api/items` - Get all items
- `GET /api/items/:id` - Get specific item
- `POST /api/items` - Create new item
- `PUT /api/items/:id` - Update item
- `DELETE /api/items/:id` - Delete item

### Health
- `GET /api/health` - Server health check

## Environment Variables

| Variable | Required | Default | Description |
|----------|----------|---------|-------------|
| `MONGODB_URI` | Yes | - | MongoDB Atlas connection string |
| `PORT` | No | 5000 | Server port |
| `NODE_ENV` | No | development | Environment (development/production) |

## Deployment Checklist

- [ ] Local testing complete
- [ ] Dependencies installed
- [ ] MongoDB cluster created
- [ ] Environment variables configured
- [ ] React frontend builds successfully
- [ ] Git repository initialized
- [ ] Azure Web App created
- [ ] Application settings configured in Azure
- [ ] Deployment completed
- [ ] Functionality tested on Azure

## Troubleshooting

### MongoDB Connection Issues
- Verify connection string format
- Check IP whitelist in MongoDB Atlas
- Ensure username/password are correct
- Test connection locally first

### Build Issues
```bash
# Clear cache and rebuild
rm -rf node_modules client/node_modules client/build
npm run install-all
npm run build
```

### Azure Deployment Issues
- Check deployment logs in Azure Portal
- Verify environment variables are set
- Ensure startup command is configured
- Check application logs using `az webapp log tail`

## Performance Optimization

- React build is automatically optimized
- MongoDB indexes recommended for large datasets
- Azure App Service Plan can be scaled as needed
- Enable compression and caching in production

## Security Recommendations

1. Never commit `.env` files
2. Use strong MongoDB passwords (24+ characters)
3. Rotate credentials periodically
4. Enable SSL/TLS certificates
5. Validate all user inputs
6. Implement rate limiting for APIs
7. Use environment variables for sensitive data

## Monitoring

### Azure Portal Monitoring
- View metrics (requests, response time, errors)
- Check application logs
- Monitor resource utilization
- Set up alerts for performance issues

### Database Monitoring
- Monitor MongoDB Atlas metrics
- Check connection pool status
- Review slow queries
- Plan scaling as needed

## Support Resources

- [Azure Documentation](https://docs.microsoft.com/en-us/azure/)
- [MongoDB Atlas Documentation](https://docs.atlas.mongodb.com/)
- [Express.js Guide](https://expressjs.com/)
- [React Documentation](https://react.dev/)
- [Node.js Documentation](https://nodejs.org/docs/)

## License

This project is open source and available under the ISC license.

## Contributing

Contributions are welcome! Please feel free to submit a pull request.

---

**Ready to deploy?** Start with [QUICKSTART.md](QUICKSTART.md) for a quick setup, or read [DEPLOYMENT_GUIDE.md](DEPLOYMENT_GUIDE.md) for detailed instructions.
