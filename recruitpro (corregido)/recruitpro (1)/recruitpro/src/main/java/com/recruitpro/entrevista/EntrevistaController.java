package com.recruitpro.entrevista;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
public class EntrevistaController {

    private List<Map<String, String>> entrevistas = new ArrayList<>();

    // 🔥 DATOS INICIALES
    public EntrevistaController() {

        Map<String, String> e1 = new HashMap<>();
        e1.put("id", "1");
        e1.put("postulante", "Juan Pérez");
        e1.put("convocatoria", "Desarrollador Java");
        e1.put("entrevistador", "Carlos López");
        e1.put("fecha", "2026-05-10");
        e1.put("hora", "10:00");
        e1.put("modalidad", "Presencial");
        e1.put("estado", "Pendiente");
        e1.put("resultado", "");

        Map<String, String> e2 = new HashMap<>();
        e2.put("id", "2");
        e2.put("postulante", "María García");
        e2.put("convocatoria", "Diseñador UI/UX");
        e2.put("entrevistador", "Ana Torres");
        e2.put("fecha", "2026-05-12");
        e2.put("hora", "15:30");
        e2.put("modalidad", "Virtual");
        e2.put("estado", "Pendiente");
        e2.put("resultado", "");

        entrevistas.add(e1);
        entrevistas.add(e2);
    }

    // ✔ LISTAR ENTREVISTAS
    @GetMapping("/entrevista")
    public String listar(Map<String, Object> model) {
        model.put("entrevistas", entrevistas);
        return "entrevista/entrevista";
    }

    // ✔ CREAR ENTREVISTA
    @PostMapping("/entrevista/crear")
    public String crear(@RequestParam String postulante,
                        @RequestParam String convocatoria,
                        @RequestParam String entrevistador,
                        @RequestParam String modalidad,
                        @RequestParam String fecha,
                        @RequestParam String hora,
                        @RequestParam String observaciones) {

        Map<String, String> e = new HashMap<>();

        e.put("id", String.valueOf(entrevistas.size() + 1));
        e.put("postulante", postulante);
        e.put("convocatoria", convocatoria);
        e.put("entrevistador", entrevistador);
        e.put("modalidad", modalidad);
        e.put("fecha", fecha);
        e.put("hora", hora);
        e.put("estado", "Pendiente");
        e.put("resultado", "");

        entrevistas.add(e);

        return "redirect:/entrevista";
    }

    // ✔ ELIMINAR ENTREVISTA
    @GetMapping("/entrevista/eliminar")
    public String eliminar(@RequestParam String id) {

        entrevistas.removeIf(e -> e.get("id").equals(id));

        return "redirect:/entrevista";
    }

    // ✔ RESULTADO ENTREVISTA
    @PostMapping("/entrevista/resultado")
    public String resultado(@RequestParam String id,
                            @RequestParam String resultado,
                            @RequestParam String observaciones) {

        for (Map<String, String> e : entrevistas) {
            if (e.get("id").equals(id)) {
                e.put("resultado", resultado);
                e.put("estado", "Realizada");
            }
        }

        return "redirect:/entrevista";
    }
}