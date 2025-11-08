# Counter Module - Sui Move

A simple counter module for Sui blockchain that stores owner address, current count value, and creation timestamp.

## Package Deployment ID

**Package ID**: `0xa8706cc8579e344cf34d7dd37ee9f5e5bff571c21afb7831a40a58f7e4685c84`  
**Transaction Hash**: `FNgwA5L441FFrwMkwjsX5vQU5fmkNtaZ2r5aYWbhVd5a`  
**Network**: Sui Testnet

## Implementation Overview

This counter module implements a simple, owner-controlled counter on the Sui blockchain. The implementation includes ownership-based access control (only the owner can increment), immutable creation metadata, event emission for state changes, overflow protection, and uses Sui's object model where each counter is a transferable, owned object.

## Instructions to Build the Contract

```bash
# Build the project
sui move build

# Publish to Sui Testnet
sui client publish --gas-budget 100000000
```

## Commands Run

```bash
# Build the project
sui move build

# Publish to Sui Testnet
sui client publish --gas-budget 100000000
```
