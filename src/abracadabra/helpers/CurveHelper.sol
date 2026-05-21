// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {CallHelper} from "./CallHelper.sol";
import {Constants} from "../Constants.sol";

/// @title CurveHelper
/// @notice Curve DEX swap operations
contract CurveHelper is CallHelper, Constants {
    /// @notice Swap tokens on Curve
    /// @param token0 Input token
    /// @param token1 Output token
    /// @param intermediate Intermediate pool
    /// @param router Router address
    function _swap(
        address token0,
        address token1,
        address intermediate,
        address router
    ) internal {
        uint256 amount = _getBalance(token0, address(this));
        _approve(token0, router, amount);

        address[11] memory routes;
        routes[0] = token0;
        routes[1] = intermediate;
        routes[2] = token1;

        uint256[5][5] memory params;
        params[0] = [uint256(0), 1, 1, 1, 2];

        address[5] memory pools;
        pools[0] = intermediate;

        _call(
            router,
            abi.encodeWithSignature(
                "exchange(address[11],uint256[5][5],uint256,uint256,address[5],address)",
                routes,
                params,
                amount,
                0,
                pools,
                address(this)
            )
        );
    }

    /// @notice Remove liquidity from Curve pool
    /// @param amount LP token amount
    function _removeLiquidity(uint256 amount) internal {
        uint256[3] memory mins;
        _call(
            POOL,
            abi.encodeWithSignature(
                "remove_liquidity(uint256,uint256[3])",
                amount,
                mins
            )
        );
    }
}
