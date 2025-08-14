#!/bin/bash

# Cryptal Wallet Setup Script

echo "🚀 Setting up Cryptal Wallet..."

# Check if Node.js is installed
if ! command -v node &> /dev/null; then
    echo "❌ Node.js is required but not installed."
    echo "Please install Node.js from https://nodejs.org/"
    exit 1
fi

# Check if npm is installed
if ! command -v npm &> /dev/null; then
    echo "❌ npm is required but not installed."
    exit 1
fi

echo "✅ Node.js version: $(node -v)"
echo "✅ npm version: $(npm -v)"

# Install dependencies
echo "📦 Installing dependencies..."
npm install

# Install Expo CLI globally if not installed
if ! command -v expo &> /dev/null; then
    echo "📱 Installing Expo CLI..."
    npm install -g expo-cli
fi

# Create environment file if it doesn't exist
if [ ! -f .env ]; then
    echo "🔧 Creating .env file..."
    cat > .env << EOL
# Development Environment Variables
# Replace these with your actual API keys

# For development, you can use public RPC endpoints
ETH_RPC_URL=https://eth.public-rpc.com
POLYGON_RPC_URL=https://polygon-rpc.com
AVALANCHE_RPC_URL=https://api.avax.network/ext/bc/C/rpc
BSC_RPC_URL=https://bsc-dataseed.binance.org
ARBITRUM_RPC_URL=https://arb1.arbitrum.io/rpc
OPTIMISM_RPC_URL=https://mainnet.optimism.io
BASE_RPC_URL=https://mainnet.base.org

# Leave these empty for now - app will work without them
ONEINCH_API_KEY=
MOONPAY_API_KEY=
MOONPAY_SECRET_KEY=
RAMP_API_KEY=
TRANSAK_API_KEY=
TENDERLY_API_KEY=
BLOCKSEC_API_KEY=
ETHERSCAN_API_KEY=
EOL
    echo "✅ .env file created"
else
    echo "✅ .env file already exists"
fi

# Create assets directory if it doesn't exist
if [ ! -d "assets" ]; then
    echo "🎨 Creating assets directory..."
    mkdir -p assets
fi

echo ""
echo "✨ Setup complete!"
echo ""
echo "To start the development server, run:"
echo "  npm start"
echo ""
echo "For specific platforms:"
echo "  npm run ios     # iOS Simulator (Mac only)"
echo "  npm run android # Android Emulator"
echo "  npm run web     # Web Browser"
echo ""
echo "📱 Scan the QR code with Expo Go app on your phone to test on device!"
