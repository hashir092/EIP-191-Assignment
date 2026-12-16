// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

contract EIP191 {

    function verify(
        address signer,
        string memory message,
        bytes memory signature
    ) public pure returns (bool) {

        // Step 1: Create message hash
        bytes32 hash = keccak256(
            abi.encodePacked(
                "\x19Ethereum Signed Message:\n",
                uintToString(bytes(message).length),
                message
            )
        );

        // Step 2: Recover signer address
        bytes32 r;
        bytes32 s;
        uint8 v;

        require(signature.length == 65, "Invalid signature");

        assembly {
            r := mload(add(signature, 32))
            s := mload(add(signature, 64))
            v := byte(0, mload(add(signature, 96)))
        }

        // Step 3: Verify signature
        address recovered = ecrecover(hash, v, r, s);

        return recovered == signer;
    }

    // Convert number into string
    function uintToString(uint num) internal pure returns (string memory) {
        if (num == 0) return "0";

        bytes memory result = new bytes(1);
        result[0] = bytes1(uint8(48 + num));

        return string(result);
    }
}

// Step 1: Connect wallet
//const accounts = await window.ethereum.request({
//  method: "eth_requestAccounts"
//});

// Step 2: Message
//const message = "Hello Ethereum";

// Step 3: Get signature from MetaMask
//const signature = await window.ethereum.request({
//    method: "personal_sign",
//    params: [message, accounts[0]]
//});

// Step 4: Print results
//console.log("Wallet:", accounts[0]);
//console.log("Message:", message);
//console.log("Signature:", signature);
