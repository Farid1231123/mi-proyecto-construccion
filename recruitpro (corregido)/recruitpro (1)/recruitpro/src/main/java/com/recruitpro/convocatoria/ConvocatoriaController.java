package com.recruitpro.convocatoria;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;
import org.springframework.ui.Model;
import java.util.*;

@Controller
public class ConvocatoriaController {

    private List<Map<String, String>> lista = new ArrayList<>();

    public ConvocatoriaController() {
        // datos iniciales
    }

    // ✔ LISTAR
    @GetMapping("/convocatoria")
    public String convocatoria(Model model) {
        model.addAttribute("convocatorias", lista);
        return "convocatoria/convocatoria";
    }

    // ✔ ELIMINAR
    @GetMapping("/eliminar")
    public String eliminar(@RequestParam String id) {
        lista.removeIf(c -> c.get("id").equals(id));
        return "redirect:/convocatoria";
    }

    // ⭐ AQUÍ VA EL NUEVO MÉTODO
    @PostMapping("/convocatoria")
    public String publicar(@RequestParam String puesto,
                           @RequestParam String empresa,
                           @RequestParam String modalidad,
                           @RequestParam String vacantes,
                           @RequestParam String estado) {

        Map<String, String> nueva = new HashMap<>();
        nueva.put("id", String.valueOf(lista.size() + 1));
        nueva.put("puesto", puesto);
        nueva.put("empresa", empresa);
        nueva.put("modalidad", modalidad);
        nueva.put("vacantes", vacantes);
        nueva.put("estado", estado);

        lista.add(nueva);

        return "redirect:/convocatoria";
    }
}