// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import {Test} from "forge-std/Test.sol";
import {VotesToken} from "../src/VotesToken.sol";

contract VotesTokenTest is Test {
    VotesToken token;

    function setUp() public {
        token = new VotesToken("Citrus Token", "CTRS", 6);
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

    function testFuzz_Metadata(string memory name_, string memory symbol_, uint8 decimals_) public {
        VotesToken t = new VotesToken(name_, symbol_, decimals_);
        assertEq(t.name(), name_);
        assertEq(t.symbol(), symbol_);
        assertEq(t.decimals(), decimals_);
    }
}
