package com.recruitpro.perfil;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class perfilcontroller {

    @GetMapping("/perfil")
    public String perfil() {
        return "perfil";
    }
}
