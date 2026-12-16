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
