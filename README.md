# emcoin

Emcoin is a simple fungible token implemented in [Clarity](https://docs.stacks.co/write-smart-contracts/clarity-language) and managed with
[Clarinet](https://docs.hiro.so/clarinet). This repository is intended for local development, experimentation, and
learning how to build and test Stacks smart contracts.

## Project layout

- `Clarinet.toml` – Clarinet project configuration
- `contracts/emcoin.clar` – Emcoin fungible token smart contract
- `settings/` – Network configuration files (Mainnet, Testnet, Devnet)
- `tests/` – TypeScript tests for Clarinet
- `package.json`, `tsconfig.json`, `vitest.config.ts` – Node/TypeScript test tooling

## Requirements

- [Clarinet](https://docs.hiro.so/clarinet) `>= 3.10.0`
- Node.js (for running the TypeScript tests, if desired)

## Contract overview

The Emcoin contract is a fungible token with the following characteristics:

- **Name:** `Emcoin`
- **Symbol:** `EMC`
- **Decimals:** `6`
- **Max supply:** `TOKEN-MAX-SUPPLY` constant enforced in the contract
- **Owner minting:** Only the configured owner principal (by default the first Clarinet simnet wallet) can mint new tokens

### Key functions

All functions below live in `contracts/emcoin.clar`.

- `mint (amount uint, recipient principal) -> (response uint uint)`  
  Mints `amount` of Emcoin to `recipient`. Only callable by the contract owner. Updates the total supply.

- `transfer (amount uint, sender principal, recipient principal, memo (optional (buff 34))) -> (response bool uint)`  
  Transfers `amount` of Emcoin from `sender` to `recipient`. The transaction sender must match `sender`.

- `get-name () -> (response (string-ascii 32) uint)`  
  Returns the token name.

- `get-symbol () -> (response (string-ascii 10) uint)`  
  Returns the token symbol.

- `get-decimals () -> (response uint uint)`  
  Returns the token decimals.

- `get-total-supply () -> (response uint uint)`  
  Returns the total minted supply of Emcoin.

- `get-balance (owner principal) -> (response uint uint)`  
  Returns the balance of `owner`.

## Getting started

From the project root (`/home/anthony/Documents/GitHub/emcoin`):

1. **Verify the contract syntax**

   ```bash path=null start=null
   clarinet check
   ```

2. **(Optional) Install test dependencies**

   ```bash path=null start=null
   npm install
   ```

3. **(Optional) Run tests**

   ```bash path=null start=null
   npm test
   ```

## Using the contract with Clarinet console

You can interact with the contract in a local Simnet using the Clarinet console:

```bash path=null start=null
clarinet console
```

Inside the console, you can call read-only functions and public functions. Example calls (update the contract
identifier as needed for your project):

```clarity path=null start=null
;; Read the total supply
(contract-call? .emcoin get-total-supply)

;; Read the balance of an address (replace with a real principal)
(contract-call? .emcoin get-balance 'ST3J2GVMMM2R07ZFBJDWTYEYAR8FZH5WKDTFJ9AHA)

;; (From the contract owner) mint 1_000_000 EMC to a recipient
(contract-call? .emcoin mint u1000000 'ST3J2GVMMM2R07ZFBJDWTYEYAR8FZH5WKDTFJ9AHA)
```

## Running on a local Devnet

To spin up a local Devnet and interact from a browser wallet or frontend, you can run:

```bash path=null start=null
clarinet integrate
```

Then follow the Clarinet integration docs to deploy and interact with the `emcoin` contract.
