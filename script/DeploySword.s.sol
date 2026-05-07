// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import "forge-std/Script.sol";
import "../src/SwordNFT.sol";

contract DeploySword is Script {
    function run() external {
        vm.startBroadcast();

        new Sword(msg.sender);

        vm.stopBroadcast();
    }
}