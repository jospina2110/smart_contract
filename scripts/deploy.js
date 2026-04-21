const hre = require("hardhat");

async function main() {
  const Contract = await hre.ethers.getContractFactory("HouseConstruction");
  const contract = await Contract.deploy();

  await contract.waitForDeployment();

  const address = await contract.getAddress();

  console.log("Contrato desplegado en:", address);
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});