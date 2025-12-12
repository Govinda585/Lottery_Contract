// SPDX-License-Identifier: MIT

pragma solidity ^0.8.30;
import {Script} from "forge-std/Script.sol";
import {VRFCoordinatorV2_5Mock} from "@chainlink/v0.8/vrf/mocks/VRFCoordinatorV2_5Mock.sol";
abstract contract CodeConstants {
    uint256 public constant ETH_SEPOLIA_CHAIN_ID = 1115511;
    uint256 public constant LOCAL_CHAIN_ID = 31337;
}
contract HelperConfig is CodeConstants, Script {

    error HelperConfig__InvalidChainId();
    struct NetworkConfig {
        uint256 entranceFee;
        uint256 interval;
        address vrfCoordinator;
        bytes32 gasLane;
        uint32 callbackGasLimit;
        uint256 subscriptionId;
    }

    NetworkConfig public localNetworkConfig;
    mapping(uint256 chainId => NetworkConfig) public NetworkConfigs;
    constructor() {
        networkConfigs[ETH_SEPOLIA_CHAIN_ID] = getSepoliaEthConfig();
    }
function getConfigByChainId(uint256 chainId) public view returns(NetworkConfig memory){
    if(networkConfigs[chainId].vrfCoordinator!= address(0)){
return networkConfigs[chainId];
    } else if (chainId == LOCAL_CHAIN_ID){
return getOrCreateAnvilEthConfig();

    } else{
        revert HelperConfig__InvalidChainId();
    }
}
function getSepoliaEthConfig() public pure returns(NetworkConfig memory){
    return NetworkConfig({
        entranceFee: 0.01 ether,
        interval: 30,
        vrfCoordinator: 0x8103B0A8A00be2DDC778e6e7eaa21791Cd364625,
        gasLane: 0x474e34a077df58807dbe9c96d3c009b23b3c6d0cce433e59bbf5b34f823bc56c,
        callbackGasLimit: 500000
        subscriptionId: 0
    })
}

function getOrCreateAnvilEthConfig() public returns(NetworkConfig memory){
    // check to see if we set an active network config
    if(localNetworkConfig.vrfCoordinator != address(0)){
        return localNetworkConfig;
    }
    // Deploy mocks and such

    vm.startBroadcast();
    vm.stopBroadcast();

}
}
