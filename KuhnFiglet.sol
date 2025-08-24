// SPDX-License-Identifier: MIT
pragma solidity >=0.8.2 <0.9.0;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";
import "@openzeppelin/contracts/utils/Counters.sol";

contract KuhnFiglet is ERC721URIStorage, Ownable {
    using Counters for Counters.Counter;
    Counters.Counter private _tokenIds;

    constructor() ERC721("Kuhn figlet Contract", "MYNFTKUHNFIGCTRCT") Ownable(msg.sender) { }


    /// @dev Returns the total number of tokens minted
    function totalSupply() public view returns (uint256) {
        return _tokenIds.current();
    }

    /// @dev Returns the URI for the contract metadata
    function contractURI() public pure returns (string memory) {
        return "https://ipfs.io/ipfs/bafkreib5zlywdnqfxtpfxpqclc7vbd7sdo2ei6qwzxf6w27q2pkh6zmmga";
    }

    /// @dev Mints a new NFT to the specified address with the given token URI.
    /// @param minter The address to mint the NFT to.
    /// @param tokenURI The URI for the token metadata.
    /// @return The ID of the newly minted token
    function mintItem(address minter, string memory tokenURI)
     public onlyOwner returns (uint256) {
        _tokenIds.increment();
        uint256 newItemId = _tokenIds.current();
        _mint(minter, newItemId);
        _setTokenURI(newItemId, tokenURI);

        return newItemId;
    }
}