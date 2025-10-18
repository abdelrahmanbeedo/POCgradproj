// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract Tracker {
    struct Checkpoint {
        uint256 timestamp;
        string location;
        string status;
    }

    mapping(bytes32 => Checkpoint[]) private _checkpoints;

    event CheckpointAdded(
        bytes32 indexed itemId,
        uint256 index,
        uint256 timestamp,
        string location,
        string status
    );

    function addCheckpoint(
        bytes32 itemId,
        string calldata location,
        string calldata status
    ) external {
        _checkpoints[itemId].push(Checkpoint({
            timestamp: block.timestamp,
            location: location,
            status: status
        }));
        emit CheckpointAdded(
            itemId,
            _checkpoints[itemId].length - 1,
            block.timestamp,
            location,
            status
        );
    }

    function getCheckpointCount(bytes32 itemId) external view returns (uint256) {
        return _checkpoints[itemId].length;
    }

    function getCheckpoint(bytes32 itemId, uint256 index)
        external
        view
        returns (Checkpoint memory)
    {
        return _checkpoints[itemId][index];
    }
}
