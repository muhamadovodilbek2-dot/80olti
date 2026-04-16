// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import "@openzeppelin/contracts/access/AccessControl.sol";

/**
 * @title HealthChain
 * @dev Professional medical record management system with decentralized access control.
 */
contract HealthChain is AccessControl {
    bytes32 public constant DOCTOR_ROLE = keccak256("DOCTOR_ROLE");
    bytes32 public constant PHARMACY_ROLE = keccak256("PHARMACY_ROLE");

    struct Record {
        uint256 id;
        address doctor;
        string diagnosis;
        string treatment;
        string ipfsHash; // Stores attachment like X-rays, detailed reports
        uint256 timestamp;
    }

    struct Patient {
        bool registered;
        string name;
        uint256[] recordIds;
    }

    struct Medicine {
        string name;
        string manufacturer;
        uint256 expiryDate;
        bool exists;
    }

    uint256 private _recordIdCounter;
    mapping(address => Patient) public patients;
    mapping(uint256 => Record) public records;
    mapping(address => mapping(address => bool)) public authorizedDoctors; // Patient => Doctor => IsAuthorized
    mapping(string => Medicine) public medicineRegistry; // BatchID => Medicine

    event PatientRegistered(address indexed patientAddress, string name);
    event RecordAdded(address indexed patient, address indexed doctor, uint256 recordId);
    event AccessGranted(address indexed patient, address indexed doctor);
    event AccessRevoked(address indexed patient, address indexed doctor);
    event MedicineRegistered(string batchId, string name, string manufacturer);
    event AccessLogged(address indexed accessor, address indexed patient, string action, uint256 timestamp);

    constructor(address initialAdmin) {
        _grantRole(DEFAULT_ADMIN_ROLE, initialAdmin);
    }

    // --- Patient Management ---

    function registerPatient(string memory name) external {
        require(!patients[msg.sender].registered, "Already registered");
        patients[msg.sender].registered = true;
        patients[msg.sender].name = name;
        emit PatientRegistered(msg.sender, name);
    }

    function grantAccess(address doctor) external {
        require(hasRole(DOCTOR_ROLE, doctor), "Address is not a registered doctor");
        authorizedDoctors[msg.sender][doctor] = true;
        emit AccessGranted(msg.sender, doctor);
        emit AccessLogged(doctor, msg.sender, "GRANTED", block.timestamp);
    }

    function revokeAccess(address doctor) external {
        authorizedDoctors[msg.sender][doctor] = false;
        emit AccessRevoked(msg.sender, doctor);
        emit AccessLogged(doctor, msg.sender, "REVOKED", block.timestamp);
    }

    // --- Record Management ---

    function addRecord(
        address patientAddress,
        string memory diagnosis,
        string memory treatment,
        string memory ipfsHash
    ) external onlyRole(DOCTOR_ROLE) {
        require(patients[patientAddress].registered, "Patient not registered");
        require(authorizedDoctors[patientAddress][msg.sender], "Not authorized by patient");

        _recordIdCounter++;
        uint256 newId = _recordIdCounter;

        records[newId] = Record({
            id: newId,
            doctor: msg.sender,
            diagnosis: diagnosis,
            treatment: treatment,
            ipfsHash: ipfsHash,
            timestamp: block.timestamp
        });

        patients[patientAddress].recordIds.push(newId);

        emit RecordAdded(patientAddress, msg.sender, newId);
        emit AccessLogged(msg.sender, patientAddress, "RECORD_ADDED", block.timestamp);
    }

    function getPatientRecords(address patientAddress) external view returns (Record[] memory) {
        require(
            msg.sender == patientAddress || authorizedDoctors[patientAddress][msg.sender] || hasRole(DEFAULT_ADMIN_ROLE, msg.sender),
            "Not authorized to view records"
        );

        uint256[] memory ids = patients[patientAddress].recordIds;
        Record[] memory history = new Record[](ids.length);

        for (uint256 i = 0; i < ids.length; i++) {
            history[i] = records[ids[i]];
        }

        return history;
    }

    // --- Medicine Verification ---

    function registerMedicine(
        string memory batchId,
        string memory name,
        string memory manufacturer,
        uint256 expiryDate
    ) external onlyRole(PHARMACY_ROLE) {
        require(!medicineRegistry[batchId].exists, "Batch already registered");
        
        medicineRegistry[batchId] = Medicine({
            name: name,
            manufacturer: manufacturer,
            expiryDate: expiryDate,
            exists: true
        });

        emit MedicineRegistered(batchId, name, manufacturer);
    }

    function verifyMedicine(string memory batchId) external view returns (bool exists, string memory name, string memory manufacturer, uint256 expiryDate) {
        Medicine memory med = medicineRegistry[batchId];
        return (med.exists, med.name, med.manufacturer, med.expiryDate);
    }

    // --- Admin Functions ---

    function addDoctor(address doctor) external onlyRole(DEFAULT_ADMIN_ROLE) {
        grantRole(DOCTOR_ROLE, doctor);
    }

    function addPharmacy(address pharmacy) external onlyRole(DEFAULT_ADMIN_ROLE) {
        grantRole(PHARMACY_ROLE, pharmacy);
    }
}
