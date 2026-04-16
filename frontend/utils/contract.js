export const HEALTH_CHAIN_ABI = [
  "function registerPatient(string name) external",
  "function grantAccess(address doctor) external",
  "function revokeAccess(address doctor) external",
  "function addRecord(address patientAddress, string diagnosis, string treatment, string ipfsHash) external",
  "function getPatientRecords(address patientAddress) external view returns (tuple(uint256 id, address doctor, string diagnosis, string treatment, string ipfsHash, uint256 timestamp)[])",
  "function patients(address) external view returns (bool registered, string name)",
  "function verifyMedicine(string batchId) external view returns (bool exists, string name, string manufacturer, uint256 expiryDate)",
  "function registerMedicine(string batchId, string name, string manufacturer, uint256 expiryDate) external",
  "function addDoctor(address doctor) external",
  "function addPharmacy(address pharmacy) external",
  "function hasRole(bytes32 role, address account) external view returns (bool)",
  "function DOCTOR_ROLE() public view returns (bytes32)",
  "function PHARMACY_ROLE() public view returns (bytes32)",
  "function DEFAULT_ADMIN_ROLE() public view returns (bytes32)"
];

export const CONTRACT_ADDRESS = "0x0000000000000000000000000000000000000000"; // USER should update this after deployment
