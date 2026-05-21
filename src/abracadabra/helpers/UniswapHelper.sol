// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ExactInputParams} from "../interfaces/IExactInput.sol";
import {CallHelper} from "./CallHelper.sol";
import {Constants} from "../Constants.sol";

/// @title UniswapHelper
/// @notice Uniswap V3 swap operations
contract UniswapHelper is CallHelper, Constants {
    /// @notice Swap tokens on Uniswap V3
    /// @param token0 Input token
    /// @param token1 Output token
    function _uniswap(address token0, address token1) internal {
        uint256 amount = _getBalance(token0, address(this));
        _approve(token0, UNISWAP, amount);

        bytes memory path =
            abi.encodePacked(token0, UNISWAP_FEE, token1);

        ExactInputParams memory params = ExactInputParams({
            path: path,
            recipient: address(this),
            deadline: block.timestamp + DEADLINE_OFFSET,
            amountIn: amount,
            amountOutMinimum: 0
        });

        (bool success,) =
            UNISWAP.call(
                abi.encodeWithSignature(
                    "exactInput((bytes,address,uint256,uint256,uint256))",
                    params
                )
            );

        require(success, "Uniswap failed");
    }
}
