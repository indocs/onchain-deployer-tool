import { expect } from "chai";
import { ethers } from "hardhat";

describe("Deployer ownership tests", function () {
  it("only owner can deploy ContractA via deployContract", async function () {
    const [owner, nonOwner] = await ethers.getSigners();

    const Deployer = await ethers.getContractFactory("Deployer");
    const deployer = await Deployer.deploy();
    await deployer.deployed();

    // Owner deploys a new ContractA via deployContract
    const tx = await deployer.connect(owner).deployContract();
    const receipt = await tx.wait();
    const event = receipt.events?.find((e: any) => e.event === "Deployed");
    expect(event).to.not.equal(undefined);

    // Non-owner should be blocked
    await expect(deployer.connect(nonOwner).deployContract()).to.be.revertedWith("Not owner");
  });
});
