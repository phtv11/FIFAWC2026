const hre = require("hardhat");

async function main() {
  console.log("Đang deploy Contract...");

  // FIFATicket là tên contract trong file .sol của bạn
  const FIFATicket = await hre.ethers.getContractFactory("FIFATicket");
  const contract = await FIFATicket.deploy();

  // Đợi contract được đưa lên mạng (Cú pháp của Ethers v5)
  await contract.deployed();

  console.log("=========================================");
  console.log("CONTRACT_ADDRESS của bạn là:", contract.address);
  console.log("=========================================");
}

main().catch((error) => {
  console.error(error);
  process.exitCode = 1;
});