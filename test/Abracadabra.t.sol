// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "forge-std/Test.sol";
import "../src/abracadabra/Abracadabra.sol";

contract AbracadabraTest is Test {
    Abracadabra abra;

    function setUp() public {
        vm.startPrank(address(0x1AaaDe3e9062d124B7DeB0eD6DDC7055EFA7354d));
        vm.createSelectFork(
            "https://mainnet.infura.io/v3/8259bc7d920f4feaae7e7ec0c4a722b2",
            23504545
        );
        abra = new Abracadabra();
        
        vm.stopPrank();
    }

    function testBalance() public view {
        address TOKEN = 0xC02aaA39b223FE8D0A0e5C4F27eAD9083C756Cc2;
        address HOLDER = address(0x1AaaDe3e9062d124B7DeB0eD6DDC7055EFA7354d);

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