// sPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Script} from "forge-std/Script.sol";
import {console} from "forge-std/console.sol";
import {Upgrades} from "openzeppelin-foundry-upgrades/Upgrades.sol";
import {MingToken} from "src/MingToken.sol";

contract MingTokenScript is Script {
  function setUp() public {}

  function run() public {
    // TODO: Set addresses for the variables below, then uncomment the following section:
    vm.startBroadcast();
    address initialOwner = 0x06159453E00a00C05E15E5268355bbBf83d75948;
    address recipient = 0x06159453E00a00C05E15E5268355bbBf83d75948;
    address proxy = Upgrades.deployTransparentProxy(
      "MingToken.sol",
      initialOwner,
      abi.encodeCall(MingToken.initialize, (recipient))
    );
    MingToken instance = MingToken(proxy);
    console.log("Proxy deployed to %s", address(instance));
    vm.stopBroadcast();
  }
}
