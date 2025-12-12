// Layout of Contract:
// license
// version
// imports
// errors
// interfaces, libraries, contracts
// Type declarations
// State variables
// Events
// Modifiers
// Functions

// Layout of Functions:
// constructor
// receive function (if exists)
// fallback function (if exists)
// external
// public
// internal
// private
// internal & private view & pure functions
// external & public view & pure functions
// SPDX-License-Identifier: MIT
pragma solidity ^0.8.30;
import {VRFConsumerBaseV2Plus} from "@chainlink/contracts/src/v0.8/vrf/dev/VRFConsumerBaseV2Plus.sol";

/**
 * @title Raffle Contract
 * @author Govinda Bist
 * @notice This contract is for creating sample Raffle
 * @dev Implement Chainlink VRFv2.5
 */
contract Raffle {
    /**Errors */
    error Raffle__SendMoreToEnterRaffle();
    uint256 private immutable ENTRANCE_FEE;
    // @dev The duration of the lottery in seconds.
    uint256 private immutable INTERVAL;
    address payable[] private s_players;
    uint256 private s_lastTimeStamp;

    /**Events */
    event RaffleEntered(address indexed player);

    constructor(uint256 entranceFee, uint256 interval) {
        ENTRANCE_FEE = entranceFee;
        INTERVAL = interval;
        s_lastTimeStamp = block.timestamp;
    }
    function enterRaffle() external payable {
        if (msg.value < ENTRANCE_FEE) {
            revert Raffle__SendMoreToEnterRaffle();
        }
        s_players.push(payable(msg.sender));
        // Always emit event whenever you update storage variable.
        emit RaffleEntered(msg.sender);
    }

    function pickWinner() external {
        // check to see if enought time has passed.
        if ((block.timestamp - s_lastTimeStamp) < INTERVAL) {
            revert();
        }
        // Get our random number from ChainLink
         requestId = s_vrfCoordinator.requestRandomWords(
      VRFV2PlusClient.RandomWordsRequest({
        keyHash: keyHash,
        subId: s_subscriptionId,
        requestConfirmations: requestConfirmations,
        callbackGasLimit: callbackGasLimit,
        numWords: numWords,
        extraArgs: VRFV2PlusClient._argsToBytes(VRFV2PlusClient.ExtraArgsV1({nativePayment: enableNativePayment}))
      })
    );
    s_requests[requestId] = RequestStatus({randomWords: new uint256[](0), exists: true, fulfilled: false});
    requestIds.push(requestId);
    lastRequestId = requestId;
    emit RequestSent(requestId, numWords);
    return requestId;
  }
    }

    /** Getter Functions */
    function getEntranceFee() external view returns (uint256) {
        return ENTRANCE_FEE;
    }
}
