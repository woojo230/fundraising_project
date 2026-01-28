// SPDX-License-Identifier: UNLICENSED
pragma solidity ^0.8.19;

import {Script} from "forge-std/Script.sol";
import {FundMe} from "../src/FundMe.sol";
import {HelperConfig} from "./HelperConfig.s.sol";

contract DeployFundMe is Script {
    function run() external returns (FundMe) {
        // Before startBroadcast() -> not a real transaction
        HelperConfig helperConfig = new HelperConfig();
        address ethUsdPricedFeed = helperConfig.activeNetworkConfig();

        // After a startBroadcast() -> real transaction
        vm.startBroadcast();
        FundMe fundMe = new FundMe(ethUsdPricedFeed);
        vm.stopBroadcast();
        return fundMe;
    }
}
