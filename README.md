# Web3Project – Sui Move Package

This project deploys a Move package on the **Sui blockchain**.  
The transaction successfully created and published several objects and a package.

---

## 📦 Published Package
- **Package ID:** `0x4632743aca3afa6b1a52e5a14d7a562d4bfb097dc3c895818af44a95616568e4`
- **Version:** `1`
- **Digest:** `BKx9zKpDa1S88uH5Dui83GFcumNJKj7eXQo69qCyXp3x`
- **Modules:**
  - `admin_cap`
  - `player_nft`
  - `set_squad`

This is the main package you deployed. It defines the smart contract logic for your project.

---

## 🧩 Created Objects
1. **Admin Capability (AdminCap)**
   - **Object ID:** `0x3437a0cf043fd441ea24000b592091aa742f37a6de40747631d9c318f9a35337`
   - **Type:** `admin_cap::AdminCap`
   - **Owner:** Your account (`0x15042e8fa70a2d5e71a60768341789459b19b1488cadf3813d30b11ee4814c51`)
   - Purpose: Used to **administer and upgrade** the deployed package.

2. **Upgrade Capability (UpgradeCap)**
   - **Object ID:** `0x4e0f5cee690c0fe508a05bb1b5f8b6395f3c866d83fa9b23934def44eb06e518`
   - **Type:** `0x2::package::UpgradeCap`
   - **Owner:** Your account
   - Purpose: Allows you to **upgrade the package** in the future.

3. **Player Pool (Shared Object)**
   - **Object ID:** `0x9ffea836210e1d032d9195e282de68c43be2652337737a6be202511556e90371`
   - **Type:** `player_nft::PlayerPool`
   - **Owner:** Shared (accessible by anyone)
   - Purpose: Likely holds the state of the **player NFTs** that can be created, managed, or assigned.

---

## 🔑 Account Information
- **Deployer / Sender Address:**  
  `0x15042e8fa70a2d5e71a60768341789459b19b1488cadf3813d30b11ee4814c51`

- **Gas Object:**  
  `0xdef4d91357928677d264d12ea6b3fc6b2881fb54341c0ba5244f4624cda2e6ba`

- **Gas Used:** `~33.2M MIST (≈ 0.0332 SUI)`

---

## 🛠 Modules Overview
### 1. `admin_cap`
Manages **admin privileges** and ensures that only the owner can upgrade or control sensitive package actions.

### 2. `player_nft`
Defines the **Player NFT system**, likely allowing minting, assigning, and managing players.

### 3. `set_squad`
Logic for **organizing player NFTs into squads** (teams, groups, etc.).

---

## 🚀 Next Steps
- Use the **PlayerPool ID** (`0x9ffea836210e1d032d9195e282de68c43be2652337737a6be202511556e90371`) for interactions (minting/joining players, squad setup).
- Store your **AdminCap** and **UpgradeCap IDs** safely, since you’ll need them to manage the package.
- Test functions from the `player_nft` and `set_squad` modules using:
  ```bash
  sui client call --package <PackageID> --module <ModuleName> --function <FunctionName> --args ...
