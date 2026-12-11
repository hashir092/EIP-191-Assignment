// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts-upgradeable/proxy/utils/Initializable.sol";
import "@openzeppelin/contracts-upgradeable/proxy/utils/UUPSUpgradeable.sol";
import "@openzeppelin/contracts-upgradeable/access/OwnableUpgradeable.sol";

contract MyContract is
    Initializable,
    UUPSUpgradeable,
    OwnableUpgradeable
{
    uint public number;

    function initialize() public initializer {
        __Ownable_init(msg.sender);
        __UUPSUpgradeable_init();
    }

    function setNumber(uint _number) public {
        number = _number;
    }

    function _authorizeUpgrade(
        address newImplementation
    ) internal override onlyOwner {}
}

// 2. Upgradeable Logic
// Agar future mein naya feature add karna ho, toh implementation ka naya version deploy kar sakte ho.

// Example:
// function getNumber() public view returns (uint) {
//     return number;
// }