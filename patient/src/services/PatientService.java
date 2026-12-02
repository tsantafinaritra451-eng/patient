package services;

import java.util.List;
import models.Patient;
import repository.PatienRepository;

public class PatientService {

    private final PatienRepository repository;

    public PatientService(PatienRepository repository) {
        this.repository = repository;
    }

    public List<Patient> getAll() {
        return repository.findAll();
    }

    public Patient getById(Integer id) {
        if (id == null || id <= 0) {
            return null;
        }
        return repository.findById(id).orElse(null);
    }

    public Patient save(Patient patient) {
        if (patient != null && patient.getId() != null && patient.getId() <= 0) {
            patient.setId(null);
        }
        return repository.save(patient);
    }

    public void delete(Integer id) {
        if (id != null && id > 0 && repository.existsById(id)) {
            repository.deleteById(id);
        }
    }
}