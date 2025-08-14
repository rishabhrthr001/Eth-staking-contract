// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;
import "forge-std/Test.sol";

contract Staking{
    mapping(address => uint) public stakes;
    mapping(address => uint) public unclaimedRewards;
    mapping(address => uint) public lastUpdateTime;

    constructor(){

    }

    function stake()public payable{
        require(msg.value > 0, "Amount should be greater than 0");
        if(lastUpdateTime[msg.sender] == 0){
            lastUpdateTime[msg.sender]= block.timestamp;
        }
        else{
            unclaimedRewards[msg.sender] += (block.timestamp - lastUpdateTime[msg.sender]) * stakes[msg.sender];
            lastUpdateTime[msg.sender] = block.timestamp;
        }
        stakes[msg.sender] += msg.value;
    }
    
    function unStake(uint _amount) public{  
        require(stakes[msg.sender] >= _amount);

        unclaimedRewards[msg.sender] += (block.timestamp - lastUpdateTime[msg.sender]) * stakes[msg.sender];
        lastUpdateTime[msg.sender] = block.timestamp;

        stakes[msg.sender] -= _amount;
        payable(msg.sender).transfer(_amount);   
    }

    function getRewards(address _address) public view returns(uint){
        uint currReward = unclaimedRewards[_address];
        uint updatedTime = lastUpdateTime[_address];
        uint newReward = (block.timestamp - updatedTime) * stakes[_address];

        return currReward + newReward;
    }

    function claimRewards() public{
        uint currReward = unclaimedRewards[msg.sender];
        uint updatedTime = lastUpdateTime[msg.sender];
        uint newReward = (block.timestamp - updatedTime) * stakes[msg.sender];
        payable(msg.sender).transfer(currReward+newReward);
        unclaimedRewards[msg.sender]= 0;

        lastUpdateTime[msg.sender]= block.timestamp;
    }

    function balanceOf(address _address) view public returns(uint){
        return stakes[_address];
    }
}