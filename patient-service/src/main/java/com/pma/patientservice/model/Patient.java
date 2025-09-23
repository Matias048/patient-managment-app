package com.pma.patientservice.model;

import jakarta.persistence.*;
import jakarta.validation.constraints.Email;
import lombok.Data;
import org.hibernate.annotations.UuidGenerator;
import java.util.UUID;

import java.time.LocalDate;

@Entity
@Data
public class Patient {
    @Id
    @GeneratedValue(strategy = GenerationType.SEQUENCE, generator = "patientSequenceGenerator")
    @SequenceGenerator(name="patientSequenceGenerator", sequenceName = "patient_generator", allocationSize = 1)
    private long id;

    @UuidGenerator
    @Column(name = "public_Id", nullable = false)
    private UUID publicId;

    @Column(nullable = false)
    private String name;

    @Email
    @Column(nullable = false, unique = true)
    private String email;

    @Column(nullable = false)
    private String address;

    @Column(name = "birth_Date",nullable = false)
    private LocalDate birthDate;

    @Column(name="registration_Date",nullable = false)
    private LocalDate registrationDate;
}
