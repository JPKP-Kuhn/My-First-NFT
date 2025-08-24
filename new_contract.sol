    // SPDX-License-Identifier: GPL-3.0

    pragma solidity >=0.8.2 <0.9.0;

// import "@openzeppelin/contracts/token/ERC721/ERC721.sol";

contract Storage {
    address immutable criador;
    uint valor;
    mapping(address => uint256) owner_nft;
    //mapping (uint256 => address) nft_owner;
    uint id = 0;

    // Executado na criação do contrato
    constructor() {
        criador = msg.sender;
    }


    function setNewValue(uint novoValor) public  {
        require(msg.sender == criador);
        valor = novoValor;
    }

    function getValue() public  view  returns (uint) {
        return valor;
    }
}