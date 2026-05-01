// SPDX-License-Identifier: MIT
pragma solidity ^0.8.0;

contract Certificate {

    struct Cert {
        string studentName;
        string course;
        bool exists;
    }

    mapping(string => Cert) public certificates;

    function addCertificate(
        string memory _id,
        string memory _name,
        string memory _course
    ) public {
        certificates[_id] = Cert(_name, _course, true);
    }

    function verifyCertificate(string memory _id)
        public view
        returns (string memory, string memory, bool)
    {
        Cert memory c = certificates[_id];
        return (c.studentName, c.course, c.exists);
    }
}