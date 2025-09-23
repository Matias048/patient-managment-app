package com.pma.patientservice.dto;

import lombok.Data;

@Data
public class PatientResponseDTO {
    private String publicId;
    private String name;
    private String email;
    private String address;
    private String birthDate;
}
