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
    JobListing[] jobListings;
}

struct CreateJobListingInput {
    string title;
    string jobDescription;
    uint256 deadlineTimestamp;
    uint256 fixedPriceInWei;
}

struct JobListing {
    uint256 id;
    string title;
    string description;
    uint256 deadlineTimestamp;
    bool isOpen;
    uint256 fixedPriceInWei;
    uint256 hiredFreelancerId;
    bool hiredFreelancer;
    bool isPaid;
}