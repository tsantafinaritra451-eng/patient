package repository;

import java.util.List;
import org.springframework.data.jpa.repository.JpaRepository;
import models.Patient;

public interface PatienRepository extends JpaRepository<Patient, Integer> {

 
}