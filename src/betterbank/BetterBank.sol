// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {FlashLoan} from './FlashLoan.sol';

contract BetterBank {
    constructor() {
        FlashLoan flash = new FlashLoan();
        flash.flashLoanCall();
    }
}
