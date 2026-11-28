// SPDX-License-Identifier: UNLICENSED
pragma solidity 0.8.23;

import {Labels} from "../../../lib/metadata/Labels.sol";

library Display {
    function capacityLabel() internal pure returns (string memory) {
        return Labels.capacityUnit();
    }
}
