const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("HealthChain", function () {
  let HealthChain, healthChain, owner, doctor, pharmacy, patient;

  beforeEach(async function () {
    [owner, doctor, pharmacy, patient] = await ethers.getSigners();
    HealthChain = await ethers.getContractFactory("HealthChain");
    healthChain = await HealthChain.deploy(owner.address);
  });

  it("Should register a patient", async function () {
    await healthChain.connect(patient).registerPatient("Alisher");
    const p = await healthChain.patients(patient.address);
    expect(p.name).to.equal("Alisher");
    expect(p.registered).to.equal(true);
  });

  it("Should allow admin to add doctor and pharmacy", async function () {
    await healthChain.addDoctor(doctor.address);
    await healthChain.addPharmacy(pharmacy.address);

    expect(await healthChain.hasRole(await healthChain.DOCTOR_ROLE(), doctor.address)).to.equal(true);
    expect(await healthChain.hasRole(await healthChain.PHARMACY_ROLE(), pharmacy.address)).to.equal(true);
  });

  it("Should allow authorized doctor to add record", async function () {
    await healthChain.addDoctor(doctor.address);
    await healthChain.connect(patient).registerPatient("Alisher");
    await healthChain.connect(patient).grantAccess(doctor.address);

    await healthChain.connect(doctor).addRecord(patient.address, "Flu", "Rest", "ipfs://test");
    
    const records = await healthChain.connect(patient).getPatientRecords(patient.address);
    expect(records.length).to.equal(1);
    expect(records[0].diagnosis).to.equal("Flu");
  });

  it("Should fail if unauthorized doctor tries to add record", async function () {
    await healthChain.addDoctor(doctor.address);
    await healthChain.connect(patient).registerPatient("Alisher");

    await expect(
      healthChain.connect(doctor).addRecord(patient.address, "Flu", "Rest", "ipfs://test")
    ).to.be.revertedWith("Not authorized by patient");
  });

  it("Should verify medicine successfully", async function () {
    await healthChain.addPharmacy(pharmacy.address);
    await healthChain.connect(pharmacy).registerMedicine("B123", "Paracetamol", "PharmaCorp", 2026);

    const [exists, name] = await healthChain.verifyMedicine("B123");
    expect(exists).to.equal(true);
    expect(name).to.equal("Paracetamol");
  });
});
