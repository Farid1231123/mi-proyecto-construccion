package com.recruitpro.postulante;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.*;

@Controller
@RequestMapping("/postulante")
public class PostulanteController {

    private List<Map<String, String>> postulantes = new ArrayList<>();

    public PostulanteController() {

        Map<String, String> p1 = new HashMap<>();
        p1.put("id", "1");
        p1.put("nombres", "Juan");
        p1.put("apellidos", "Pérez");
        p1.put("dni", "12345678");
        p1.put("nivelExperiencia", "Junior (0–2 años)");
        p1.put("estado", "En exámenes");

        Map<String, String> p2 = new HashMap<>();
        p2.put("id", "2");
        p2.put("nombres", "María");
        p2.put("apellidos", "García");
        p2.put("dni", "87654321");
        p2.put("nivelExperiencia", "Con experiencia (2+ años)");
        p2.put("estado", "En entrevista");

        postulantes.add(p1);
        postulantes.add(p2);
    }

    // LISTAR
    @GetMapping
    public String listar(Model model) {
        model.addAttribute("postulantes", postulantes);
        return "postulante/postulante";
    }

    // CREAR
    @PostMapping("/crear")
    public String crear(@RequestParam String nombres,
                        @RequestParam String apellidos,
                        @RequestParam String dni,
                        @RequestParam String correo,
                        @RequestParam String telefono,
                        @RequestParam String idConvocatoria,
                        @RequestParam String nivelExperiencia,
                        @RequestParam String resumen) {

        Map<String, String> p = new HashMap<>();
        p.put("id", String.valueOf(postulantes.size() + 1));
        p.put("nombres", nombres);
        p.put("apellidos", apellidos);
        p.put("dni", dni);
        p.put("nivelExperiencia", nivelExperiencia);
        p.put("estado", "En revisión");

        postulantes.add(p);

        return "redirect:/postulante";
    }



    // ELIMINAR
    @GetMapping("/eliminar")
    public String eliminar(@RequestParam String id) {
        postulantes.removeIf(p -> p.get("id").equals(id));
        return "redirect:/postulante";
    }
}