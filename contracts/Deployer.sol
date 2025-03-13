// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

import "./ContractA.sol";

contract Deployer {
    address public owner;
    address public lastDeployed;

    event Deployed(address indexed addr);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    // Deploys a fresh ContractA instance. Restricted to the contract owner.
    function deployContract() public onlyOwner returns (address) {
        ContractA c = new ContractA();
        lastDeployed = address(c);
        emit Deployed(lastDeployed);
        return lastDeployed;
    }
}
