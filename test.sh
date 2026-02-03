#!/bin/bash
# Local testing script for MERN application

echo "================================================"
echo "MERN App Local Testing Script"
echo "================================================"

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is not installed. Please install Node.js 18+ first."
    exit 1
fi

echo "✓ Node.js version: $(node --version)"
echo "✓ npm version: $(npm --version)"

# Check if MongoDB is accessible
echo ""
echo "Checking MongoDB connection..."
if [ -z "$MONGODB_URI" ]; then
    echo "⚠ MONGODB_URI environment variable not set"
    echo "  Please update server/.env with your MongoDB Atlas connection string"
fi

# Start the server
echo ""
echo "================================================"
echo "Starting MERN Application"
echo "================================================"

cd server

# Check if .env file exists
if [ ! -f ".env" ]; then
    echo "❌ .env file not found in server directory"
    echo "   Please create one using: cp .env.example .env"
    exit 1
fi

echo "Starting Express server..."
npm start
