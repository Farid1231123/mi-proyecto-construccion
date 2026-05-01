package com.recruitpro.postulante;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.recruitpro.convocatoria.ConvocatoriaService;

@Controller
@RequestMapping("/postulante")
public class PostulanteController {

    private final PostulanteService postulanteService;
    private final ConvocatoriaService convocatoriaService;

    public PostulanteController(PostulanteService postulanteService,
                                ConvocatoriaService convocatoriaService) {
        this.postulanteService = postulanteService;
        this.convocatoriaService = convocatoriaService;
    }

    @GetMapping("/list")
    public String lista(Model model) {
        model.addAttribute("postulantes", postulanteService.listar());
        model.addAttribute("convocatorias", convocatoriaService.listar());
        model.addAttribute("postulanteForm", new Postulante());
        return "postulante/lista";
    }

    @PostMapping("/crear")
    public String crear(@ModelAttribute("postulanteForm") Postulante postulante,
                        @RequestParam("idConvocatoria") int idConvocatoria) {
        postulanteService.crear(postulante, idConvocatoria);
        return "redirect:/postulante/list";
    }

    @GetMapping("/eliminar")
    public String eliminar(@RequestParam("id") int id) {
        postulanteService.eliminar(id);
        return "redirect:/postulante/list";
    }
}
