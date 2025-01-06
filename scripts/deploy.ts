import { ethers } from 'hardhat';

async function main() {
  const [deployerSigner] = await ethers.getSigners();
  console.log('Deploying with', deployerSigner.address);

  const Deployer = await ethers.getContractFactory('Deployer');
  const deployer = await Deployer.deploy();
  await deployer.deployed();
  console.log('Deployer deployed at', deployer.address);

  // Prepare bytecode for ContractA with constructor args (owner, initialValue)
  const ContractA = await ethers.getContractFactory('ContractA');
  const owner = deployerSigner.address;
  const initialValue = 42;
  const bytecode = ContractA.bytecode;
  const constructorArgs = ContractA.interface.encodeDeploy([owner, initialValue]);
  const initCode = bytecode + constructorArgs.substring(2);

  // Deterministic deployment with a salt
  const salt = ethers.utils.id('contract-a-salt-1');
  const deployedAddr = await deployer.deploy(initCode, salt);
  console.log('ContractA deployed at (CREATE2):', deployedAddr);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});
