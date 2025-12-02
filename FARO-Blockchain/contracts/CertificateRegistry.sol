// SPDX-License-Identifier: MIT
pragma solidity ^0.8.19;

contract CertificateRegistry {
    struct Certificate {
        string issuerId;
        string certificateHash;
        uint256 issueDate;
        bool valid;
    }
    mapping(string => Certificate) public certificates;
    address public owner;

    event CertificateIssued(string indexed certificateHash, string indexed issuerId, uint256 timestamp);

    constructor() { owner = msg.sender; }

    function issueCertificate(string memory _issuerId, string memory _certHash) public {
        require(msg.sender == owner, "Only owner can issue");
        require(certificates[_certHash].issueDate == 0, "Certificate already exists");
        
        certificates[_certHash] = Certificate(_issuerId, _certHash, block.timestamp, true);
        emit CertificateIssued(_certHash, _issuerId, block.timestamp);
    }

    function verifyCertificate(string memory _certHash) public view returns (string memory, uint256, bool) {
        return (certificates[_certHash].issuerId, certificates[_certHash].issueDate, certificates[_certHash].valid);
    }
}