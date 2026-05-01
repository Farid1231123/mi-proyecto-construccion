package com.recruitpro.entrevista;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.recruitpro.convocatoria.ConvocatoriaService;
import com.recruitpro.postulante.PostulanteService;

@Controller
@RequestMapping("/entrevista")
public class EntrevistaController {

    private final EntrevistaService entrevistaService;
    private final PostulanteService postulanteService;
    private final ConvocatoriaService convocatoriaService;

    public EntrevistaController(EntrevistaService entrevistaService,
                                PostulanteService postulanteService,
                                ConvocatoriaService convocatoriaService) {
        this.entrevistaService = entrevistaService;
        this.postulanteService = postulanteService;
        this.convocatoriaService = convocatoriaService;
    }

    @GetMapping("/list")
    public String lista(Model model) {
        model.addAttribute("entrevistas", entrevistaService.listar());
        model.addAttribute("postulantes", postulanteService.listar());
        model.addAttribute("convocatorias", convocatoriaService.listar());
        model.addAttribute("entrevistaForm", new Entrevista());
        return "entrevista/lista";
    }

    @PostMapping("/crear")
    public String crear(@ModelAttribute("entrevistaForm") Entrevista entrevista,
                        @RequestParam("idPostulante") int idPostulante,
                        @RequestParam("idConvocatoria") int idConvocatoria) {
        entrevistaService.crear(entrevista, idPostulante, idConvocatoria);
        return "redirect:/entrevista/list";
    }

    @PostMapping("/resultado")
    public String registrarResultado(@RequestParam("id") int id,
                                     @RequestParam("resultado") String resultado,
                                     @RequestParam("observaciones") String observaciones) {
        entrevistaService.registrarResultado(id, resultado, observaciones);
        return "redirect:/entrevista/list";
    }

    @GetMapping("/cancelar")
    public String cancelar(@RequestParam("id") int id) {
        entrevistaService.cancelar(id);
        return "redirect:/entrevista/list";
    }
}
