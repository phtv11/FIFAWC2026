require("@nomiclabs/hardhat-ethers");

module.exports = {
  solidity: "0.8.20",
  networks: {
    fuji: {
      url: "https://api.avax-test.network/ext/bc/C/rpc",
      accounts: ["f628077ca8eb0d7e9e22a6821620f535fbd7478fc50be00459d6be086f23cc33"] // Điền Private Key ví của bạn
    }
  }
};