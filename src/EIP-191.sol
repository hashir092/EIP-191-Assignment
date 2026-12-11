// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract SimpleEIP191 {

    function verify(
        address signer,
        string memory message,
        uint8 v,
        bytes32 r,
        bytes32 s
    ) public pure returns (bool) {

        bytes32 hash = keccak256(
            abi.encodePacked(
                "\x19Ethereum Signed Message:\n",
                uint256(bytes(message).length),
                message
            )
        );

        address recovered = ecrecover(hash, v, r, s);

        return recovered == signer;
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