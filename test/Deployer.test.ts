import { expect } from 'chai';
import { ethers } from 'hardhat';

describe('Deployer + ContractA deterministic deployment', function () {
  it('deploys ContractA with deterministic address via CREATE2 and enforces ownership', async function () {
    const [owner, other] = await ethers.getSigners();

    const Deployer = await ethers.getContractFactory('Deployer');
    const deployer = await Deployer.deploy();
    await deployer.deployed();

    // Prepare ContractA bytecode with constructor args (owner, initialValue)
    const ContractA = await ethers.getContractFactory('ContractA');
    const initialValue = 123;
    const ownerAddr = owner.address;
    const bytecode = ContractA.bytecode;
    const constructorArgs = ContractA.interface.encodeDeploy([ownerAddr, initialValue]);
    const initCode = bytecode + constructorArgs.substring(2);

    const salt = ethers.utils.id('test-salt-01');
    const deployedAddr = await deployer.deploy(initCode, salt);

    // Attach and verify state
    const deployed = ContractA.attach(deployedAddr);
    expect(await deployed.owner()).to.equal(ownerAddr);
    expect(await deployed.value()).to.equal(initialValue);

    // Non-owner cannot set value
    await expect(deployed.connect(other).setValue(999)).to.be.reverted;

    // Owner can set value
    await expect(deployed.connect(owner).setValue(999)).to.emit(deployed, 'ValueUpdated').withArgs(ownerAddr, 999);
    expect(await deployed.value()).to.equal(999);

    // Deterministic addresses: deploy again with same salt and code should return same address
    const deployedAddr2 = await deployer.deploy(initCode, salt);
    expect(deployedAddr2).to.equal(deployedAddr);
  });
});
