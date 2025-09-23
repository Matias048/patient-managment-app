package com.pma.patientservice.mapper;

import com.pma.patientservice.dto.PatientResponseDTO;
import com.pma.patientservice.model.Patient;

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

}
