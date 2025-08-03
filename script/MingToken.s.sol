// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {Upgrades} from "openzeppelin-foundry-upgrades/Upgrades.sol";
import {MingToken} from "src/MingToken.sol";

contract MingTokenScript is Script {
  function setUp() public {}

  function run() public {
    // TODO: Set addresses for the variables below, then uncomment the following section:
    /*
    vm.startBroadcast();
    address initialOwner = <Set initialOwner address here>;
    address recipient = <Set recipient address here>;
    address proxy = Upgrades.deployTransparentProxy(
      "MingToken.sol",
      initialOwner,
      abi.encodeCall(MingToken.initialize, (recipient))
    );
    MingToken instance = MingToken(proxy);
    console.log("Proxy deployed to %s", address(instance));
    vm.stopBroadcast();
    */
  }
}
