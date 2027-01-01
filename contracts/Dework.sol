// SPDX-License-Identifier: GPL-3.0
pragma solidity 0.8.34;

import { 
    FreelancerProfile, 
    EmployerProfile,
    CreateJobListingInput

} from "./type/DeworkTypes.sol";

contract Dework {


    uint256 connectFee;
    address public initialOwner;

    FreelancerProfile[] public  freelancerProfiles;
    EmployerProfile[] public employerProfiles;

    mapping (uint256 => address) public freelancerIdToAddress;
    mapping (uint256 => address) public employerIdToAddress;

    // It is use to show message to the frontend that user should be registered
    event FreelancerProfilesRegistered(uint256 freelancerId, address caller);
    event EmployerProfilesRegistered(uint256 employerId, address caller);


    constructor (address _initialOwner){
        initialOwner = _initialOwner;
    }


    // Get total size of freelancerProfiles array

    function getNumberOfRegisterFreelancers() public  view  returns (uint256) {
        return freelancerProfiles.length;
    }



    // Get total size of employerProfiles array

    function getNumberOfRegisterEmployers() public  view  returns (uint256) {
        return employerProfiles.length;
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
        freelancerIdToAddress[freelancerId] = msg.sender;

        emit FreelancerProfilesRegistered(freelancerId, msg.sender);
    }

    // Insert a new freelancer in a employerProfiles array
    function registerEmployersProfiles(
        string calldata  name
    ) external  {

        uint256 employerId = getNumberOfRegisterEmployers();

        EmployerProfile  memory employerProfile = EmployerProfile({
            id : employerId,
            name : name,
            wallet: msg.sender,
            isHiring: false
        });

        employerProfiles.push(employerProfile);
        employerIdToAddress[employerId] = msg.sender;


        emit EmployerProfilesRegistered(employerId, msg.sender);
    }


    // Get all freelancers
    function getFreelancerProfiles() public  view  returns(FreelancerProfile[] memory){
        return  freelancerProfiles;
    }

    // Get all employers
    function getEmployersProfiles() public  view  returns(EmployerProfile[] memory){
        return  employerProfiles;
    }




    function createJobListing(
        uint256 employerId,
        CreateJobListingInput calldata jobListingInput
    ) external  payable {

    }
}