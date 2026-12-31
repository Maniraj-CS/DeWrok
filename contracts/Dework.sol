// SPDX-License-Identifier: GPL-3.0
pragma solidity 0.8.34;

import { FreelancerProfile } from "./type/Dework.sol";

contract Dework {


    uint256 connectFee;
    address public initialOwner;
    FreelancerProfile[] public  freelancerProfiles;


    constructor (address _initialOwner){
        initialOwner = _initialOwner;
    }


    // Get total size of freelancerProfiles array

    function getNumberOfRegisterFreelancers() public  view  returns (uint256) {
        return freelancerProfiles.length;
    }



    // Insert a new freelancer in a freelancerProfiles array
    function registerFreelancerProfile(
        string calldata  name,
        uint8 experience,
        uint256 hourlyRatePerWei

    ) external  {

        uint256 freelancerId = getNumberOfRegisterFreelancers();

        FreelancerProfile  memory freelancerProfile = FreelancerProfile({
            id : freelancerId,
            name : name,
            experience : experience,
            wallet: msg.sender,
            isAvailableForHire: true,
            hourlyRatePerWei : hourlyRatePerWei
        });

        freelancerProfiles.push(freelancerProfile);
    }


    // Get all freelancer
    function getFreelancerProfiles() public  view  returns(FreelancerProfile[] memory){
        return  freelancerProfiles;
    }
}
