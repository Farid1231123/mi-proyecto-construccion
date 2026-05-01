package com.recruitpro.categoria;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
@RequestMapping("/categoria")
public class CategoriaController {

    private final CategoriaService categoriaService;

    public CategoriaController(CategoriaService categoriaService) {
        this.categoriaService = categoriaService;
    }

    @GetMapping("/list")
    public String lista(Model model) {
        model.addAttribute("categorias", categoriaService.listar());
        model.addAttribute("categoriaForm", new Categoria());
        return "categoria/lista";
    }

    @PostMapping("/crear")
    public String crear(@ModelAttribute("categoriaForm") Categoria categoria) {
        categoriaService.crear(categoria);
        return "redirect:/categoria/list";
    }

    @GetMapping("/eliminar")
    public String eliminar(@RequestParam("id") int id) {
        categoriaService.eliminar(id);
        return "redirect:/categoria/list";
    }

    @GetMapping("/editar")
    public String editar(@RequestParam("id") int id, Model model) {
        model.addAttribute("categoriaForm", categoriaService.obtenerPorId(id));
        model.addAttribute("categorias", categoriaService.listar());
        model.addAttribute("editando", true);
        return "categoria/lista";
    }

    @PostMapping("/actualizar")
    public String actualizar(@ModelAttribute("categoriaForm") Categoria categoria) {
        categoriaService.actualizar(categoria);
        return "redirect:/categoria/list";
    }
}
