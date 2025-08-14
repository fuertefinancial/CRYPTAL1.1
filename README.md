# Cryptal Wallet

## Advanced Omnichain Blockchain Wallet

A production-ready, non-custodial mobile wallet built with React Native, featuring comprehensive blockchain infrastructure and DeFi capabilities.

## 🚀 Features

### Core Wallet Infrastructure
- **HD Wallet Generation** (BIP-39 compliant)
- **Hardware-backed Security** (iOS Keychain, Android Keystore)
- **Multi-Account Management**
- **Biometric Authentication**

### Multi-Chain Support
- **EVM Chains**: Ethereum, Polygon, Avalanche, BNB Chain, Arbitrum, Optimism, Base
- **Abstract Chain Interface** for future non-EVM support (Solana, Cosmos)
- **Dynamic Network Switching**
- **Unified Portfolio View**

### DeFi & Interoperability
- **Cross-Chain Bridge Aggregator** (LI.FI integration)
- **DEX Aggregator** (1inch integration)
- **LayerZero Omnichain Messaging**
- **Yield Opportunities Hub** (Yearn, Beefy integration)
- **Liquidity Management**

### Security Features
- **Transaction Simulation** (Tenderly/BlockSec)
- **Smart Contract Verification**
- **Phishing Detection**
- **Address Reputation Checking**
- **Risk Assessment Scoring**

### Monetization
- **Transparent Fee Structure**
- **Affiliate Programs Integration**
- **Performance-based Yield Fees**
- **Detailed Fee Reporting**

### Fiat Integration
- **MoonPay Integration**
- **Ramp Network Support**
- **KYC/AML Compliance**
- **Multiple Payment Methods**

## 📱 Screenshots

<details>
<summary>View Screenshots</summary>

- Portfolio Overview
- Multi-chain Management
- Token Swaps
- Cross-chain Bridging
- Yield Opportunities
- Transaction History

</details>

## 🛠 Tech Stack

- **Frontend**: React Native, TypeScript, Expo
- **State Management**: Zustand
- **Blockchain**: Ethers.js, Web3.js
- **Security**: Expo Secure Store, Crypto
- **Navigation**: React Navigation
- **UI Components**: React Native Elements
- **Testing**: Jest, React Native Testing Library

## 📦 Installation

```bash
# Clone the repository
git clone https://github.com/fuerte-tech/cryptal-wallet.git

# Navigate to project directory
cd cryptal-wallet

# Install dependencies
npm install

# iOS specific (if on Mac)
cd ios && pod install && cd ..
```

## 🔧 Configuration

1. **Environment Variables**

Create a `.env` file in the root directory:

```env
# API Keys
ONEINCH_API_KEY=your_1inch_api_key
MOONPAY_API_KEY=your_moonpay_api_key
MOONPAY_SECRET_KEY=your_moonpay_secret
RAMP_API_KEY=your_ramp_api_key
TRANSAK_API_KEY=your_transak_api_key

# Security Services
TENDERLY_API_KEY=your_tenderly_key
BLOCKSEC_API_KEY=your_blocksec_key
ETHERSCAN_API_KEY=your_etherscan_key

# RPC Endpoints
ETH_RPC_URL=your_ethereum_rpc
POLYGON_RPC_URL=your_polygon_rpc
```

2. **Chain Configuration**

Update RPC endpoints in `src/services/blockchain/ChainManager.ts`

## 🏃‍♂️ Running the App

```bash
# Start Metro bundler
npm start

# Run on iOS
npm run ios

# Run on Android
npm run android

# Run on Web (Expo)
npm run web
```

## 🧪 Testing

```bash
# Run unit tests
npm test

# Run with coverage
npm run test:coverage

# Run E2E tests
npm run test:e2e
```

## 📚 Project Structure

```
Cryptal/
├── src/
│   ├── components/        # Reusable UI components
│   ├── screens/          # Screen components
│   ├── services/         # Core services
│   │   ├── wallet/       # HD wallet implementation
│   │   ├── blockchain/   # Chain management
│   │   ├── bridge/       # Bridge aggregation
│   │   ├── dex/          # DEX aggregation
│   │   ├── yield/        # Yield opportunities
│   │   ├── layerzero/    # Omnichain messaging
│   │   ├── fiat/         # Fiat on/off ramps
│   │   ├── security/     # Security features
│   │   └── monetization/ # Fee management
│   ├── store/            # State management
│   ├── types/            # TypeScript definitions
│   ├── utils/            # Utility functions
│   ├── hooks/            # Custom React hooks
│   ├── constants/        # App constants
│   └── navigation/       # Navigation setup
├── assets/               # Images, fonts, etc.
├── __tests__/           # Test files
└── App.tsx              # App entry point
```

## 🔐 Security Considerations

1. **Private Key Management**
   - Keys never leave the device
   - Hardware-backed encryption
   - Biometric authentication

2. **Transaction Security**
   - Pre-execution simulation
   - Smart contract verification
   - Malicious address detection

3. **Best Practices**
   - Regular security audits
   - Penetration testing
   - Bug bounty program

## 🤝 Contributing

Contributions are welcome! Please read our [Contributing Guide](CONTRIBUTING.md) for details.

## 📄 License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- LI.FI for cross-chain infrastructure
- 1inch for DEX aggregation
- LayerZero for omnichain messaging
- MoonPay for fiat integration
- The entire blockchain community

## 📞 Support

- Email: support@fuerte.tech
- Discord: [Join our community](https://discord.gg/cryptal)
- Twitter: [@CryptalWallet](https://twitter.com/cryptalwallet)

## ⚠️ Disclaimer

This wallet is provided as-is. Users are responsible for securing their seed phrases and private keys. Always verify transactions before signing.

---

**Built with ❤️ by Fuerte Financial Technologies**
