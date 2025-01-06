COMPLETE PROJECT: onchain-deployer-tool

This repository provides a compact, production-minded Solidity project with Hardhat tooling that demonstrates deterministic, gas-efficient deployment of contracts via a batch deployer.

Key components:
- Deployer.sol: CREATE2-based deterministic deployment with owner access control
- ContractA.sol: A real, stateful contract with ownership, events, and access control
- Hardhat-based tests that exercise deterministic deployment, initialization, and access control
- Lightweight deploy script for end-to-end workflow

Usage scenarios:
- Batch deploy multiple contracts with known addresses before release
- Initialize deployed contracts via explicit init calls
- Verify on-chain behavior and ownership via tests

