package services;

import java.util.List;
import models.Patient;
import repository.PatienRepository;

public class PatientService {

    private PatienRepository patienRepository;

    public PatientService() {
    }

    public PatientService(PatienRepository patienRepository) {
        this.patienRepository = patienRepository;
    }

    public void setPatientRepository(PatienRepository patienRepository) {
        this.patienRepository = patienRepository;
    }

    public List<Patient> getAll() {
        return patienRepository.findAll();
    }

    public Patient getById(Integer id) {
        return patienRepository.findById(id).orElse(null);
    }

    public Patient save(Patient patient) {
        return patienRepository.save(patient);
    }

    public void delete(Integer id) {
        patienRepository.deleteById(id);
    }
}