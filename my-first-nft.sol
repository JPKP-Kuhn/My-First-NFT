// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 <0.9.0;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

// Code from:
// https://docs.base.org/learn/token-development/erc-721-token/implementing-an-erc-721-vid

contract MinhaNFT is ERC721 {
    uint256 public  counter;

    constructor(string memory _name, string memory _symbol) ERC721(_name, _symbol) {
        counter = 1;
    }

    function redeemNFT() external {
        // Safe Mint needs the address of the owner of the new NFT and a special ID for the new NFT
        _safeMint(msg.sender, counter);
        counter++;
    }
}