package com.recruitpro.mainEmpresa;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.GetMapping;

@Controller
public class MainEmpresaController {

    @GetMapping("/mainEmpresa")
    public String mainEmpresa() {

        return "mainEmpresa";
    }
}