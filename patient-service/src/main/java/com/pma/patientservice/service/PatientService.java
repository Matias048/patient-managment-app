package com.pma.patientservice.service;

import com.pma.patientservice.dto.PatientRequestDTO;
import com.pma.patientservice.dto.PatientResponseDTO;
import com.pma.patientservice.mapper.PatientMapper;
import com.pma.patientservice.model.Patient;
import com.pma.patientservice.repository.PatientRepository;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class PatientService {
    private final PatientRepository patientRepository;

    public PatientService(PatientRepository patientRepository) {
        this.patientRepository = patientRepository;
    }


    public List<PatientResponseDTO> getPatients () {
        List<Patient> patients = patientRepository.findAll();

        return patients.stream()
                .map(PatientMapper::toDto).toList();
    }

    public PatientResponseDTO createPatient(PatientRequestDTO patientRequestDTO) {
        Patient newPatient = patientRepository.save(
                PatientMapper.toModel(patientRequestDTO));

        return PatientMapper.toDto(newPatient);
    }



}
