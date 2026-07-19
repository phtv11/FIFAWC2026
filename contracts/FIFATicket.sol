// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FIFATicket {
    address public owner;

    // Mapping lưu trạng thái sở hữu vé
    mapping(address => bool) public hasRTB;
    mapping(address => string) public userRTT; 

    event RTBMinted(address indexed user);
    event RTBBurnedAndRTTMinted(address indexed user, string matchInfo);

    constructor() {
        owner = msg.sender;
    }

    modifier onlyOwner() {
        require(msg.sender == owner, "Only Backend (Owner) can call");
        _;
    }

    // Mint RTB (Quyền mua vé)
    function mintRTB(address user) public onlyOwner {
        require(!hasRTB[user], "Nguoi dung da co RTB");
        hasRTB[user] = true;
        emit RTBMinted(user);
    }

    // Burn RTB & Mint RTT (Đổi quyền mua lấy vé trận đấu)
    function burnRTBAndMintRTT(address user, string memory matchInfo) public onlyOwner {
        require(hasRTB[user], "Chua co RTB de Burn");
        hasRTB[user] = false;
        userRTT[user] = matchInfo;
        emit RTBBurnedAndRTTMinted(user, matchInfo);
    }

    // Kiểm tra RTT (Quyền có vé) hợp lệ không
    function verifyRTT(address user) public view returns (bool, string memory) {
        bool hasTicket = bytes(userRTT[user]).length > 0;
        return (hasTicket, userRTT[user]);
    }
}