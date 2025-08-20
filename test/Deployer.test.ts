import { expect } from "chai";
import { ethers } from "hardhat";

describe("Deployer", function () {
  it("owner can deploy modules and non-owner is blocked", async function () {
    const [owner, nonOwner] = await ethers.getSigners();

    const DeployerFactory = await ethers.getContractFactory("Deployer");
    const deployer = await DeployerFactory.deploy();
    await deployer.deployed();

    // Non-owner cannot deploy
    await expect(deployer.connect(nonOwner).deploy()).to.be.revertedWith("Not owner");

    // Owner deploys a new module
    const tx = await deployer.connect(owner).deploy();
    const receipt = await tx.wait();

    // Ensure event emitted and lastDeployed is set
    const event = receipt.events?.find((e: any) => e.event === "Deployed");
    expect(event).to.not.equal(undefined);

    const deployedAddr = await deployer.lastDeployed();
    expect(deployedAddr).to.not.equal(ethers.constants.AddressZero);
  });
});
