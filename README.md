# Foundry Sword NFT

A simple ERC721 NFT smart contract built using Solidity, Foundry, and OpenZeppelin.

This project demonstrates:

- ERC721 NFT creation
- IPFS metadata integration
- Owner-restricted minting
- Foundry deployment scripts
- Smart contract testing
- Local blockchain deployment using Anvil

---

# Features

- ERC721 NFT standard
- Metadata stored on IPFS
- Safe minting
- Automatic token ID generation
- Owner-only minting access
- Foundry test suite
- Local deployment support with Anvil

---

# Tech Stack

- Solidity ^0.8.27
- Foundry
- OpenZeppelin Contracts
- Anvil
- IPFS

---

# Project Structure

```bash
src/
 └── SwordNFT.sol

script/
 └── DeploySword.s.sol

test/
 └── SwordTest.t.sol
```

---

# Installation

Clone the repository:

```bash
git clone https://github.com/YOUR_USERNAME/Foundry-Sword-NFT.git
```

Enter project folder:

```bash
cd Foundry-Sword-NFT
```

Install dependencies:

```bash
forge install
```

---

# Build Contract

```bash
forge build
```

---

# Run Tests

```bash
forge test
```

Verbose mode:

```bash
forge test -vv
```

---

# Start Local Blockchain

```bash
anvil
```

---

# Deploy Contract

```bash
forge script script/DeploySword.s.sol:DeploySword \
--rpc-url http://127.0.0.1:8545 \
--private-key YOUR_PRIVATE_KEY \
--broadcast
```

---

# Mint NFT

```bash
cast send CONTRACT_ADDRESS \
"safeMint(address)" \
YOUR_WALLET_ADDRESS \
--private-key YOUR_PRIVATE_KEY \
--rpc-url http://127.0.0.1:8545
```

---

# NFT Metadata

Metadata is stored on IPFS.

Example token URI:

```text
ipfs://Qmcy6xASe3o4GHmchCXXQAeH1WkRtVxt6TcfA1aRAcT783
```

---

# Smart Contract Overview

The `Sword` contract includes:

- ERC721 NFT functionality
- IPFS metadata support
- Owner-restricted minting
- Automatic token ID tracking

---

# Learning Goals

This project was created to learn:

- Solidity smart contract development
- NFT standards
- Foundry workflow
- OpenZeppelin integration
- Smart contract testing
- Local blockchain deployment

---

# Future Improvements

Possible future upgrades:

- Public minting
- Mint price
- Max supply
- NFT reveal system
- ERC2981 royalties
- Whitelist minting
- Randomized traits
- Frontend integration

---

# License

MIT
