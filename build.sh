#!/bin/bash
# Build and prepare for Azure deployment

echo "================================"
echo "MERN App Azure Deployment Script"
echo "================================"

# Install dependencies
echo ""
echo "Step 1: Installing server dependencies..."
cd server
npm install
cd ..

echo ""
echo "Step 2: Installing client dependencies..."
cd client
npm install

# Build React app for production
echo ""
echo "Step 3: Building React frontend..."
npm run build

cd ..

# Copy build files to server public directory
echo ""
echo "Step 4: Copying build files..."
if [ ! -d "server/public" ]; then
  mkdir -p server/public
fi

# Copy the built files
cp -r client/build/* server/public/ 2>/dev/null || true

echo ""
echo "================================"
echo "Build completed successfully!"
echo "================================"
echo ""
echo "Next steps:"
echo "1. Update your .env file in the server directory with:"
echo "   - MONGODB_URI: Your MongoDB Atlas connection string"
echo "   - PORT: 5000 (or your preferred port)"
echo ""
echo "2. Test locally:"
echo "   cd server && npm start"
echo ""
echo "3. Deploy to Azure:"
echo "   git add ."
echo "   git commit -m 'Prepare for Azure deployment'"
echo "   git push azure main"
echo ""
