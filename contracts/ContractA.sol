// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @notice A simple stateful contract with access control and events.
contract ContractA {
    // Owner of the contract
    address public owner;
    // A value stored in contract state
    uint256 public value;

    // Events
    event ValueUpdated(address indexed by, uint256 newValue);
    event OwnershipTransferred(address indexed previousOwner, address indexed newOwner);

    // Access control
    modifier onlyOwner() {
        require(msg.sender == owner, "ContractA: caller is not the owner");
        _;
    }

    // Constructor sets initial owner and value
    constructor(address _owner, uint256 _value) {
        require(_owner != address(0), "ContractA: owner is zero");
        owner = _owner;
        value = _value;
    }

    // Owner can update value
    function setValue(uint256 _value) external onlyOwner {
        value = _value;
        emit ValueUpdated(msg.sender, _value);
    }

    // Transfer ownership
    function transferOwnership(address newOwner) external onlyOwner {
        require(newOwner != address(0), "ContractA: new owner is zero");
        address oldOwner = owner;
        owner = newOwner;
        emit OwnershipTransferred(oldOwner, newOwner);
    }
}
