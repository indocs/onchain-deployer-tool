// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @notice Lightweight Ownable contract with deterministic deployments via CREATE2
contract Deployer {
    address public owner;

    event Deployed(address indexed contractAddress, bytes32 salt, uint256 timestamp);

    modifier onlyOwner() {
        require(msg.sender == owner, "Deployer: not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // Deploys arbitrary bytecode using CREATE2 with a salt. Returns deployed address.
    function deploy(bytes memory bytecode, bytes32 salt) external onlyOwner returns (address addr) {
        require(bytecode.length >= 0, "Deployer: invalid bytecode");
        bytes memory initCode = bytecode;
        /// create2 with the provided init code and salt
        assembly {
            addr := create2(0, add(initCode, 32), mload(initCode), salt)
        }
        require(addr != address(0), "Deployer: deployment failed");
        emit Deployed(addr, salt, block.timestamp);
    }

    // Initialize a deployed contract via a low-level call to a known function (e.g., init or configure).
    function init(address deployed, bytes memory data) external payable onlyOwner {
        (bool success, ) = deployed.call(data);
        require(success, "Deployer: init failed");
    }

    // Ownership transfer for security hygiene
    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "Deployer: new owner zero");
        owner = newOwner;
    }
}
