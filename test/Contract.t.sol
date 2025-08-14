// SPDX-License-Identifier: Unlicense
pragma solidity ^0.8.13;

import "forge-std/Test.sol";

import "../src/Contract.sol";


contract TestContract is Test {
            GoluCoin goluCoin;

    function setUp() public {
        goluCoin = new GoluCoin(address(this)); 
    }

    function testInitialSupply() public view{
       assert(goluCoin.totalSupply() == 0);

    }

    function test_RevertWhen_NonStakingContractMints() public {
    vm.startPrank(address(0x5B38Da6a701c568545dCfcB03FcB875f56beddC4));
    vm.expectRevert(); // Optional: pass revert reason as bytes if known
    goluCoin.mint(address(0x5B38Da6a701c568545dCfcB03FcB875f56beddC4), 10);
}

    function testMint() public {
        goluCoin.mint(0x5B38Da6a701c568545dCfcB03FcB875f56beddC4,10);
        assert(goluCoin.balanceOf(0x5B38Da6a701c568545dCfcB03FcB875f56beddC4)==10);
    }

    function testChangeStakingContract()public {
        goluCoin.updateStakingContract(0x5B38Da6a701c568545dCfcB03FcB875f56beddC4);
        vm.startPrank(0x5B38Da6a701c568545dCfcB03FcB875f56beddC4);
        goluCoin.mint(0x5B38Da6a701c568545dCfcB03FcB875f56beddC4,10);
        assert(goluCoin.balanceOf(0x5B38Da6a701c568545dCfcB03FcB875f56beddC4)==10);
    }   
}
