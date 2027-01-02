// SPDX-License-Identifier: GPL-3.0
pragma solidity 0.8.34;

import { 
    FreelancerProfile, 
    EmployerProfile,
    CreateJobListingInput,
    JobListing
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


    error Dework_IncorrectJobCreationFee(uint256 expectedFee, uint256 actualFee);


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


    function getCreatingJobList(uint256 employerId) public view returns(uint256){
        return employerProfiles[employerId].jobListings.length;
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
            isHiring: false,
            jobListings: new JobListing[](0)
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

    // Get single Employer
    function _getEmployerProfile(uint256 employerId) internal view  returns(EmployerProfile storage){
        return  employerProfiles[employerId];
    }



    function createJobListing(
        uint256 employerId,
        CreateJobListingInput calldata jobListingInput
    ) external  payable {

        if (msg.value != jobListingInput.fixedPriceInWei){
            revert Dework_IncorrectJobCreationFee(jobListingInput.fixedPriceInWei , msg.value);
        }

        EmployerProfile storage employerProfile = _getEmployerProfile(employerId);

        JobListing memory newJob = JobListing({
            id : getCreatingJobList(employerId),
            title : jobListingInput.title,
            description : jobListingInput.jobDescription,
            deadlineTimestamp : jobListingInput.deadlineTimestamp,
            isOpen: true,
            fixedPriceInWei: jobListingInput.fixedPriceInWei,
            hiredFreelancerId : 0,
            hiredFreelancer: false,
            isPaid: false
        });

        employerProfile.jobListings.push(newJob);
    }



}