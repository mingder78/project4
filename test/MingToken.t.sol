// SPDX-License-Identifier: MIT
pragma solidity ^0.8.27;

import {Test} from "forge-std/Test.sol";
import {Upgrades} from "openzeppelin-foundry-upgrades/Upgrades.sol";
import {MingToken} from "src/MingToken.sol";

contract MingTokenTest is Test {
  MingToken public instance;

  function setUp() public {
    address initialOwner = vm.addr(1);
    address recipient = vm.addr(2);
    address proxy = Upgrades.deployTransparentProxy(
      "MingToken.sol",
      initialOwner,
      abi.encodeCall(MingToken.initialize, (recipient))
    );
    instance = MingToken(proxy);
  }

  function testName() public view {
    assertEq(instance.name(), "MingToken");
  }
}
