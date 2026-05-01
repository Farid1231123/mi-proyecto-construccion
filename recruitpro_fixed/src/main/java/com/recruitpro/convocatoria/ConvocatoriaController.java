package com.recruitpro.convocatoria;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

import com.recruitpro.categoria.CategoriaService;

@Controller
@RequestMapping("/convocatoria")
public class ConvocatoriaController {

    private final ConvocatoriaService convocatoriaService;
    private final CategoriaService categoriaService;

    public ConvocatoriaController(ConvocatoriaService convocatoriaService,
                                  CategoriaService categoriaService) {
        this.convocatoriaService = convocatoriaService;
        this.categoriaService = categoriaService;
    }

    @GetMapping("/list")
    public String lista(Model model) {
        model.addAttribute("convocatorias", convocatoriaService.listar());
        model.addAttribute("categorias", categoriaService.listar());
        model.addAttribute("convocatoriaForm", new Convocatoria());
        return "convocatoria/lista";
    }

    @PostMapping("/crear")
    public String crear(@ModelAttribute("convocatoriaForm") Convocatoria convocatoria,
                        @RequestParam("idCategoria") int idCategoria) {
        convocatoriaService.crear(convocatoria, idCategoria);
        return "redirect:/convocatoria/list";
    }

    @GetMapping("/eliminar")
    public String eliminar(@RequestParam("id") int id) {
        convocatoriaService.eliminar(id);
        return "redirect:/convocatoria/list";
    }
}
