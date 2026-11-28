// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.24;

interface IInventory {
    function capacity() external view returns (uint256);
    function remaining(uint256 used) external view returns (uint256);
    function unitLabel() external pure returns (string memory);
}
