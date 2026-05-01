package com.recruitpro.examen;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.recruitpro.postulante.PostulanteService;

@Controller
@RequestMapping("/examen")
public class ExamenController {

    private final ExamenService examenService;
    private final PostulanteService postulanteService;

    public ExamenController(ExamenService examenService, PostulanteService postulanteService) {
        this.examenService = examenService;
        this.postulanteService = postulanteService;
    }

    @GetMapping("/list")
    public String lista(Model model) {
        model.addAttribute("tecnicos",   examenService.listarPorTipo("Examen Técnico"));
        model.addAttribute("psicologicos", examenService.listarPorTipo("Prueba Psicológica"));
        model.addAttribute("postulantes", postulanteService.listar());
        model.addAttribute("examenForm", new Examen());
        return "examen/lista";
    }

    @PostMapping("/crear")
    public String crear(@ModelAttribute("examenForm") Examen examen,
                        @RequestParam("idPostulante") int idPostulante) {
        examenService.crear(examen, idPostulante);
        return "redirect:/examen/list";
    }
}
