// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

import {Inventory} from "../src/inventory/Inventory.sol";

contract InventoryTest {
    function testRemainingCapacity() external {
        Inventory inventory = new Inventory(20);
        require(inventory.capacity() == 20, "capacity");
        require(inventory.remaining(5) == 15, "remaining");
        require(inventory.remaining(20) == 0, "at capacity");
        require(inventory.remaining(21) == 0, "past capacity");
        require(keccak256(bytes(inventory.unitLabel())) == keccak256("items"), "unit");
    }
}
