// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title IPTimestamp
 * @dev Simple Intellectual Property Timestamping contract for proof of prior art.
 */
contract IPTimestamp {
    struct IPRecord {
        address owner;       // Wallet address of the person who registered it
        uint256 timestamp;   // Exact Unix timestamp when it was mined
        string title;        // Short title or description of the work
        bool exists;         // Flag to check if the hash is already registered
    }

    // Mapping from a document's SHA-256 hash (bytes32) to its IP record
    mapping(bytes32 => IPRecord) private records;

    // Event emitted whenever a new IP hash is registered
    event IPRegistered(
        bytes32 indexed docHash,
        address indexed owner,
        uint256 timestamp,
        string title
    );

    /**
     * @notice Register a new document hash on-chain as proof of prior art.
     * @param _docHash The SHA-256 hash of the file/idea (as a 0x-prefixed bytes32 value).
     * @param _title A short title describing the intellectual property.
     */
    function registerIP(bytes32 _docHash, string memory _title) public {
        require(_docHash != bytes32(0), "Invalid hash");
        require(!records[_docHash].exists, "This document hash is already registered!");

        records[_docHash] = IPRecord({
            owner: msg.sender,
            timestamp: block.timestamp,
            title: _title,
            exists: true
        });

        emit IPRegistered(_docHash, msg.sender, block.timestamp, _title);
    }

    /**
     * @notice Verify if a document hash exists and retrieve its registration details.
     * @param _docHash The SHA-256 hash to check.
     * @return owner The address that registered the hash.
     * @return timestamp The Unix timestamp of registration.
     * @return title The title of the registered work.
     * @return exists True if registered, false otherwise.
     */
    function verifyIP(bytes32 _docHash)
        public
        view
        returns (
            address owner,
            uint256 timestamp,
            string memory title,
            bool exists
        )
    {
        IPRecord memory record = records[_docHash];
        return (record.owner, record.timestamp, record.title, record.exists);
    }
}
