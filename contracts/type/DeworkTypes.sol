// SPDX-License-Identifier: GPL-3.0
pragma solidity 0.8.34;


struct FreelancerProfile {
    uint256 id;
    string name;
    uint8 experience;
    bool isAvailableForHire;
    address wallet;
    uint256 hourlyRatePerWei;
}


struct EmployerProfile {
    uint256 id;
    string name;
    address wallet;
    bool isHiring;
}

struct CreateJobListingInput {
    string title;
    string jobDescription;
    uint256 deadline;
    uint256 fixedPriceInWei;
}