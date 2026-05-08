package com.recruitpro.categoria;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class CategoriaController {

    private List<Map<String, String>> categorias = new ArrayList<>();

    // 🔥 DATOS INICIALES
    public CategoriaController() {

        Map<String, String> c1 = new HashMap<>();
        c1.put("id", "1");
        c1.put("nombre", "Tecnología");

        Map<String, String> c2 = new HashMap<>();
        c2.put("id", "2");
        c2.put("nombre", "Diseño");

        Map<String, String> c3 = new HashMap<>();
        c3.put("id", "3");
        c3.put("nombre", "Recursos Humanos");

        categorias.add(c1);
        categorias.add(c2);
        categorias.add(c3);
    }

    // ✔ LISTAR
    @GetMapping("/categoria")
    public String listar(Map<String, Object> model) {
        model.put("categorias", categorias);
        return "categoria/categoria";
    }

    // ✔ CREAR
    @PostMapping("/categoria/crear")
    public String crear(@RequestParam String nombre) {

        Map<String, String> c = new HashMap<>();
        c.put("id", String.valueOf(categorias.size() + 1));
        c.put("nombre", nombre);

        categorias.add(c);

        return "redirect:/categoria";
    }

    // ✔ ELIMINAR
    @GetMapping("/categoria/eliminar")
    public String eliminar(@RequestParam String id) {

        categorias.removeIf(c -> c.get("id").equals(id));

        return "redirect:/categoria";
    }

    // ✔ EDITAR (CARGAR DATOS)
    @GetMapping("/categoria/editar")
    public String editar(@RequestParam String id, Map<String, Object> model) {

        for (Map<String, String> c : categorias) {
            if (c.get("id").equals(id)) {
                model.put("categoriaForm", c);
                break;
            }
        }

        model.put("categorias", categorias);
        model.put("editando", true);

        return "categoria/categoria";
    }

    // ✔ ACTUALIZAR
    @PostMapping("/categoria/actualizar")
    public String actualizar(@RequestParam String id,
                             @RequestParam String nombre) {

        for (Map<String, String> c : categorias) {
            if (c.get("id").equals(id)) {
                c.put("nombre", nombre);
            }
        }

        return "redirect:/categoria";
    }
}