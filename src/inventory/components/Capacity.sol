// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

library Capacity {
    function remaining(uint256 maximum, uint256 used) internal pure returns (uint256) {
        return used >= maximum ? 0 : maximum - used;
    }
}
