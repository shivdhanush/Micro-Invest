// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

// Standard for Yield-bearing vaults
import "@openzeppelin/contracts/token/ERC20/extensions/ERC4626.sol";
import "@openzeppelin/contracts/token/ERC20/ERC20.sol";

contract EliteVault is ERC4626 {
    // This creates a vault that accepts "Mock Money" (like USDC)
    constructor(IERC20 asset) 
        ERC4626(asset) 
        ERC20("Elite Yield Share", "eYLD") 
    {}

    // A hackathon-only function to simulate profit for your demo
    function getProjectedReturn() public pure returns (uint256) {
        return 15; // Shows 15% ROI on the frontend
    }
}