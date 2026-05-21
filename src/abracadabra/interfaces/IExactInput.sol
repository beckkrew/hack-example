// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/// @notice Uniswap V3 exactInput parameters
struct ExactInputParams {
    bytes path;
    address recipient;
    uint256 deadline;
    uint256 amountIn;
    uint256 amountOutMinimum;
}
