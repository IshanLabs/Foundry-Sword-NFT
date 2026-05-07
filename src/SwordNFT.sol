// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Ownable} from "@openzeppelin/contracts/access/Ownable.sol";
import {ERC721} from "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import {ERC721URIStorage} from "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";

contract Sword is ERC721, ERC721URIStorage, Ownable {
    uint256 public nextTokenId;

    constructor(address initialOwner)
        ERC721("Sword", "SWORD")
        Ownable(initialOwner)
    {}

    function safeMint(address to)
        public
        onlyOwner
    {
        uint256 tokenId = nextTokenId;

        _safeMint(to, tokenId);

        _setTokenURI(
            tokenId,
            "ipfs://Qmcy6xASe3o4GHmchCXXQAeH1WkRtVxt6TcfA1aRAcT783"
        );

        nextTokenId++;
    }

    function tokenURI(uint256 tokenId)
        public
        view
        override(ERC721, ERC721URIStorage)
        returns (string memory)
    {
        return super.tokenURI(tokenId);
    }

    function supportsInterface(bytes4 interfaceId)
        public
        view
        override(ERC721, ERC721URIStorage)
        returns (bool)
    {
        return super.supportsInterface(interfaceId);
    }
}