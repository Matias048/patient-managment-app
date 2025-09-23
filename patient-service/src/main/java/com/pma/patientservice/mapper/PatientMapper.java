package com.pma.patientservice.mapper;

import com.pma.patientservice.dto.PatientRequestDTO;
import com.pma.patientservice.dto.PatientResponseDTO;
import com.pma.patientservice.model.Patient;

import java.time.LocalDate;

public class PatientMapper {
    public static PatientResponseDTO toDto (Patient patient) {
        PatientResponseDTO patientDTO = new PatientResponseDTO();
        patientDTO.setPublicId(patient.getPublicId().toString());
        patientDTO.setName(patient.getName());
        patientDTO.setAddress(patient.getAddress());
        patientDTO.setEmail(patient.getEmail());
        patientDTO.setBirthDate(patient.getBirthDate().toString());

        return patientDTO;
    }

    public static Patient toModel(PatientRequestDTO patientRequestDTO) {
        Patient patient = new Patient();
        patient.setName(patientRequestDTO.getName());
        patient.setAddress(patientRequestDTO.getAddress());
        patient.setEmail(patientRequestDTO.getEmail());
        patient.setBirthDate(LocalDate.parse(patientRequestDTO.getDateOfBirth()));
        patient.setRegistrationDate(LocalDate.parse(patientRequestDTO.getRegisteredDate()));
        return patient;
    }
}
