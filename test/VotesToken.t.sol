// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {VotesToken} from "../src/VotesToken.sol";

contract VotesTokenTest is Test {
    VotesToken token;

    uint256 constant INITIAL_SUPPLY = 1_000_000e6;

    function setUp() public {
        token = new VotesToken("Citrus Token", "CTRS", 6, INITIAL_SUPPLY);
    }

    function test_Name() public view {
        assertEq(token.name(), "Citrus Token");
    }

    function test_Symbol() public view {
        assertEq(token.symbol(), "CTRS");
    }

    function test_Decimals() public view {
        assertEq(token.decimals(), 6);
    }

    function test_InitialSupplyMintedToDeployer() public view {
        assertEq(token.totalSupply(), INITIAL_SUPPLY);
        assertEq(token.balanceOf(address(this)), INITIAL_SUPPLY);
    }

    function testFuzz_Metadata(string memory name_, string memory symbol_, uint8 decimals_, uint256 initialSupply_)
        public
    {
        VotesToken t = new VotesToken(name_, symbol_, decimals_, initialSupply_);
        assertEq(t.name(), name_);
        assertEq(t.symbol(), symbol_);
        assertEq(t.decimals(), decimals_);
        assertEq(t.balanceOf(address(this)), initialSupply_);
    }
}
