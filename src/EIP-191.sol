// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SimpleEIP191 {
    uint256 private constant SECP256K1_N_DIV_2 = 0x7FFFFFFFFFFFFFFFFFFFFFFFFFFFFFFF5D576E7357A4501DDFE92F46681B20A0;

    function verify(address signer, string memory message, uint8 v, bytes32 r, bytes32 s) public pure returns (bool) {
        if (signer == address(0)) {
            return false;
        }
        if (v < 27) {
            v += 27;
        }
        if (v != 27 && v != 28) {
            return false;
        }
        if (r == bytes32(0) || s == bytes32(0)) {
            return false;
        }
        if (uint256(s) > SECP256K1_N_DIV_2) {
            return false;
        }

        // forge-lint: disable-start(encode-packed-collision)
        bytes32 hash =
            keccak256(abi.encodePacked("\x19Ethereum Signed Message:\n", _toString(bytes(message).length), message));
        // forge-lint: disable-end(encode-packed-collision)

        address recovered = ecrecover(hash, v, r, s);
        return recovered == signer;
    }

    function _toString(uint256 value) internal pure returns (string memory) {
        if (value == 0) {
            return "0";
        }
        uint256 temp = value;
        uint256 digits = 0;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits -= 1;
            // forge-lint: disable-next-line(unsafe-typecast)
            buffer[digits] = bytes1(uint8(48 + uint256(value % 10)));
            value /= 10;
        }
        return string(buffer);
    }
}

// const message = "Hello";
// const accounts = await window.ethereum.request({
//     method: "eth_requestAccounts"
// });
// const signature = await window.ethereum.request({
//     method: "personal_sign",
//     params: [message, accounts[0]]
// });
// console.log(signature);
// Signature se v, r, s kaise nikalein?
// Browser console mein:
// const sig = signature.slice(2);
// const r = "0x" + sig.slice(0, 64);
// const s = "0x" + sig.slice(64, 128);
// const v = parseInt(sig.slice(128, 130), 16);
// console.log({ v, r, s });

// EIP-191 – Signed Data Verification
// EIP-191 Ethereum mein signed messages ko identify karne ka standard hai. Iska common personal_sign format
// message ko prefix deta hai taake normal message signature ko transaction signature samajhne ki confusion na ho.
