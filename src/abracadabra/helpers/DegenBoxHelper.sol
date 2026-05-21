// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {CallHelper} from "./CallHelper.sol";
import {Constants} from "../Constants.sol";

/// @title DegenBoxHelper
/// @notice DegenBox cauldron interactions
contract DegenBoxHelper is CallHelper, Constants {
    /// @notice Withdraw MIM tokens from DegenBox
    /// @param token Token to withdraw
    function _withdraw(address token) internal {
        (bool ok, bytes memory data) =
            DEGENBOX.call(
                abi.encodeWithSignature(
                    "balanceOf(address,address)",
                    token,
                    address(this)
                )
            );

        require(ok, "balanceOf call failed");

        uint256 amount = abi.decode(data, (uint256));

        _call(
            DEGENBOX,
            abi.encodeWithSignature(
                "withdraw(address,address,address,uint256,uint256)",
                token,
                address(this),
                address(this),
                0,
                amount
            )
        );
    }

    /// @notice Call cook on cauldron to extract MIM
    /// @param cauldron Cauldron address
    function _callCook(address cauldron) internal {
        (bool ok, bytes memory data) =
            DEGENBOX.call(
                abi.encodeWithSignature(
                    "balanceOf(address,address)",
                    MIM_TOKEN,
                    cauldron
                )
            );

        require(ok, "balanceOf call failed");

        uint256 amount = abi.decode(data, (uint256));

        uint8[] memory actions = new uint8[](2);
        actions[0] = 5;
        actions[1] = 0;

        uint256[] memory values = new uint256[](2);

        bytes[] memory datas = new bytes[](2);
        datas[0] = abi.encode(amount, address(this));
        datas[1] = "";

        _call(
            cauldron,
            abi.encodeWithSignature(
                "cook(uint8[],uint256[],bytes[])",
                actions,
                values,
                datas
            )
        );
    }
}
