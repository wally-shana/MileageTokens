# MileageTokens

A blockchain-based frequent flyer rewards system built on the Stacks blockchain using Clarity smart contracts. MileageTokens enables airlines to issue, manage, and distribute mileage rewards as fungible tokens that users can transfer, redeem, and manage across a decentralized ecosystem.

## 🌟 Features

- **SIP-010 Compliant**: Full compliance with Stacks Improvement Proposal 010 for fungible tokens
- **Airline Mileage Rewards**: Purpose-built for airline frequent flyer programs
- **Multi-Airline Support**: Authorized minter system allows multiple airlines to participate
- **Flexible Token Management**: Mint, burn, and transfer capabilities
- **Flight-Specific Rewards**: Reward miles linked to specific flight numbers for transparency
- **Ownership Controls**: Secure administrative functions with ownership management
- **Transparent Operations**: All transactions logged with detailed event information

## 🏗️ Technical Specifications

- **Blockchain**: Stacks
- **Language**: Clarity v2
- **Token Standard**: SIP-010 Fungible Token
- **Token Name**: MileageTokens
- **Token Symbol**: MILE
- **Decimals**: 6
- **Clarity Version**: 2
- **Epoch**: 2.5

## 📦 Installation

### Prerequisites

- [Clarinet](https://github.com/hirosystems/clarinet) - Stacks smart contract development tool
- [Node.js](https://nodejs.org/) (v18 or later)
- [Stacks CLI](https://docs.stacks.co/docs/cli) (optional, for deployment)

### Setup

1. **Clone the repository**:
   ```bash
   git clone <your-repo-url>
   cd MileageTokens
   ```

2. **Navigate to the contract directory**:
   ```bash
   cd MileageTokens_contract
   ```

3. **Install dependencies**:
   ```bash
   npm install
   ```

4. **Verify the setup**:
   ```bash
   clarinet check
   ```

## 🚀 Usage Examples

### Deploy the Contract

```bash
# Deploy to devnet
clarinet deploy --devnet

# Deploy to testnet
clarinet deploy --testnet
```

### Basic Token Operations

#### Check Token Information
```clarity
;; Get token name
(contract-call? .MileageTokens get-name)
;; Returns: (ok "MileageTokens")

;; Get token symbol
(contract-call? .MileageTokens get-symbol)
;; Returns: (ok "MILE")

;; Get total supply
(contract-call? .MileageTokens get-total-supply)
;; Returns: (ok u0)
```

#### Transfer Tokens
```clarity
;; Transfer 1000 miles from sender to recipient
(contract-call? .MileageTokens transfer u1000000 tx-sender 'SP1HTBVD3JG9C05J7HBJTHGR0GGW7KX975CN9QKH2 none)
```

#### Check Balance
```clarity
;; Check balance of a user
(contract-call? .MileageTokens get-balance 'SP1HTBVD3JG9C05J7HBJTHGR0GGW7KX975CN9QKH2)
```

### Administrative Functions

#### Add Authorized Minter (Airlines)
```clarity
;; Owner adds an airline as authorized minter
(contract-call? .MileageTokens add-authorized-minter 'SP2AIRLINE123456789ABCDEFGHIJK)
```

#### Mint Mileage Rewards
```clarity
;; Mint 5000 miles to a frequent flyer
(contract-call? .MileageTokens mint-miles 'SP1CUSTOMER123456789ABCDEFGHIJK u5000000)
```

#### Reward Miles for Specific Flight
```clarity
;; Reward miles for a specific flight
(contract-call? .MileageTokens reward-miles 'SP1CUSTOMER123456789ABCDEFGHIJK u2500000 "AA1234")
```

## 📋 Contract Functions Documentation

### SIP-010 Standard Functions

| Function | Description | Parameters | Returns |
|----------|-------------|------------|---------|
| `transfer` | Transfer tokens between accounts | `amount`, `from`, `to`, `memo` | `(response bool uint)` |
| `get-name` | Get token name | None | `(response string-utf8 uint)` |
| `get-symbol` | Get token symbol | None | `(response string-ascii uint)` |
| `get-decimals` | Get token decimals | None | `(response uint uint)` |
| `get-balance` | Get user balance | `user` | `(response uint uint)` |
| `get-total-supply` | Get total token supply | None | `(response uint uint)` |
| `get-token-uri` | Get token metadata URI | None | `(response (optional string-utf8) uint)` |

### Administrative Functions

| Function | Description | Access | Parameters |
|----------|-------------|--------|------------|
| `set-token-uri` | Set token metadata URI | Owner only | `uri` |
| `add-authorized-minter` | Add airline as authorized minter | Owner only | `minter` |
| `remove-authorized-minter` | Remove minter authorization | Owner only | `minter` |
| `transfer-ownership` | Transfer contract ownership | Owner only | `new-owner` |

### Mileage-Specific Functions

| Function | Description | Access | Parameters |
|----------|-------------|--------|------------|
| `mint-miles` | Mint new mileage tokens | Owner/Authorized minters | `recipient`, `amount` |
| `burn-miles` | Burn own mileage tokens | Any user | `amount` |
| `reward-miles` | Reward miles for specific flight | Owner/Authorized minters | `recipient`, `amount`, `flight-number` |

### Read-Only Functions

| Function | Description | Parameters | Returns |
|----------|-------------|------------|---------|
| `get-contract-owner` | Get current contract owner | None | `principal` |
| `is-authorized-minter` | Check if user is authorized minter | `user` | `bool` |
| `get-balance-of` | Get balance of specific user | `user` | `uint` |

## 🔧 Development

### Running Tests

```bash
# Run all tests
npm test

# Run tests with coverage and cost analysis
npm run test:report

# Watch mode for development
npm run test:watch
```

### Testing Individual Functions

```bash
# Check contract syntax
clarinet check

# Run in console mode
clarinet console

# Execute read-only function
clarinet run --expression="(contract-call? .MileageTokens get-name)"
```

## 🚀 Deployment Guide

### Testnet Deployment

1. **Configure your deployment settings**:
   ```bash
   # Edit settings/Testnet.toml
   [network]
   name = "testnet"
   deployment_fee_rate = 10
   ```

2. **Deploy to testnet**:
   ```bash
   clarinet deploy --testnet --with-costs
   ```

3. **Verify deployment**:
   ```bash
   stacks-cli get-contract-info <contract-address> MileageTokens --testnet
   ```

### Mainnet Deployment

1. **Configure mainnet settings**:
   ```bash
   # Edit settings/Mainnet.toml
   [network]
   name = "mainnet"
   deployment_fee_rate = 10
   ```

2. **Deploy to mainnet**:
   ```bash
   clarinet deploy --mainnet --confirm-safety-checks
   ```

## 🔐 Security Notes

### Access Controls
- **Contract Owner**: Has full administrative control including ownership transfer
- **Authorized Minters**: Can mint tokens and reward miles (typically airlines)
- **Users**: Can transfer and burn their own tokens

### Security Features
- ✅ Owner-only functions protected with assertion checks
- ✅ Input validation for all amounts (must be > 0)
- ✅ Balance checks before transfers and burns
- ✅ Prevention of self-transfers
- ✅ Authorized minter validation for minting operations
- ✅ Event logging for all major operations

### Error Codes
- `u100`: Owner only operation
- `u101`: Insufficient balance
- `u102`: Unauthorized operation
- `u103`: Invalid amount (zero or negative)
- `u104`: Invalid recipient

### Best Practices
- Always verify minter authorization before adding airlines
- Monitor total supply and minting activities
- Implement rate limiting for minting operations in frontend applications
- Use multi-signature wallets for contract ownership in production
- Regular security audits recommended before mainnet deployment

## 📈 Token Economics

- **Initial Supply**: 0 tokens (minted on demand)
- **Minting**: Controlled by owner and authorized airlines
- **Burning**: Users can burn their own tokens
- **Transfers**: Fully transferable between users
- **Decimals**: 6 (allows for fractional mileage rewards)

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch: `git checkout -b feature/new-feature`
3. Make your changes and add tests
4. Ensure tests pass: `npm test`
5. Commit your changes: `git commit -m 'Add new feature'`
6. Push to the branch: `git push origin feature/new-feature`
7. Submit a pull request

## 📄 License

This project is licensed under the ISC License - see the package.json file for details.

## 🆘 Support

For support and questions:
- Create an issue in the repository
- Review the [Clarity documentation](https://docs.stacks.co/docs/clarity/)
- Check the [Stacks documentation](https://docs.stacks.co/)

---

**⚠️ Disclaimer**: This smart contract is provided as-is. Ensure thorough testing and security auditing before deploying to mainnet with real value.