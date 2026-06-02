// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Staking {

    mapping(address => uint256) public stakes;
    mapping(address => uint256) public stakeTime;

    uint256 public rewardRate = 1 ether;

    function stake() external payable {
        require(msg.value > 0, "Amount must be greater than 0");

        stakes[msg.sender] += msg.value;
        stakeTime[msg.sender] = block.timestamp;
    }

    function calculateReward(address user)
        public
        view
        returns(uint256)
    {
        uint256 duration =
            block.timestamp - stakeTime[user];

        return (duration * rewardRate) / 1 days;
    }

    function unstake() external {

        uint256 amount = stakes[msg.sender];

        require(amount > 0, "No stake found");

        uint256 reward =
            calculateReward(msg.sender);

        stakes[msg.sender] = 0;

        payable(msg.sender).transfer(
            amount + reward
        );
    }

    receive() external payable {}
}