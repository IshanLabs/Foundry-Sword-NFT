// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Test} from "forge-std/Test.sol";
import "../src/SwordNFT.sol";

contract SwordTest is Test {
    Sword public sword;

    address owner = address(1);
    address user = address(2);

    function setUp() public {
        vm.prank(owner);
        sword = new Sword(owner);
    }

    function testOwnerIsSetCorrectly() public view {
        assertEq(sword.owner(), owner);
    }

    function testMintNFT() public {
        vm.prank(owner);
        sword.safeMint(user);

        assertEq(sword.ownerOf(0), user);
    }

    function testTokenURI() public {
        vm.prank(owner);
        sword.safeMint(user);

        string memory expectedURI =
            "ipfs://Qmcy6xASe3o4GHmchCXXQAeH1WkRtVxt6TcfA1aRAcT783";

        assertEq(sword.tokenURI(0), expectedURI);
    }

    function testOnlyOwnerCanMint() public {
        vm.prank(user);

        vm.expectRevert();

        sword.safeMint(user);
    }

    function testNextTokenIdIncrements() public {
        vm.startPrank(owner);

        sword.safeMint(user);
        sword.safeMint(user);

        vm.stopPrank();

        assertEq(sword.nextTokenId(), 2);
    }
}