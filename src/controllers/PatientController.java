package controllers;

import java.util.List;

import javax.annotation.processing.SupportedAnnotationTypes;

import org.springframework.context.ApplicationContext;

import mg.itu.tsanta.annotation.Controller;
import mg.itu.tsanta.annotation.Url;
import mg.itu.tsanta.annotation.Api;

import models.Patient;
import presentation.ModAndView;
import repository.PatienRepository;
import services.PatientService;

@Controller
public class PatientController {

    private PatientService getPatientService(ApplicationContext ctx) {
        PatienRepository repo = ctx.getBean(PatienRepository.class);
        return new PatientService(repo);
    }

    @Url(value = "/form", method = "GET")
    public ModAndView showForm() {
        ModAndView mv = new ModAndView("form");
        mv.addItem("patient", new Patient());
        return mv;
    }

    @Url(value = "/edit", method = "GET")
    public ModAndView edit(ApplicationContext ctx, Integer id) {
        PatientService service = getPatientService(ctx);
        Patient patient = (id != null && id > 0) ? service.getById(id) : new Patient();
        if (patient == null) {
            patient = new Patient();
        }
        ModAndView mv = new ModAndView("form");
        mv.addItem("patient", patient);
        return mv;
    }

    @Url(value = "/list", method = "GET")
    public ModAndView list(ApplicationContext ctx) {
        PatientService service = getPatientService(ctx);
        ModAndView mv = new ModAndView("liste");
        mv.addItem("patients", service.getAll());
        mv.addItem("message", "listPatient");
        return mv;
    }

    @Url(value = "/save", method = "POST")
    public ModAndView save(ApplicationContext ctx, Patient patient) {
        PatientService service = getPatientService(ctx);
        if (patient.getId() != null && patient.getId() <= 0) {
            patient.setId(null);
        }
        service.save(patient);

        ModAndView mv = new ModAndView("liste");
        mv.addItem("patients", service.getAll());
        mv.addItem("message", "patientSaved");
        return mv;
    }

    @Url(value = "/delete", method = "GET")
    public ModAndView delete(ApplicationContext ctx, Integer id) {
        PatientService service = getPatientService(ctx);
        if (id != null && id > 0) {
            service.delete(id);
        }

        ModAndView mv = new ModAndView("liste");
        mv.addItem("patients", service.getAll());
        mv.addItem("message", "patientDeleted");
        return mv;
    }

    @Url(value = "/api/patients", method = "GET")
    @Api
    public List<Patient> getAll(ApplicationContext ctx) {
        PatientService service = getPatientService(ctx);
        return service.getAll();
    }

}