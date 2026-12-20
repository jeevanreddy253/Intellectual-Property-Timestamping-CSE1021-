# Intellectual-Property-Timestamping-CSE1021-
Timestamp ideas, datasets or code on-chain as proof of prior art

# Intellectual Property Timestamping DApp (CSE1021)

A decentralized application (DApp) that lets creators timestamp ideas, datasets, documents, or source code on the Ethereum blockchain as tamper-proof **proof of prior art**. Instead of uploading the file itself, a local **SHA-256 hash** of the file is generated and permanently recorded on-chain with the creator's wallet address and exact block timestamp.

## Files in This Repository
- **`IPTimestamp-cse1021.sol`** — Solidity smart contract (`IPTimestamp`) with two core functions: `registerIP()` and `verifyIP()`.
- **`index.html`** — Minimal single-page frontend using `ethers.js` and the browser's built-in SHA-256 API to connect to MetaMask and interact with the contract.

## How to Run on Remix IDE
1. Open [Remix IDE](https://remix.ethereum.org/) in your browser.
2. In the **File Explorer**, create a new file named `IPTimestamp-cse1021.sol` and paste the smart contract code from this repository.
3. Go to the **Solidity Compiler** tab, select compiler version **`0.8.20`** (or higher), and click **Compile IPTimestamp-cse1021.sol**.
4. Go to the **Deploy & Run Transactions** tab:
   - For quick local testing, set **Environment** to **Remix VM (Cancun)**.
   - For the full MetaMask demo, set **Environment** to **Injected Provider - MetaMask** (connected to the **Sepolia** testnet).
   - Click **Deploy**.
5. Expand the deployed contract under **Deployed Contracts**:
   - **Register IP:** Enter a 32-byte SHA-256 hash (e.g., `0x2cf24dba5fb0a30e26e83b2ac5b9e29e1b161e5c1fa7425e73043362938b9824`) and a short title, then click **registerIP**.
   - **Verify IP:** Paste the same hash into **verifyIP** to view the owner address, Unix timestamp, and title.
   - **Duplicate Check:** Attempting to register the same hash again will revert with `"This document hash is already registered!"`.

## Connecting the Frontend (`index.html`)
1. Copy the deployed contract address from Remix IDE.
2. In `index.html`, replace `"YOUR_CONTRACT_ADDRESS_HERE"` with your deployed contract address.
3. Open `index.html` in a browser with MetaMask installed (or serve it with VS Code Live Server / `python -m http.server`) to hash, register, and verify any file.
