// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./ContractA.sol";

// A minimal deployer with access control to ensure only the owner can deploy new contracts.
contract Deployer {
    address public owner;

    event Deployed(address indexed addr);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    // Deploys a new ContractA instance. Restricted to the contract owner.
    function deploy() public onlyOwner returns (address) {
        ContractA a = new ContractA();
        emit Deployed(address(a));
        return address(a);
    }

    // Optional: helper to read the owner (already available as public state)
    function getOwner() external view returns (address) {
        return owner;
    }
}
