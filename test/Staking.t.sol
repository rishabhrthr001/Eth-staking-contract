// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";
import "../src/StakingContract.sol";

contract StakingContractTest is Test {
    Staking s;

    function setUp() public {
        s = new Staking(); 
    }

    function testStake() public {
        s.stake{value: 200 ether}();
        assertEq(s.balanceOf(address(this)), 200 ether);
    }

    function testUnStake() public {
        s.stake{value: 200 ether}();
        s.unStake(100 ether);
        assertEq(s.balanceOf(address(this)), 100 ether);
    }

    receive() external payable {}
}
