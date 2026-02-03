# Deployment Checklist and Best Practices

## Pre-Deployment Checklist

### Application Code
- [ ] All dependencies installed (`npm run install-all`)
- [ ] React frontend builds successfully (`npm run build`)
- [ ] No console errors or warnings
- [ ] All API endpoints tested
- [ ] Error handling implemented
- [ ] Environment variables configured locally

### MongoDB Atlas
- [ ] Cluster created (M0 or higher)
- [ ] Database user created with strong password
- [ ] IP whitelist configured
- [ ] Connection string obtained and tested
- [ ] Backup enabled (if applicable)

### Azure Setup
- [ ] Azure account created
- [ ] Resource group created
- [ ] Web App Service created (Node.js runtime)
- [ ] App Service Plan selected
- [ ] Application settings configured

### Git & Version Control
- [ ] `.env` files added to `.gitignore`
- [ ] `.gitignore` configured properly
- [ ] Repository initialized
- [ ] Initial commit created
- [ ] Remote configured (Azure/GitHub)

### Security
- [ ] No sensitive data in code
- [ ] CORS configured if needed
- [ ] HTTPS enabled
- [ ] Authentication implemented (if applicable)
- [ ] Input validation in place
- [ ] SQL injection prevention (N/A for MongoDB but still validate)

## Deployment Process

### 1. Pre-Deployment Testing

```bash
# Clear everything and start fresh
rm -rf node_modules client/node_modules client/build
npm run install-all

# Build for production
npm run build

# Test server locally
cd server
npm start
# Navigate to http://localhost:5000
# Test all CRUD operations
```

### 2. Prepare for Deployment

```bash
# Ensure git is initialized
git init

# Add all files
git add .

# Create initial commit
git commit -m "MERN app ready for Azure deployment"

# Add Azure remote
git remote add azure <your-azure-git-url>
```

### 3. Configure Environment Variables in Azure

1. Go to Azure Portal
2. Navigate to your Web App
3. Click "Configuration" in left sidebar
4. Add Application Settings:
   - `MONGODB_URI`: Your MongoDB Atlas connection string
   - `NODE_ENV`: `production`
   - `PORT`: `5000`

### 4. Deploy to Azure

```bash
# Push to Azure
git push azure main

# Monitor deployment
# Go to Azure Portal > Deployment Center > Logs
```

### 5. Post-Deployment Verification

1. **Access Your App**
   - Get URL from Azure (e.g., `https://mern-app-12345.azurewebsites.net`)
   - Open in browser
   - Verify frontend loads

2. **Test Functionality**
   - Add an item
   - Edit an item
   - Delete an item
   - Refresh page to verify database persistence

3. **Check Logs**
   ```bash
   az webapp log tail --resource-group mern-resource-group --name mern-app-yourusername
   ```

4. **Monitor Performance**
   - Go to Azure Portal > Metrics
   - Check request counts and response times

## Common Deployment Issues

### Issue: Build Fails

**Error**: `npm ERR! ENOENT: no such file or directory`

**Solution**:
1. Ensure all files are committed
2. Check `.gitignore` doesn't exclude necessary files
3. Rebuild locally first: `npm run install-all && npm run build`

### Issue: Cannot Connect to Database

**Error**: `Cannot connect to MongoDB`

**Solution**:
1. Verify connection string in Azure Application Settings
2. Check IP whitelist in MongoDB Atlas
3. Ensure credentials are correct
4. Test string locally first

### Issue: Frontend Routes Return 404

**Error**: `Cannot GET /items`

**Solution**:
- Ensure `web.config` is in root directory
- Verify React build files are in `server/public`
- Check startup command includes correct path
- Clear Azure cache: `az webapp restart --resource-group ... --name ...`

### Issue: Server Starts but No Response

**Error**: Timeout connecting to app

**Solution**:
1. Check Application Settings are configured
2. Verify `MONGODB_URI` is set
3. Check server logs: `az webapp log tail --...`
4. Ensure Node.js version is 18+

## Performance Optimization

### Caching
```javascript
// In server/app.js
app.use((req, res, next) => {
  res.header('Cache-Control', 'public, max-age=3600');
  next();
});
```

### Compression
```javascript
const compression = require('compression');
app.use(compression());
```

### Database Indexing
```javascript
// Create in MongoDB Atlas
db.items.createIndex({ createdAt: -1 });
db.items.createIndex({ name: "text" });
```

## Monitoring and Maintenance

### Daily Checks
- [ ] Application is accessible
- [ ] Response times are acceptable (< 1 second)
- [ ] Error rate is low (< 1%)

### Weekly Tasks
- [ ] Review error logs
- [ ] Check database performance
- [ ] Verify backups are running
- [ ] Monitor resource usage

### Monthly Tasks
- [ ] Update dependencies
- [ ] Review and optimize slow queries
- [ ] Audit access logs
- [ ] Plan capacity if needed

## Scaling Strategy

### When to Scale Up
- Average response time > 2 seconds
- Error rate > 5%
- Resource usage consistently > 80%
- Concurrent users > 100

### Scaling Options
1. **Vertical Scaling**: Upgrade App Service Plan (B1 → B2 → S1)
2. **Horizontal Scaling**: Add instances (not available in Free/B tier)
3. **Database Scaling**: Upgrade MongoDB cluster (M0 → M2 → M5)
4. **CDN**: Add Azure CDN for static content

## Rollback Procedure

If deployment fails or issues arise:

```bash
# View deployment history
az webapp deployment list --resource-group mern-resource-group --name mern-app-yourusername

# Redeploy previous version
git revert HEAD
git push azure main

# Or manually redeploy via Azure Portal:
# Deployment Center > Deployment History > Redeploy
```

## Disaster Recovery

### Backup Strategy
1. **Code**: GitHub or Azure DevOps
2. **Database**: Enable MongoDB Atlas backups
3. **Configuration**: Document all settings

### Recovery Steps
1. Restore database from backup (MongoDB Atlas)
2. Redeploy application code
3. Restore application settings
4. Verify functionality

## Cost Optimization

### Free Tier Usage
- Azure: Free tier suitable for development/testing
- MongoDB: M0 sandbox cluster (free)
- Total cost: ~$0/month

### Production Recommendations
- Azure: B1 App Service Plan ($10-15/month)
- MongoDB: M2-M5 tier ($57+/month)
- CDN: Optional, ~$0.08/GB

### Cost Monitoring
```bash
# View cost estimates
az cost management forecast --resource-group mern-resource-group
```

## Documentation

### Keep Updated
- [ ] README.md
- [ ] CONFIGURATION.md
- [ ] DEPLOYMENT_GUIDE.md
- [ ] Architecture diagram
- [ ] API documentation

## Success Criteria

Your deployment is successful when:
✅ Application is accessible via HTTPS
✅ All CRUD operations work
✅ Database persists data correctly
✅ Response times are < 1 second
✅ No errors in logs
✅ Users can register and authenticate (if applicable)
✅ Mobile responsive design works

---

**Deployment completed successfully!** Monitor your application for the first 24 hours to ensure stability.
