// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

import {IInventory} from "../interfaces/IInventory.sol";
import {Capacity} from "./components/Capacity.sol";
import {Display} from "./components/Display.sol";

contract Inventory is IInventory {
    error InvalidCapacity();

    uint256 public immutable override capacity;

    constructor(uint256 initialCapacity) {
        if (initialCapacity == 0) revert InvalidCapacity();
        capacity = initialCapacity;
    }

    function remaining(uint256 used) external view override returns (uint256) {
        return Capacity.remaining(capacity, used);
    }

    function unitLabel() external pure override returns (string memory) {
        return Display.capacityLabel();
    }
}
