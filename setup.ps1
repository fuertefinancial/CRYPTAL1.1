# Cryptal Wallet Setup Script for Windows PowerShell

Write-Host "🚀 Setting up Cryptal Wallet..." -ForegroundColor Green

# Check if Node.js is installed
try {
    $nodeVersion = node -v
    Write-Host "✅ Node.js version: $nodeVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ Node.js is required but not installed." -ForegroundColor Red
    Write-Host "Please install Node.js from https://nodejs.org/" -ForegroundColor Yellow
    exit 1
}

# Check if npm is installed
try {
    $npmVersion = npm -v
    Write-Host "✅ npm version: $npmVersion" -ForegroundColor Green
} catch {
    Write-Host "❌ npm is required but not installed." -ForegroundColor Red
    exit 1
}

# Install dependencies
Write-Host "📦 Installing dependencies..." -ForegroundColor Yellow
npm install

# Install Expo CLI globally if not installed
try {
    expo --version | Out-Null
    Write-Host "✅ Expo CLI is installed" -ForegroundColor Green
} catch {
    Write-Host "📱 Installing Expo CLI..." -ForegroundColor Yellow
    npm install -g expo-cli
}

# Create environment file if it doesn't exist
if (!(Test-Path .env)) {
    Write-Host "🔧 Creating .env file..." -ForegroundColor Yellow
    @"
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
"@ | Out-File -FilePath .env -Encoding UTF8
    Write-Host "✅ .env file created" -ForegroundColor Green
} else {
    Write-Host "✅ .env file already exists" -ForegroundColor Green
}

# Create assets directory if it doesn't exist
if (!(Test-Path assets)) {
    Write-Host "🎨 Creating assets directory..." -ForegroundColor Yellow
    New-Item -ItemType Directory -Path assets | Out-Null
}

Write-Host ""
Write-Host "✨ Setup complete!" -ForegroundColor Green
Write-Host ""
Write-Host "To start the development server, run:" -ForegroundColor Cyan
Write-Host "  npm start" -ForegroundColor White
Write-Host ""
Write-Host "For specific platforms:" -ForegroundColor Cyan
Write-Host "  npm run android # Android Emulator" -ForegroundColor White
Write-Host "  npm run web     # Web Browser" -ForegroundColor White
Write-Host ""
Write-Host "📱 Scan the QR code with Expo Go app on your phone to test on device!" -ForegroundColor Yellow
