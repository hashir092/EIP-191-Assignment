// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract EIP191 {

    function verify(
        address signer,
        string memory message,
        bytes memory signature
    ) public pure returns (bool) {

        bytes32 hash = keccak256(
            abi.encodePacked(
                "\x19Ethereum Signed Message:\n",
                _toString(bytes(message).length),
                message
            )
        );

        bytes32 r;
        bytes32 s;
        uint8 v;

        assembly {
            r := mload(add(signature, 32))
            s := mload(add(signature, 64))
            v := byte(0, mload(add(signature, 96)))
        }

        address recovered = ecrecover(hash, v, r, s);

        return recovered == signer;
    }

    function _toString(uint value) internal pure returns (string memory) {
        if (value == 0) return "0";

        uint temp = value;
        uint digits;

        while (temp != 0) {
            digits++;
            temp /= 10;
        }

        bytes memory buffer = new bytes(digits);

        while (value != 0) {
            digits--;
            buffer[digits] = bytes1(uint8(48 + value % 10));
            value /= 10;
        }

        return string(buffer);
    }
}
