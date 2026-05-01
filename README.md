
# Certificate DAPP

Certificate DAPP is a decentralized application (DApp) for issuing and verifying certificates on the Ethereum blockchain. It allows users to add certificates (with student name and course) and verify their authenticity using a simple web interface.

---

## 🚀 Features

- **Add Certificate:** Store a certificate (ID, student name, course) on the blockchain.
- **Verify Certificate:** Instantly check if a certificate exists and view its details.
- **Decentralized:** All data is stored on a local Ethereum blockchain (Hardhat).
- **Simple UI:** Clean, responsive web interface for easy use.

---

## 🛠️ Tech Stack

- **Solidity** (Smart Contract)
- **Hardhat** (Local blockchain, deployment)
- **Ethers.js & Web3.js** (Blockchain interaction)
- **HTML/CSS/JavaScript** (Frontend)
- **MetaMask** (Wallet integration)

---

## 📁 Project Structure

```
contracts/
	Certificate.sol        # Smart contract code
scripts/
	deploy.js             # Deployment script
index.html              # Frontend web page
hardhat.config.js       # Hardhat configuration
package.json            # Project dependencies
README.md               # Project documentation
```

---

## 📝 Smart Contract Overview

**File:** `contracts/Certificate.sol`

- `addCertificate(string id, string name, string course)`: Adds a certificate to the blockchain.
- `verifyCertificate(string id)`: Returns the student name, course, and validity for a given certificate ID.

Certificates are stored in a mapping by their ID. Each certificate contains:
- Student Name
- Course
- Existence flag

---

## 🌐 Frontend Overview

**File:** `index.html`

- Connects to MetaMask and the deployed smart contract.
- Lets users add and verify certificates via a simple form.
- Responsive and modern UI.

---

## ⚡ How to Run This Project

git clone <your-repo-url>
cd certificate-dapp
```
### 1. Clone Project
```bash
git clone <your-repo-url>
cd certificate-dapp
```

### 2. Install Dependencies
```bash
npm install
```

### 3. Start Local Blockchain
```bash
npx hardhat node
```
> Keep this terminal running in the background

### 4. Deploy Smart Contract
Open a new terminal and run:
```bash
npx hardhat run scripts/deploy.js --network localhost
```
Copy the deployed contract address from the output:
```
Contract deployed to: 0x...
```

### 5. Update Frontend
Open `index.html` and replace the placeholder with your contract address:
```javascript
const address = "PASTE_CONTRACT_ADDRESS_HERE";
```

### 6. Setup MetaMask
- Add the local Hardhat network to MetaMask:
	- **RPC URL:** `http://127.0.0.1:8545`
	- **Chain ID:** `31337`
- Import an account using any private key displayed in the Hardhat node terminal.

### 7. Run Frontend
Open a new terminal and start the development server:
```bash
npx live-server
```

Then:
1. Open your browser (usually `http://127.0.0.1:8080`)
2. Connect MetaMask to the application
3. Start using the app!

---

**Make sure all three services are running:**
- Hardhat node (terminal 1)
- Live server (terminal 2)
- MetaMask connected in your browser

---

## 📸 Screenshots

Add screenshots of the UI here for better understanding.

---

## 👤 Author & License

- **Author:** Your Name Here
- **License:** MIT
