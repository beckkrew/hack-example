// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @title CallHelper
/// @notice Low-level call utilities
contract CallHelper {
    /// @notice Execute a low-level call
    /// @param target Address to call
    /// @param data Encoded function call data
    function _call(address target, bytes memory data) internal {
        (bool success,) = target.call(data);
        require(success, "call failed");
    }

    /// @notice Get token balance via staticcall
    /// @param token Token address
    /// @param account Account to check
    /// @return balance Token balance
    function _getBalance(
        address token,
        address account
    ) internal view returns (uint256 balance) {
        (bool ok, bytes memory result) =
            token.staticcall(
                abi.encodeWithSignature(
                    "balanceOf(address)",
                    account
                )
            );
        require(ok, "balanceOf failed");
        return abi.decode(result, (uint256));
    }

    /// @notice Approve token spending
    /// @param token Token address
    /// @param spender Spender address
    /// @param amount Amount to approve
    function _approve(
        address token,
        address spender,
        uint256 amount
    ) internal {
        _call(
            token,
            abi.encodeWithSignature(
                "approve(address,uint256)",
                spender,
                amount
            )
        );
    }
}
