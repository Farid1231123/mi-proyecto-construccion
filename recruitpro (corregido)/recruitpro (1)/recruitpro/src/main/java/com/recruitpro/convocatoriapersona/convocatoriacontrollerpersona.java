package com.recruitpro.convocatoriapersona;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class convocatoriacontrollerpersona {

    @GetMapping("/convocatoria-persona")
    public String convocatoria() {
        return "index/convocatoriapersona";
    }
}