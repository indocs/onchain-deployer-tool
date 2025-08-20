// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

// A tiny on-chain deployer with basic access control and a simple module
contract Deployer {
    address public owner;
    address public lastDeployed;

    event Deployed(address indexed moduleAddress, address indexed by);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    // Deploys a new SimpleModule and records its address
    function deploy() external onlyOwner returns (address) {
        SimpleModule m = new SimpleModule(msg.sender);
        lastDeployed = address(m);
        emit Deployed(address(m), msg.sender);
        return address(m);
    }
}

// Lightweight module created by the Deployer
contract SimpleModule {
    address public creator;

    constructor(address _creator) {
        creator = _creator;
    }
}
