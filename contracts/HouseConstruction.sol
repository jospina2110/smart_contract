// SPDX-License-Identifier: MIT
pragma solidity ^0.8.28;

contract HouseConstruction {

    address public owner;

    bool public designCompleted;
    bool public foundationLaid;

    event DesignCompleted(address by);
    event FoundationLaid(address by);

    modifier onlyOwner() {
        require(msg.sender == owner, "Not owner");
        _;
    }

    constructor() {
        owner = msg.sender;
    }

    function startDesign() external onlyOwner {
        require(!designCompleted, "Design already done");

        designCompleted = true;
        emit DesignCompleted(msg.sender);
    }

    function layFoundation() external onlyOwner {
        require(designCompleted, "Design not completed");
        require(!foundationLaid, "Foundation already done");

        foundationLaid = true;
        emit FoundationLaid(msg.sender);
    }
}