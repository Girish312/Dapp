async function main() {
  const Certificate = await ethers.getContractFactory("Certificate");

  const contract = await Certificate.deploy();

  await contract.deployed();

  console.log("Contract deployed to:", contract.address);
}

main().catch((error) => {
  console.error(error);
  process.exit(1);
});