# MyToken (MTK)

## Overview
MyToken is a simple ERC-20 compatible token built on Ethereum for learning purposes. It allows users to transfer tokens, approve others to spend on their behalf, and track balances transparently using blockchain events.

## Token Details
- **Name**: MyToken
- **Symbol**: MTK
- **Decimals**: 18
- **Total Supply**: 1,000,000 MTK

## Features
- ✅ Standard ERC-20 implementation
- ✅ Transfer tokens between addresses
- ✅ Approve and transferFrom functionality
- ✅ Event emission for transparency
- ✅ Balance tracking

## How to Deploy
1. Open [Remix IDE](https://remix.ethereum.org/)
2. Create a new file `MyToken.sol`
3. Paste your contract code into the file
4. Go to the "Solidity Compiler" tab and compile using Solidity 0.8.x
5. Go to the "Deploy & Run Transactions" tab
6. Select "JavaScript VM" as environment (for testing)
7. Enter the initial supply in the constructor (e.g., 1000000)
8. Click "Deploy"
9. The contract will appear under "Deployed Contracts"

## How to Use (common calls)

> **Units:** Because `decimals = 18`, amounts are specified in *wei-like* units.  
> **Example:** `1 token = 1 * 10^18 = 1000000000000000000`

### Read-only
```solidity
name() -> returns string           // "MyToken"
symbol() -> returns string         // "MTK"
decimals() -> returns uint8        // 18
totalSupply() -> returns uint256   // 1000000 * 10^18
balanceOf(address) -> returns uint256
allowance(owner, spender) -> returns uint256

### Check Balance
```solidity
balanceOf(address) → returns uint256

```Transfer Tokens
transfer(to, amount) → returns bool

```Approve Spender
approve(spender, amount) → returns bool

```Transfer From (using allowance)
transferFrom(from, to, amount) → returns bool


### Events
- `Transfer(address from, address to, uint256 value)` – emitted whenever tokens are transferred
- `Approval(address owner, address spender, uint256 value)` – emitted whenever a spender is approved

### Notes
- Transfers to zero address are not allowed
- Transfers exceeding balance or allowance will fail
- Follows standard ERC-20 implementation
