// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;


contract IPTimestamp {
    struct IPRecord {
        address owner;
        uint256 timestamp;
        string title;
        bool exists;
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
