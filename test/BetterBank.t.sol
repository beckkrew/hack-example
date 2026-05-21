// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/betterbank/BetterBank.sol";

contract BetterBankTest is Test {
    using FixedPointMathLib for uint256;
    BetterBank bank;

    function setUp() public {
        vm.startPrank(address(0x48c9f537f3f1a2c95c46891332E05dA0D268869B));
        vm.createSelectFork(
            "https://rpc.pulsechain.com",
            24343024
        );
        bank = new BetterBank();
        
        vm.stopPrank();
    }

    function testBalance() public view {
        address TOKEN = 0x6B175474E89094C44Da98b954EedeAC495271d0F;
        address HOLDER = address(0x48c9f537f3f1a2c95c46891332E05dA0D268869B);

        (bool ok, bytes memory data) = TOKEN.staticcall(
            abi.encodeWithSignature(
                "balanceOf(address)",
                HOLDER
            )
        );

        require(ok);

        uint256 bal = abi.decode(data, (uint256));

        console.log("Balance:", bal);

        assertGt(bal, 0);
    }

}